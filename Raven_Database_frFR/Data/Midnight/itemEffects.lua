local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Toucher mortel"] = {
5,
},
["Suicide"] = {
7,
},
["Etourdir"] = {
56,
17308,
23454,
},
["Hâte"] = {
13533,
21165,
28507,
44484,
44598,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
245705,
},
["Invisibilité"] = {
11392,
155167,
168223,
175833,
},
["Avant-garde"] = {
395117,
},
["Esquiver"] = {
25086,
44489,
},
["Démembrer"] = {
310689,
},
["Charge"] = {
1538,
},
["Éclair de givre"] = {
13439,
144251,
},
["Métamorphose"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Nova de givre"] = {
363355,
397236,
397237,
397238,
},
["Œil de Kilrogg"] = {
145731,
},
["Chute lente"] = {
12438,
220485,
},
["Boule de feu"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Bouclier de feu"] = {
11350,
},
["Corruption"] = {
13530,
16985,
17510,
18656,
},
["Défense"] = {
3220,
13635,
},
["Invocation d'un squelette"] = {
17490,
69206,
},
["Zone de mort (TEST)"] = {
265,
},
["Immolation"] = {
211918,
},
["Bouclier de terre"] = {
377874,
},
["Boisson"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
80166,
80167,
94468,
105209,
105221,
105232,
113703,
118358,
148922,
160599,
172786,
192001,
192128,
201312,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
262568,
274913,
274914,
303634,
303680,
314646,
348436,
369161,
369162,
394350,
396919,
396920,
428659,
452382,
452384,
1290929,
1291791,
1291831,
1291949,
1291950,
},
["Nourriture"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
281605,
281606,
314648,
348439,
359070,
369156,
369159,
396917,
410668,
427553,
452276,
452319,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
},
["Restauration du mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
28499,
33511,
41617,
41618,
43186,
78990,
105709,
},
["Potion de soins"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
388620,
1251230,
},
["Apaisement"] = {
340484,
},
["Cheval bai"] = {
458,
},
["Loup gris"] = {
459,
},
["Épines"] = {
15438,
429001,
},
["Étalon blanc"] = {
16083,
},
["Étalon noir"] = {
470,
},
["Palomino"] = {
16082,
},
["Pinto"] = {
472,
},
["Délivrance de la malédiction"] = {
192438,
},
["Apprentissage"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161787,
161788,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
186228,
186230,
186231,
186232,
186233,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
469627,
1295508,
},
["Dissipation de la magie"] = {
16908,
},
["Marche sur l’eau"] = {
11319,
391890,
},
["Loup noir"] = {
64658,
},
["Loup roux"] = {
16080,
},
["Loup des bois"] = {
580,
},
["Loup blanc"] = {
581,
},
["Disparition"] = {
12685,
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Défense mineure"] = {
673,
},
["Trait de l'ombre"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Invocation de diablotin"] = {
188728,
},
["Invocation : chasseur corrompu"] = {
691,
8176,
8712,
},
["Invocation : marcheur du Vide"] = {
697,
7728,
9221,
9222,
25112,
30208,
},
["Rituel d'invocation"] = {
67829,
74793,
},
["Sommeil"] = {
700,
1090,
9160,
},
["Malédiction de faiblesse"] = {
8552,
},
["Invocation : succube"] = {
712,
8674,
9223,
9224,
},
["Pulvérisation"] = {
379492,
},
["Poison"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
},
["Secourisme"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
},
["Pourfendre"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Récupération"] = {
8070,
93932,
441033,
},
["Désengagement"] = {
361151,
396706,
441303,
441304,
},
["Ferveur"] = {
806,
429389,
436460,
},
["Résistance à la Nature"] = {
243815,
},
["Equitation"] = {
13947,
},
["Thé vert"] = {
833,
},
["Charme des flots"] = {
835,
},
["Enchaînement"] = {
146136,
148233,
},
["Mur protecteur"] = {
372406,
},
["Vol à la tire"] = {
192986,
},
["Sacrifice"] = {
140271,
},
["Salve de guérison"] = {
1064,
},
["Coup critique"] = {
74201,
74230,
165540,
165542,
},
["Œil de glace"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Volonté inflexible"] = {
335629,
},
["Pistage des bêtes"] = {
210065,
},
["Fusée éclairante"] = {
10113,
183685,
195071,
},
["Hébétement"] = {
13496,
},
["Camouflage"] = {
25083,
70456,
259332,
1224598,
},
["Ignition"] = {
1940,
},
["Flammes infernales"] = {
376361,
397667,
397669,
397671,
},
["Transfert"] = {
361137,
427053,
436455,
439081,
},
["Tir à la tête"] = {
201360,
},
["Résurrection"] = {
426874,
},
["Forge"] = {
18711,
},
["Soins"] = {
10577,
14053,
59195,
62352,
181867,
},
["Choc de flammes"] = {
18816,
145727,
},
["Contresort"] = {
29443,
},
["Guérison"] = {
74195,
1223190,
},
["Bottes raffinées en cuir"] = {
2158,
},
["Pourpoint blanc en cuir"] = {
2163,
},
["Gants raffinés en cuir"] = {
2164,
},
["Tunique noire en cuir"] = {
2169,
},
["Tir"] = {
262125,
302571,
},
["Élixir d'agilité inférieure"] = {
2333,
},
["Potion de rapidité"] = {
2335,
},
["Élixir des langages"] = {
2336,
},
["Force du lion"] = {
2367,
278819,
},
["Potion de régénération"] = {
2370,
22729,
28517,
53761,
78992,
},
["Agilité mineure"] = {
2374,
7779,
7867,
13419,
},
["Robustesse mineure"] = {
2378,
},
["Vitesse"] = {
2379,
14530,
53908,
60609,
74193,
},
["Robe rouge en lin"] = {
2389,
},
["Robe grise en laine"] = {
2403,
},
["Découverte de trésors"] = {
166352,
},
["Tourte au foie de broche-tripes"] = {
2542,
},
["Ragoût de la marche de l'Ouest"] = {
2543,
},
["Pince de crabe farcie"] = {
2545,
},
["Goulash des Carmines"] = {
2547,
},
["Côtes de porc aux herbes"] = {
2548,
},
["Kébab de loup assaisonné"] = {
2549,
},
["Cuisine"] = {
109659,
113957,
},
["Maîtrise du blocage"] = {
394809,
},
["Minage"] = {
13612,
},
["Découverte de gisements"] = {
2580,
},
["Horion"] = {
26415,
},
["Loup fantôme"] = {
361620,
},
["Cuirasse runique en cuivre"] = {
2667,
},
["Brassards grossiers en bronze"] = {
2671,
},
["Cuirasse en bronze argenté"] = {
2673,
},
["Lancer"] = {
44012,
303328,
320670,
353878,
361739,
364685,
399007,
448217,
},
["Côtes de sanglier à la bière"] = {
2795,
},
["Affûtage de lame"] = {
2828,
29452,
29453,
},
["Affûtage de lame II"] = {
2829,
},
["Affûtage de lame III"] = {
2830,
},
["Application du renfort d’armure"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Cuir léger"] = {
163206,
},
["Apaiser"] = {
32599,
32641,
35352,
},
["Sprint"] = {
427030,
436458,
439083,
},
["Flèche de feu"] = {
29624,
},
["Détection"] = {
210108,
},
["Malédiction de Stalvan"] = {
13524,
},
["Éclair de feu"] = {
9233,
13442,
18086,
18833,
23267,
},
["Perfectionnement d'arme contondante"] = {
3112,
34339,
},
["Perfectionnement d'arme contondante II"] = {
3113,
},
["Perfectionnement d'arme contondante III"] = {
3114,
},
["Parade"] = {
27946,
},
["Souffle de givre"] = {
261558,
},
["Rage"] = {
6612,
67695,
194618,
236326,
},
["Faim insatiable"] = {
353699,
364752,
},
["Agilité inférieure"] = {
3160,
13637,
13882,
},
["Force d’ogre"] = {
3164,
},
["Sagesse"] = {
3166,
47899,
},
["Invulnérabilité"] = {
3169,
},
["Potion de guérison"] = {
3174,
},
["Potion d'invulnérabilité limitée"] = {
3175,
},
["Élixir de sang de Troll fort"] = {
3222,
},
["Élixir de force d'ogre"] = {
3188,
},
["Sang de Troll faible"] = {
3219,
},
["Élixir de sang de Troll majeur"] = {
3223,
3451,
},
["Élixir d'agilité mineure"] = {
3230,
},
["Poignard mortel en bronze"] = {
3295,
},
["Marteau puissant en fer"] = {
3297,
},
["Lorica en cuivre"] = {
3321,
},
["Gantelets ornés en cuivre"] = {
3325,
},
["Epaulières en bronze argenté"] = {
3330,
},
["Bottes en fer émeraude"] = {
3334,
},
["Gantelets en fer émeraude"] = {
3336,
},
["Fouet de flammes"] = {
27656,
},
["Boire la potion"] = {
220939,
},
["Drake du Néant"] = {
3363,
},
["Ouverture"] = {
3366,
6478,
6658,
8917,
39220,
39264,
45137,
54530,
91261,
103864,
117500,
144528,
171051,
178134,
181952,
208057,
227022,
229273,
231932,
242113,
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
253747,
253748,
254385,
254386,
257232,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
291198,
303579,
307596,
308036,
310142,
318045,
328630,
328634,
328635,
329997,
334725,
340291,
344498,
351857,
355192,
356539,
358761,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
361839,
361864,
363989,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368920,
368921,
376196,
376635,
376808,
393518,
393536,
398409,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
409451,
412574,
412740,
426196,
426293,
432479,
438787,
439051,
440078,
440081,
445454,
457036,
465320,
467241,
467260,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1307536,
1308284,
1313734,
},
["Steak de crocilisque"] = {
3370,
},
["Boudin"] = {
3371,
},
["Soupe aux ailerons de Murloc"] = {
3372,
},
["Gombo de crocilisque"] = {
3373,
},
["Omelette au goût étrange"] = {
3376,
},
["Tourte d'araignée fondante"] = {
3377,
},
["Steak de grand ours"] = {
3397,
},
["Côtelettes de lion épicées"] = {
3398,
},
["Délicieux steak de lion"] = {
3399,
},
["Bisque de tortue apaisante"] = {
3400,
},
["Rune d'ouverture"] = {
3407,
},
["Poison affaiblissant"] = {
3408,
},
["Peste galopante"] = {
184983,
},
["Huile des ténèbres"] = {
3449,
3594,
},
["Élixir de robustesse"] = {
3450,
3593,
},
["Élixir de détection de l'invisibilité inférieure"] = {
3453,
},
["Huile glaciale"] = {
3454,
3595,
55647,
},
["Epée courte en fer trempé"] = {
3492,
},
["Serpentine de jade"] = {
3493,
},
["Maillet en fer massif"] = {
3494,
},
["Destructeur en fer doré"] = {
3495,
},
["Epée large en acier lunaire"] = {
3496,
},
["Tigresse glaciale"] = {
3497,
},
["Hache massive en fer"] = {
3498,
},
["Hache-croissant des ombres"] = {
3500,
},
["Camail en écailles dorées"] = {
3503,
},
["Epaulières en fer émeraude"] = {
3504,
},
["Epaulières en écailles dorées"] = {
3505,
},
["Jambières en écailles dorées"] = {
3507,
},
["Thorax en écailles dorées"] = {
3511,
},
["Bottes en acier poli"] = {
3513,
},
["Bottes en écailles dorées"] = {
3515,
},
["Téléportation : Hurlevent"] = {
89157,
197107,
1221359,
1221360,
},
["Téléportation : Orgrimmar"] = {
89158,
197104,
1221356,
1221357,
},
["Téléportation : Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Bénédiction de la source sacrée"] = {
3591,
},
["Guérit les affections"] = {
3592,
},
["Totem incendiaire"] = {
3599,
},
["Libération de Yenniku"] = {
3607,
},
["Focalisation"] = {
3678,
90900,
},
["Invisibilité inférieure"] = {
3680,
},
["Sac vert en laine"] = {
3758,
},
["Gilet d'homme des collines en cuir"] = {
3762,
},
["Gants noirs en cuir"] = {
3765,
},
["Ceinture d'homme des collines"] = {
3767,
},
["Epaulières noires en cuir"] = {
3769,
},
["Gants barbares"] = {
3771,
},
["Armure verte en cuir"] = {
3772,
},
["Armure du gardien"] = {
3773,
},
["Ceinture du gardien"] = {
3775,
36389,
},
["Brassards du gardien en cuir"] = {
3777,
},
["Ceinture émaillée de gemmes en cuir"] = {
3778,
},
["Ceinture barbare"] = {
3779,
},
["Nuage empoisonné"] = {
12766,
93740,
245749,
},
["Cape en laine épaisse"] = {
3844,
},
["Bottes rouges en laine"] = {
3847,
},
["Epaulières renforcées en laine"] = {
3849,
},
["Pantalon du phénix"] = {
3851,
},
["Gants azur en soie"] = {
3854,
},
["Mules en soie d'araignée"] = {
3856,
},
["Capuche d'enchanteur"] = {
3857,
},
["Chaperon des ombres"] = {
3858,
},
["Bottes de l'enchanteur"] = {
3860,
},
["Cape glaciale"] = {
3862,
},
["Ceinture de l'araignée"] = {
3863,
},
["Ceinture de l'étoile"] = {
3864,
},
["Gants du phénix"] = {
3868,
},
["Chemise jaune vif"] = {
3869,
},
["Chemise noire en soie"] = {
3870,
},
["Riche chemise violette en soie"] = {
3872,
},
["Chemise noire de bretteur"] = {
3873,
},
["Dynamite basique"] = {
4054,
},
["Amulette de la sorcière des ossements"] = {
3921,
},
["Bombe grossière en cuivre"] = {
4064,
},
["Boîte d'écureuil mécanique"] = {
3928,
},
["Dynamite grossière"] = {
4061,
},
["Leurre"] = {
4071,
154490,
},
["Petite charge d'hydroglycérine"] = {
3933,
4056,
},
["Grande bombe en cuivre"] = {
4065,
},
["Espingole amoureusement construite"] = {
3939,
},
["Lunettes des ombres"] = {
3940,
},
["Petite bombe en bronze"] = {
4066,
},
["Pare-flammes"] = {
3944,
},
["Dynamite puissante"] = {
4062,
},
["Grande bombe en bronze"] = {
4067,
},
["Recombobulateur mineur"] = {
3952,
},
["Carabine vise-lune"] = {
3954,
},
["Mouton explosif"] = {
4074,
},
["Pare-glace"] = {
3957,
},
["Rayon discombobulateur"] = {
3959,
},
["Mortier portable en bronze"] = {
3960,
},
["Grenade en fer"] = {
4068,
},
["Leurre perfectionné"] = {
4072,
},
["Monocle d'artisan"] = {
3966,
},
["Grande bombe en fer"] = {
4069,
},
["Mine gobeline"] = {
3968,
4100,
390580,
},
["Petit dragon mécanique"] = {
3969,
4073,
},
["Système d'occultation gnome"] = {
3971,
},
["Grande charge d'hydroglycérine"] = {
3972,
4075,
},
["Lunette basique"] = {
3974,
},
["Lunette standard"] = {
3975,
},
["Lunette de précision"] = {
3976,
3979,
},
["Détonation"] = {
189134,
},
["Ecureuil mécanique"] = {
4055,
},
["Résistance au Feu"] = {
4057,
},
["Discombobuler"] = {
4060,
},
["Gardien"] = {
4070,
},
["Résistance au Givre"] = {
4077,
302357,
},
["Moissonneur compact"] = {
4078,
},
["Occultation"] = {
4079,
},
["Aile de busard grillée"] = {
4094,
},
["Harnais en peau de raptor"] = {
4096,
},
["Ceinture en peau de raptor"] = {
4097,
},
["Bannir un Exilé ardent"] = {
4130,
},
["Bannir un Exilé déferlant"] = {
4131,
},
["Bannir un Exilé fulminant"] = {
4132,
},
["Invocation de Myzrael"] = {
4141,
},
["Détection de gemmes elfiques"] = {
4152,
},
["La ruse du raptor"] = {
4318,
},
["Activation des défenses"] = {
4239,
},
["Réacteurs de saut"] = {
4336,
},
["Immoler"] = {
21142,
144317,
},
["Potion de soins décolorée"] = {
4508,
},
["Téléportation"] = {
59317,
63826,
216138,
231054,
361475,
361616,
361748,
418322,
},
["Bouclier de pierre"] = {
4941,
},
["Potion de bouclier de pierre inférieure"] = {
4942,
},
["Invocation de Dagun"] = {
4945,
},
["Casser l’outil"] = {
4954,
},
["Poing de pierre"] = {
258993,
},
["Création de Potion de Ferveur (Nouveau)"] = {
4960,
},
["Purifier le puits Sabot-d’Hiver"] = {
4975,
},
["Remplissage"] = {
4976,
6609,
6610,
6611,
6803,
11758,
16073,
16077,
18397,
25855,
41920,
301275,
336506,
339799,
},
["Purification"] = {
4977,
17550,
190608,
},
["Purifier le puits Crin-Sauvage"] = {
4978,
},
["Appel de visions"] = {
4981,
},
["Dresser un pilier"] = {
4982,
},
["Invisible"] = {
250873,
307195,
},
["Brune d’Orage"] = {
5020,
},
["Bière trogg"] = {
5021,
},
["Fuir"] = {
5024,
},
["Perturbation"] = {
5099,
},
["Explosion de spores"] = {
5100,
},
["Ouverture du coffre à butin"] = {
5107,
},
["Bombe éclairante"] = {
5134,
8243,
},
["Explosion"] = {
5140,
33993,
163886,
},
["Transformation en renne"] = {
25860,
},
["Ranimer le Rat fouisseur"] = {
5161,
},
["Collecter les œufs de silithide"] = {
5166,
},
["Colère"] = {
18104,
454795,
},
["Planter les graines"] = {
5206,
68355,
336256,
},
["Sac en cuir de kodo"] = {
5244,
},
["Cri d’intimidation"] = {
372405,
397242,
397243,
397244,
},
["Tonnebière"] = {
5257,
},
["Gel"] = {
18799,
27867,
},
["Placer une plume de raptor"] = {
5316,
},
["Feindre la mort"] = {
361063,
397279,
397280,
397281,
},
["Totem guérisseur"] = {
5394,
220170,
},
["Récupération du mana"] = {
5405,
18385,
71565,
71574,
},
["Fendre armure"] = {
15280,
},
["Orbe d'illusion"] = {
5513,
},
["Sauvagerie"] = {
27971,
},
["Frappe"] = {
13693,
},
["Fureur du tourbelin"] = {
5665,
},
["Invocation d'un sylvain"] = {
5666,
},
["Régénération de Pierre de vie"] = {
5707,
},
["Coup étourdissant"] = {
15283,
},
["Création d'une coupe de divination"] = {
5809,
9489,
},
["Peau de pierre"] = {
313060,
},
["Maladresse"] = {
5917,
},
["Invocation d'un sabre-fantôme"] = {
6084,
},
["Perce-armure"] = {
11791,
17315,
144260,
},
["Punch du raptor"] = {
6114,
},
["Transi"] = {
16927,
},
["Double vue"] = {
6196,
},
["Fermeture"] = {
259527,
},
["Incinération"] = {
6234,
},
["Forme de traquelune"] = {
6298,
},
["Tir du canon"] = {
17199,
},
["Lancer de torche"] = {
45732,
331621,
430764,
443565,
1227633,
},
["Pierre de soins"] = {
6262,
},
["Humus rampant"] = {
18289,
},
["Enchanter : Éclat flamboyant"] = {
6296,
},
["Sort du Parchemin de divination"] = {
6310,
},
["Forme de Furbolg"] = {
6405,
},
["Kébab d'araignée kaldorei"] = {
6412,
},
["Surprise du scorpide"] = {
6413,
},
["Viande de kodo rôtie"] = {
6414,
},
["Filet de furie"] = {
6415,
},
["Brouet de trotteur"] = {
6416,
},
["Brouet de rat"] = {
6417,
},
["Queue de lézard croquante"] = {
6418,
},
["Venaison dégraissée"] = {
6419,
},
["Coffre piégé"] = {
437334,
},
["Soupe de palourdes"] = {
6501,
},
["Vessie de sang"] = {
6509,
},
["Détection de l'invisibilité inférieure"] = {
6512,
},
["Marteau iridescent"] = {
6518,
},
["Déverrouillage"] = {
6527,
10738,
77533,
143917,
145690,
176342,
178964,
188889,
210002,
227316,
231495,
245414,
246394,
247060,
252694,
263315,
265685,
268310,
274612,
288658,
292445,
300415,
300464,
302865,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
320139,
329044,
331656,
331657,
332171,
337509,
346000,
353227,
354767,
354851,
359911,
362293,
366949,
367879,
387538,
401840,
404320,
405269,
407192,
436324,
461223,
468888,
1294017,
},
["Filet"] = {
342261,
},
["Bond héroïque"] = {
361141,
427033,
436456,
439054,
},
["Volée de coups"] = {
13491,
},
["Grande rage"] = {
6613,
},
["Libre action"] = {
6615,
172160,
},
["Potion de rage"] = {
6617,
},
["Potion de grande rage"] = {
6618,
},
["Placer le brouillard toxique"] = {
6620,
},
["Potion de libre action"] = {
6624,
},
["Placer une charge NG-5 (Bleue)"] = {
6626,
},
["Explosion télécommandée"] = {
6627,
6656,
},
["Placer une charge NG-5 (Rouge)"] = {
6630,
},
["Jument alezane"] = {
6648,
},
["Loup redoutable"] = {
6653,
},
["Loup brun"] = {
6654,
},
["Feu d'artifice rouge"] = {
6668,
23066,
},
["Sac rouge en lin"] = {
6686,
},
["Sac rouge en laine"] = {
6688,
},
["Robe d'Arcana"] = {
6692,
},
["Sac vert en soie"] = {
6693,
},
["Sac noir en soie"] = {
6695,
},
["Ceinture en écailles de Murloc"] = {
6702,
},
["Cuirasse en écailles de Murloc"] = {
6703,
},
["Armure épaisse de Murloc"] = {
6704,
},
["Brassards en écailles de Murloc"] = {
6705,
},
["Placer une carcasse de lion"] = {
6717,
},
["Lumière d'Elune"] = {
6724,
},
["Silence"] = {
18278,
},
["Champignon empoisonné"] = {
6727,
},
["Fièvre collective"] = {
6758,
},
["Bélier gris"] = {
6777,
},
["Voile de mort"] = {
361064,
},
["Installation"] = {
6802,
299676,
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Inondation"] = {
6805,
},
["Bélier noir"] = {
6896,
17461,
},
["Bélier bleu"] = {
6897,
},
["Bélier blanc"] = {
6898,
},
["Bélier brun"] = {
6899,
},
["Eternuer"] = {
6902,
},
["Invocation d'un écureuil Sniffetarin"] = {
6918,
},
["Lucioles"] = {
13424,
13752,
},
["Force diminuée"] = {
13528,
},
["Bourrasque"] = {
361149,
420759,
},
["Chiffon à poussière"] = {
7108,
},
["Pantalon raffiné en cuir"] = {
7133,
},
["Jambières barbares"] = {
7149,
},
["Cape du gardien"] = {
7153,
},
["Respiration aquatique"] = {
7178,
11789,
44235,
48719,
},
["Aiguillon de diablosaure"] = {
7211,
},
["Ardeur de palourde géante"] = {
7213,
},
["Eperons en mithril"] = {
9783,
9964,
},
["Pointe de bouclier en fer"] = {
7216,
7221,
},
["Contrepoids d’arme"] = {
7218,
},
["Dragonne"] = {
7220,
},
["Contrepoids en fer"] = {
7222,
},
["Dragonne en acier"] = {
7224,
},
["Protection contre le Feu"] = {
7233,
12561,
17543,
28511,
29432,
53911,
},
["Protection contre le Givre"] = {
7239,
17544,
28512,
53913,
},
["Protection contre l'Ombre"] = {
7242,
17548,
28537,
53915,
},
["Protection contre le Sacré"] = {
7245,
17545,
28538,
},
["Protection contre la Nature"] = {
7254,
17546,
28513,
53914,
},
["Potion de protection contre le Sacré"] = {
7255,
},
["Potion de protection contre l'Ombre"] = {
7256,
},
["Potion de protection contre le Feu"] = {
7257,
},
["Potion de protection contre le Givre"] = {
7258,
},
["Potion de protection contre la Nature"] = {
7259,
},
["Ramper"] = {
407366,
},
["Souffler dans la Corne des Maraudine"] = {
7285,
},
["Drain d’âme"] = {
266467,
},
["Recombobuler"] = {
18805,
23064,
},
["Rougeoiement"] = {
7363,
},
["Torche légère"] = {
7364,
133564,
},
["Attaque"] = {
176468,
},
["Huile de foie de poisson"] = {
7396,
},
["Vie mineure"] = {
7418,
7420,
},
["Absorption mineure"] = {
7426,
},
["Esquive mineure"] = {
7428,
},
["Clé plate"] = {
395770,
401219,
},
["Tueur de bête mineur"] = {
7786,
},
["Rune-destin de vigueur inégalée"] = {
7434,
},
["Mana mineur"] = {
7443,
},
["Absorption inférieure"] = {
13538,
},
["Endurance mineure"] = {
7457,
7863,
13378,
},
["Pêche"] = {
13620,
},
["Gilet rouge en lin"] = {
7629,
},
["Gilet bleu en lin"] = {
7630,
},
["Robe bleue en lin"] = {
7633,
},
["Robe verte en laine"] = {
7636,
},
["Lancer de potion"] = {
333213,
},
["Salopette bleue"] = {
7639,
},
["Robe d'adepte supérieur"] = {
7643,
},
["Potion de Bethor"] = {
7669,
},
["Ajoute des dégâts de Feu – Arme 02"] = {
7711,
},
["Ajoute des dégâts de Feu – Arme 04"] = {
7721,
},
["Impact mineur"] = {
7745,
},
["Vie inférieure"] = {
7748,
},
["Goujon brillant"] = {
7751,
},
["Maquereau ombré"] = {
7752,
},
["Lutjan à longue mâchoire"] = {
7753,
},
["Délice de furie du loch"] = {
7754,
},
["Poisson-chat moustachu"] = {
7755,
},
["Polyvalence mineure"] = {
7766,
},
["Protection mineure"] = {
7771,
},
["Mana inférieur"] = {
7776,
},
["Force mineure"] = {
7782,
},
["Frappe mineure"] = {
7788,
},
["Intelligence inférieure"] = {
7793,
13622,
},
["+5 à la compétence de pêche"] = {
7823,
8083,
174479,
},
["+7 à la compétence de pêche"] = {
7825,
},
["Thon arc-en-ciel"] = {
7827,
},
["Morue rochécaille"] = {
7828,
},
["Nage rapide"] = {
7840,
},
["Puissance du feu"] = {
7844,
25078,
76139,
},
["Santé"] = {
7857,
},
["Polyvalence inférieure"] = {
7859,
13380,
13485,
13687,
},
["Rune-destin de quasi-invincibilité"] = {
7865,
},
["Chemise bleue d'apparat"] = {
7892,
},
["Chemise verte d'apparat"] = {
7893,
},
["Chaleur"] = {
441110,
441115,
},
["Capturer un Esprit"] = {
7914,
},
["Bandage épais en soie"] = {
7929,
},
["Sérum anti-venin"] = {
7932,
},
["Sérum anti-venin supérieur"] = {
7933,
7935,
},
["Pause"] = {
96104,
},
["Cape en écailles de déviant"] = {
7953,
},
["Gants en écailles de déviant"] = {
7954,
},
["Ceinture en écailles de déviant"] = {
7955,
},
["Bombe fumigène"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Lancer de dynamite"] = {
429418,
443259,
},
["Placer un pendentif"] = {
8001,
},
["Poisson déviant"] = {
8063,
},
["+3 à la compétence de pêche"] = {
15956,
},
["Verroterie rutilante"] = {
8087,
},
["Asticots"] = {
8088,
},
["Attracteur de poissons aquadynamique"] = {
8089,
},
["Verroterie"] = {
8090,
},
["Armure"] = {
8091,
8094,
8095,
11349,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intelligence"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Endurance"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
428914,
},
["Polyvalence"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
165534,
165543,
},
["Agilité"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Force"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Lianes avides"] = {
327827,
},
["Totem de glèbe"] = {
372519,
397324,
397325,
397326,
},
["Zèle"] = {
8191,
},
["Vision du sapta"] = {
8202,
8898,
8899,
8900,
33019,
},
["Taille de géant"] = {
8212,
},
["Poisson déviant cuit"] = {
8213,
},
["Délice de déviant"] = {
8238,
},
["Élixir de taille de géant"] = {
8240,
},
["Éclair"] = {
13527,
23592,
59199,
308688,
452222,
},
["Maléfice vaudou"] = {
8277,
},
["Détection du camouflage"] = {
12418,
23217,
38551,
},
["Bâton de commandement de Sniffetarin"] = {
8283,
},
["Piège"] = {
8312,
},
["Gilet lueur-de-lune"] = {
8322,
},
["Dynamite Ev-Lan"] = {
8331,
8339,
23000,
},
["Défibriller"] = {
8342,
22999,
54732,
89022,
164729,
},
["Télécommande universelle"] = {
8344,
},
["Bénédiction de Julie"] = {
8348,
},
["Cotte d'anneaux de Forgefer"] = {
8366,
},
["Cuirasse de Forgefer"] = {
8367,
},
["Gantelets de Forgefer"] = {
8368,
},
["Sabre-de-givre rayé"] = {
8394,
},
["Raptor émeraude"] = {
8395,
},
["Lumière d’Uther"] = {
8397,
},
["Ouverture du coffre"] = {
8517,
11437,
332582,
},
["Œil de poisson aquadynamique"] = {
8532,
},
["Symbole de vie"] = {
8593,
},
["Enrager"] = {
12686,
},
["Vengeance"] = {
351195,
},
["Œufs aux herbes"] = {
8604,
},
["Viande d'ours fumée"] = {
8607,
},
["Dépeçage"] = {
13698,
253059,
262315,
},
["Poison douloureux"] = {
167569,
},
["Pierre de foyer"] = {
8690,
401802,
},
["Invocation de nourriture"] = {
8736,
},
["Vitesse de Nage"] = {
8747,
},
["Bottes des ténèbres"] = {
8778,
},
["Mains des ténèbres"] = {
8780,
},
["Gants de vraie foi"] = {
8782,
},
["Armure verte en soie"] = {
8784,
},
["Cape azur en soie"] = {
8786,
},
["Bouclier de foudre"] = {
82910,
},
["Cape cramoisie en soie"] = {
8789,
},
["Epaulières cramoisies en soie"] = {
8793,
},
["Epaulières azur"] = {
8795,
},
["Ceinture terrestre en soie"] = {
8797,
},
["Robe cramoisie en soie"] = {
8802,
},
["Tibia courbé"] = {
8856,
},
["Bottes-fusées gobelines"] = {
8892,
},
["Purification sacrée"] = {
8913,
82130,
},
["Remplir le flacon de Jennea"] = {
8919,
},
["Cheval squelette"] = {
8980,
},
["Remplir le flacon de Deino"] = {
9052,
},
["Créer Totems de Fanécorce"] = {
9055,
},
["Pantalon en cuir robuste"] = {
9064,
},
["Cape de dragonnet noir"] = {
9070,
},
["Gants en cuir de dragonnet rouge"] = {
9072,
},
["Créer un Coffre"] = {
9082,
},
["Ver mangeur de chair"] = {
9092,
},
["Chants de manifestation"] = {
9095,
},
["Crochetage 5"] = {
9133,
},
["Gants d'herboriste"] = {
9146,
},
["Epaulières terrestres en cuir"] = {
9147,
},
["Gants de chapardeur"] = {
9148,
},
["Gants terrestres lourds"] = {
9149,
},
["Se soigner"] = {
9163,
},
["Lever le sceau"] = {
9172,
},
["Dynamiser"] = {
9174,
59198,
70537,
},
["Vitesse de course"] = {
9175,
},
["Jambières en cuir mat"] = {
9195,
},
["Armure de dragonnet vert"] = {
9197,
},
["Brassards de dragonnet vert"] = {
9202,
},
["Bottes mates"] = {
9207,
},
["Bottes de rapidité"] = {
9208,
},
["Récupération du mana I"] = {
9252,
},
["Récupération du mana II"] = {
9253,
},
["Télécommande universelle gnome"] = {
9269,
},
["Défibrillateur gobelin"] = {
9273,
},
["Place un piège à ours"] = {
9437,
},
["Bulle arcanique"] = {
397038,
},
["Châtiment sacré"] = {
13519,
},
["Lire le parchemin"] = {
334036,
},
["Restauration d'énergie"] = {
9512,
},
["Thé de chardon"] = {
9513,
220668,
},
["Invocation d'un chien de chasse"] = {
9515,
},
["Flammes incendiaires"] = {
318293,
},
["Bâton clé de Uldaman"] = {
9577,
},
["Échantillon d’eau"] = {
9583,
9584,
9586,
},
["Attacher le médaillon à la hampe"] = {
9594,
},
["Attacher la hampe au médaillon"] = {
9595,
},
["Tempête de lames"] = {
9632,
35131,
222634,
},
["Canal de thaumaturgie"] = {
9712,
},
["Liberté"] = {
9774,
429026,
444082,
},
["Soin personnel 22 (proc)"] = {
9778,
},
["Pointe de bouclier en mithril"] = {
9781,
9939,
},
["Flétrisseuse"] = {
9796,
10011,
},
["Bouclier sacré"] = {
9800,
433380,
433472,
433473,
433474,
},
["Frappe fantôme"] = {
9806,
},
["Epaulières barbares en fer"] = {
9811,
},
["Cuirasse barbare en fer"] = {
9813,
},
["Casque barbare en fer"] = {
9814,
},
["Bottes barbares en fer"] = {
9818,
},
["Gants barbares en fer"] = {
9820,
},
["Affûtage de lame IV"] = {
9900,
},
["Perfectionnement d'arme contondante IV"] = {
9903,
},
["Pantalon lourd en mithril"] = {
9933,
},
["Brassards en écailles de mithril"] = {
9937,
},
["Gants en écailles de mithril"] = {
9942,
},
["Renvoi de sort"] = {
361062,
397294,
397295,
397296,
},
["Pantalon orné en mithril"] = {
9945,
},
["Gants ornés en mithril"] = {
9950,
},
["Epaulières ornées en mithril"] = {
9952,
},
["Jambières de guerre orques"] = {
9957,
},
["Epaulières en écailles de mithril"] = {
9966,
},
["Heaume lourd en mithril"] = {
9970,
},
["Cuirasse ornée en mithril"] = {
9972,
},
["Polly mange le B.G.A.C."] = {
9976,
},
["Bottes ornées en mithril"] = {
9979,
},
["Heaume orné en mithril"] = {
9980,
},
["Hache lumineuse bleue"] = {
9995,
},
["Lame pernicieuse en mithril"] = {
9997,
},
["Antidote du Toucher de Zanzil"] = {
10723,
},
["Le Fracasseur"] = {
10003,
},
["Rapière éblouissante en mithril"] = {
10005,
},
["Lame fantôme"] = {
10007,
},
["Marteau runique en mithril"] = {
10009,
},
["Coutelas d'ébène"] = {
10013,
},
["Championne en vrai-argent"] = {
10015,
},
["Infusion de puissance"] = {
187958,
},
["Folie de Fizzule"] = {
10137,
},
["Peau de basilic"] = {
10351,
},
["Effet du snack Scooby"] = {
10369,
},
["Lacérations"] = {
10370,
},
["Blessure fatale"] = {
10373,
16411,
21140,
454794,
},
["Sacrifier la filière"] = {
10459,
},
["Chapeau de cuir confortable"] = {
10490,
},
["Gants en écailles de tortue"] = {
10509,
},
["Epaulières de la nuit"] = {
10516,
},
["Robe du grand vaudou"] = {
10520,
},
["Cuirasse armée du scorpide"] = {
10525,
},
["Epaulières en cuir fauve"] = {
10529,
},
["Masque du grand vaudou"] = {
10531,
},
["Brassards armés du scorpide"] = {
10533,
},
["Gants armés du scorpide"] = {
10542,
},
["Gilet en cuir fauve"] = {
10544,
},
["Casque en cuir fauve"] = {
10546,
},
["Cape de la nuit"] = {
10550,
},
["Bottes armées du scorpide"] = {
10554,
},
["Pantalon du grand vaudou"] = {
10560,
},
["Cape du grand vaudou"] = {
10562,
},
["Epaulières armées du scorpide"] = {
10564,
},
["Bottes en cuir fauve"] = {
10566,
},
["Jambières armées du scorpide"] = {
10568,
},
["Casque armé du scorpide"] = {
10570,
},
["Jambières en cuir fauve"] = {
10572,
},
["Cape en cuir fauve"] = {
10574,
},
["Libérer Grifferage"] = {
10617,
},
["Protection élémentaire"] = {
10618,
},
["Casque tête-de-loup"] = {
17768,
},
["La colère des âges"] = {
10667,
},
["Esprit du sanglier"] = {
10668,
},
["Frappe du scorpok"] = {
10669,
},
["Chat bombay"] = {
10673,
},
["Rex de Cornouailles"] = {
10674,
},
["Chat tigré noir"] = {
10675,
},
["Chat tigré roux"] = {
10676,
},
["Chat siamois"] = {
10677,
},
["Chat tigré argenté"] = {
10678,
},
["Chaton blanc"] = {
10679,
},
["Cockatiel"] = {
10680,
},
["Ara jacinthe"] = {
10682,
},
["Ara aile verte"] = {
10683,
},
["Sénégal"] = {
10684,
},
["Poulet d'Ancône"] = {
10685,
},
["Cafard de Fossoyeuse"] = {
10688,
},
["Un esprit infaillible"] = {
10692,
},
["Domination spirituelle"] = {
10693,
},
["Jeune dragonnet sombre"] = {
10695,
},
["Jeune dragonnet azur"] = {
10696,
},
["Jeune dragonnet cramoisi"] = {
10697,
},
["Jeune dragonnet émeraude"] = {
10698,
},
["Invocation d'un jeune dragonnet de bronze"] = {
10699,
},
["Grenouille forestière"] = {
10703,
},
["Grenouille arboricole"] = {
10704,
},
["Chouette-faucon"] = {
10706,
},
["Grande chouette cornue"] = {
10707,
},
["Chien de prairie brun"] = {
10709,
},
["Lapin patte-blanche"] = {
10711,
},
["Serpent albinos"] = {
10713,
},
["Cobra noir"] = {
10714,
},
["Serpent brun"] = {
10716,
},
["Serpent cramoisi"] = {
10717,
},
["Explosifs plantes"] = {
10772,
},
["Sabre-de-nuit noir"] = {
16055,
},
["Léopard"] = {
10788,
},
["Sabre-de-givre tacheté"] = {
10789,
},
["Tigre"] = {
10790,
},
["Panthère tachetée"] = {
10792,
},
["Sabre-de-nuit rayé"] = {
10793,
},
["Raptor ivoire"] = {
17450,
},
["Raptor turquoise"] = {
10796,
},
["Raptor violet"] = {
10799,
},
["Déflagration des Arcanes"] = {
20883,
227171,
},
["Bandage en tisse-mage"] = {
10840,
},
["Mécanotrotteur rouge"] = {
10873,
},
["Mécanotrotteur bleu"] = {
10969,
},
["Alcool léger"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Alcool normal"] = {
11008,
236818,
305436,
305438,
},
["Alcool fort"] = {
11009,
46927,
279600,
305431,
305432,
},
["Invocation d'un marteau de forge"] = {
11209,
},
["Agilité supérieure"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Armure supérieure"] = {
11348,
},
["Restauration"] = {
11359,
168935,
353590,
353650,
357775,
375361,
399324,
},
["Résistance"] = {
194286,
},
["Don d’Arthas"] = {
11371,
},
["Don d'Arthas"] = {
11466,
},
["Potion de sauvageonne"] = {
11387,
11458,
},
["Détection des morts-vivants"] = {
11389,
},
["Élixir arcanique"] = {
11390,
},
["Intelligence supérieure"] = {
11396,
20008,
60653,
74240,
},
["Cloche de Shay"] = {
11402,
},
["Vision de rêve"] = {
11403,
},
["Élixir des géants"] = {
11405,
11472,
},
["Élixir de tueur de démon"] = {
11406,
11477,
},
["Détection des démons"] = {
11407,
47524,
},
["Créer le Maillet de Zul'Farrak"] = {
11435,
},
["Faiblesse"] = {
18381,
},
["Entraves des morts-vivants"] = {
58251,
},
["Armure d'os"] = {
19409,
},
["Potion de restauration"] = {
276263,
},
["Cylindre damasquiné en mithril"] = {
11454,
},
["Carburant de fusée gobelin"] = {
11456,
},
["Pierre philosophale"] = {
11459,
},
["Potion d'invisibilité"] = {
11464,
},
["Élixir de vision de rêve"] = {
11468,
},
["Teinture fantôme"] = {
11473,
},
["Puissance de l’Ombre"] = {
11474,
25073,
},
["Élixir de puissance de l'Ombre"] = {
11476,
},
["Transmutation : Fer en Or"] = {
11479,
},
["Transmutation : Mithril en Vrai-argent"] = {
11480,
},
["Flasque vide"] = {
11513,
},
["Charger le Bâton d'Equinex"] = {
11537,
},
["Feu d'artifice bleu"] = {
11540,
23067,
},
["Feu d'artifice vert"] = {
11541,
23068,
},
["Bouquet de feux d'artifice rouges"] = {
11542,
},
["Feu d'artifice bleu blanc et rouge"] = {
11543,
},
["Feu d'artifice « rose jaune »"] = {
11544,
},
["Planter la Pique de Nimboya préparée"] = {
11547,
},
["Invocation du dieu araignée"] = {
11548,
},
["Appareil-photo pour Gammerita la tortue"] = {
11610,
},
["Alcool puissant"] = {
11629,
305434,
305435,
},
["Maléfice"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
1265382,
},
["Gantelets en écailles dorées"] = {
11643,
},
["Appel de Sul'thraze"] = {
11654,
},
["Sul'thraze"] = {
11658,
},
["Creuse pour trouver du Cobalt"] = {
11757,
},
["Ouverture de la Cage"] = {
11792,
},
["Réactivateur de gigaflux électromagnétique"] = {
245708,
},
["Invocation d'Edana Serrehaine"] = {
11840,
},
["Capturer un tréant"] = {
11885,
},
["Capturer une bête"] = {
11886,
},
["Capturer un hippogriffe"] = {
11887,
},
["Capturer un dragon féerique"] = {
11888,
},
["Capturer un géant des montagnes"] = {
11889,
},
["Réparer la Lame des héros"] = {
11923,
},
["Affaiblir"] = {
75192,
},
["Détection de gahz'ridienne"] = {
11992,
},
["Bicorne d'amiral"] = {
12022,
12081,
},
["Kilt coloré"] = {
12047,
},
["Evocation"] = {
45052,
},
["Gilet rouge en tisse-mage"] = {
12056,
},
["Masque blanc de bandit"] = {
12059,
},
["Pantalon rouge en tisse-mage"] = {
12060,
},
["Pantalon en étoffe-tempête"] = {
12062,
},
["Gants en étoffe-tempête"] = {
12063,
},
["Chemise orange martiale"] = {
12064,
},
["Gants rouges en tisse-mage"] = {
12066,
},
["Gilet en étoffe-tempête"] = {
12068,
},
["Chemise lavande en tisse-mage"] = {
12075,
},
["Epaulières rouges en tisse-mage"] = {
12078,
},
["Chemise rose en tisse-mage"] = {
12080,
},
["Bandeau en étoffe-tempête"] = {
12083,
},
["Bandeau rouge en tisse-mage"] = {
12084,
},
["Chemise de smoking"] = {
12085,
},
["Masque en tisse-ombre"] = {
12086,
},
["Epaulières en étoffe-tempête"] = {
12087,
},
["Pantalon de smoking"] = {
12089,
},
["Bottes en étoffe-tempête"] = {
12090,
},
["Robe blanche de mariée"] = {
12091,
},
["Veste de smoking"] = {
12093,
},
["Invocation d'Echeyakee"] = {
12189,
},
["Invocation d'Ishamuhale"] = {
12199,
},
["Poulet mécanique"] = {
12243,
},
["Eteindre la Flamme éternelle"] = {
31497,
},
["Souffle de feu"] = {
12257,
59197,
},
["Jambières en bronze argenté"] = {
12259,
},
["Fusée de signalisation de Xiggs"] = {
12283,
},
["Trousse de dessin"] = {
12304,
},
["Réveille l'Ecorcheur d'âmes"] = {
12346,
},
["Attaque de Raze"] = {
12347,
},
["Dynamite solide"] = {
12419,
},
["Bombe explosive en mithril"] = {
12421,
},
["Lunette mortelle"] = {
12459,
12597,
},
["Lunette de sniper"] = {
12460,
12620,
},
["Flammes de châtiment"] = {
12534,
},
["Bombe explosive"] = {
12543,
},
["Armure de givre"] = {
433214,
436528,
},
["Le Mastoc"] = {
12562,
},
["Lunettes d'œil brillant"] = {
12587,
},
["Lunettes d'œil de chat"] = {
12607,
},
["Élixir d'œil de chat"] = {
12608,
},
["Carabine de gros calibre en mithril"] = {
12614,
},
["Lunettes de fortification des sorts"] = {
12615,
},
["Cape parachute"] = {
12616,
},
["Casque de scaphandrier"] = {
12617,
},
["Petit dragon mécanique en mithril"] = {
12624,
12749,
},
["Illumination"] = {
29601,
291372,
303992,
429007,
444109,
1236652,
},
["Drapeau de Kadrak"] = {
12684,
},
["Drain de vie"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Invocation d'un esprit de hurleur"] = {
12699,
},
["Collecte de déchets"] = {
12709,
},
["Mortier gobelin"] = {
13237,
},
["Insigne en mithril"] = {
12733,
},
["Remplir l'Œuf d'Hakkar"] = {
12735,
},
["Rayon mortel gnome"] = {
13278,
},
["Charge de sapeur gobelin"] = {
13241,
},
["Récupérer l'échantillon de la première Cuvette de marée"] = {
12802,
},
["Récupérer l'échantillon de la seconde Cuvette de marée"] = {
12805,
},
["Récupérer l'échantillon de la troisième Cuvette de marée"] = {
12806,
},
["Récupérer l'échantillon de la quatrième Cuvette de marée"] = {
12808,
},
["Lâcher les chiens"] = {
12851,
},
["Longue-vue"] = {
12883,
25247,
43051,
321547,
401432,
},
["Bottes-fusées gnomes"] = {
13141,
},
["Coq de combat gnome"] = {
23133,
},
["Coiffe de contrôle mental gnome"] = {
13180,
},
["Fusil-dragon gobelin"] = {
13183,
},
["Malédiction gangreneuse"] = {
12938,
},
["Rayon réducteur"] = {
13006,
},
["Thé de dorépine"] = {
13028,
},
["Appel du dragon"] = {
250093,
},
["Lance-filet automatique"] = {
13120,
},
["Parabole d'amplification de l'esprit"] = {
67799,
},
["Ceinture de prévention"] = {
13234,
},
["Désenchanter"] = {
101985,
424039,
},
["Charge téméraire"] = {
22641,
},
["Trait de feu"] = {
29633,
},
["Essence de magie supérieure"] = {
13361,
},
["Essence de magie inférieure"] = {
13362,
},
["Esprit"] = {
419273,
},
["Endurance inférieure"] = {
13501,
13631,
13644,
},
["Force inférieure"] = {
13536,
},
["Torche"] = {
43057,
1280636,
},
["Lancer la clé"] = {
38134,
},
["Cultiver un Paquet de graines"] = {
13399,
},
["Protection inférieure"] = {
13421,
13464,
},
["Ouverture du coffret à relique"] = {
13478,
},
["Blessure"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Lame hurlante"] = {
13490,
},
["Frappe inférieure"] = {
13503,
},
["Impact inférieur"] = {
13529,
},
["Poulet de la marche de l'Ouest"] = {
13548,
},
["Ouverture du coffre sombre"] = {
13564,
},
["Vitesse de la monture"] = {
48776,
48777,
377117,
},
["Mana"] = {
13607,
},
["Herboristerie"] = {
13617,
},
["Caractéristiques mineures"] = {
13626,
},
["Caractéristiques inférieures"] = {
13700,
},
["Raclement"] = {
13630,
},
["Santé supérieure"] = {
13640,
},
["Esquive inférieure"] = {
13646,
27944,
},
["Tueur de bête inférieur"] = {
13653,
},
["Tueur d’élémentaire inférieur"] = {
13655,
},
["Mana supérieur"] = {
13663,
},
["Parade inférieure"] = {
13689,
},
["Impact"] = {
13695,
},
["Créer le Manuel du samophlange"] = {
13714,
14199,
},
["Emblème flamboyant"] = {
13744,
},
["Défense supérieure"] = {
13746,
},
["Grenade à fragmentation M73"] = {
13808,
},
["Caractéristiques"] = {
13941,
27905,
},
["Endurance supérieure"] = {
13945,
20017,
20020,
74251,
},
["Force supérieure"] = {
13939,
20013,
},
["Minage avancé"] = {
13841,
},
["Polyvalence supérieure"] = {
13846,
13905,
28509,
44508,
44509,
},
["Santé excellente"] = {
13858,
},
["Herboristerie avancée"] = {
13868,
},
["Vitesse mineure"] = {
13890,
},
["Arme flamboyante"] = {
13898,
},
["Tueur de démon"] = {
13915,
14097,
14098,
18079,
18087,
18212,
35175,
37651,
37652,
},
["Mana excellent"] = {
13917,
},
["Hâte mineure"] = {
13948,
},
["Esquive"] = {
13931,
46594,
},
["Impact supérieur"] = {
13937,
},
["Frappe supérieure"] = {
13943,
},
["Charge électrostatique"] = {
13959,
245739,
},
["Invocation d'Aquementas"] = {
13978,
},
["Essence flamboyante de Bael'Gar"] = {
13982,
},
["Quête suicidaire"] = {
14050,
},
["Ouverture du Coffre secret"] = {
14125,
},
["Objet - Purification"] = {
14134,
},
["Signer"] = {
14209,
14210,
14227,
},
["Dissipation de Coursembrase"] = {
14247,
},
["Capturer Grark"] = {
14250,
},
["Abolir le poison"] = {
14253,
},
["Jet de torche"] = {
46747,
},
["Sac des six démons"] = {
14537,
},
["Baguette Pétale-de-sang"] = {
14806,
},
["Lancer la bière sombrefer"] = {
14814,
},
["En train de boire"] = {
74431,
206548,
206807,
},
["Lumière incendiaire"] = {
220164,
436586,
436589,
},
["Remplir la Fiole de Nagmara"] = {
14929,
},
["Invocation d’esprits d’anciens"] = {
15033,
},
["Bombinette"] = {
15048,
15628,
},
["Petit fumant"] = {
15049,
15633,
},
["Kit d'entretien mécanique"] = {
15057,
},
["Créer l'Enigmatron-PX83"] = {
15066,
},
["Jeune fée fléchetteuse"] = {
15067,
},
["Rafale"] = {
454844,
},
["Placer la carcasse de battrodon"] = {
15118,
},
["Appliquer la Glande de séduction"] = {
15119,
},
["Cristal de restauration"] = {
15229,
},
["Cristal de concentration"] = {
15231,
},
["Cristal de protection"] = {
15233,
},
["Cristal de réduction"] = {
15235,
},
["Cristal d'explosion"] = {
15239,
},
["Ouverture de la porte barrée"] = {
15276,
},
["Cristal de rétribution"] = {
15279,
},
["Pulvériseur en sombrefer"] = {
15292,
},
["Cotte de mailles en sombrefer"] = {
15293,
},
["Fendeuse en sombrefer"] = {
15294,
},
["Epaulières en sombrefer"] = {
15295,
},
["Harnois en sombrefer"] = {
15296,
},
["Petit cristal arcanique"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Collecter l'Eau bénite"] = {
15491,
},
["Ranimer Ringo"] = {
15591,
},
["Force de volonté"] = {
15594,
469932,
},
["Cœur fumant de la montagne"] = {
15596,
},
["Main de justice"] = {
15600,
469927,
},
["Epée du seigneur général"] = {
248278,
},
["Alambic de puissance infernale"] = {
15603,
},
["Second souffle"] = {
15604,
469930,
},
["Appliquer le leurre"] = {
15627,
},
["Bijou de connaissance"] = {
15646,
469925,
},
["Invocation d'un chaton commun"] = {
15647,
},
["Chaton corrompu"] = {
15648,
},
["Collecter l'Eau corrompue"] = {
15649,
},
["Remplir le pot vide"] = {
15698,
15699,
15702,
},
["Tubercule de navetille"] = {
15700,
},
["Souffle de dragon nocturne"] = {
15701,
},
["Boomerang de Linken"] = {
15712,
},
["Invocation"] = {
1315377,
168459,
1295724,
},
["Charge de bouclier"] = {
177259,
},
["Mécanotrotteur blanc modèle B"] = {
15779,
},
["Mécanotrotteur vert"] = {
17453,
},
["Sommeil sans rêve"] = {
15822,
},
["Chili de souffle de dragon"] = {
15852,
15906,
},
["Steak de loup"] = {
15853,
},
["Rôti de raptor"] = {
15855,
},
["Côtes de loup épicées"] = {
15856,
},
["Empaler"] = {
34580,
},
["Ragoût de la jungle"] = {
15861,
},
["Tourte surprise"] = {
15863,
},
["Ragoût mystère"] = {
15865,
},
["Ragoût épais de kodo"] = {
15910,
},
["Chili de crabe épicé"] = {
15915,
},
["Omelette monstrueuse"] = {
15933,
},
["Aile de chauve-souris croustillante"] = {
15935,
},
["Collecter l'Œuf de la colonie"] = {
15958,
},
["Lame dorée incendiaire"] = {
15973,
},
["Capturer un jeune worg"] = {
15998,
},
["Jeune worg"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Geler l'Œuf de la colonie (prototype)"] = {
16028,
},
["Relâche le Limon corrompu"] = {
16031,
},
["Empire des âmes"] = {
16053,
},
["Ancien sabre-de-givre"] = {
16056,
},
["Placer le Sceau brut"] = {
16057,
},
["Léopard primal"] = {
16058,
},
["Tigre à dents de sabre fauve"] = {
16059,
},
["Tigre à dents de sabre doré"] = {
16060,
},
["Purifier et placer la nourriture"] = {
16072,
},
["Loup arctique"] = {
16081,
},
["Raptor rouge tacheté"] = {
16084,
},
["Affûtage de lame V"] = {
16138,
},
["Créer une Sacoche d'articulations"] = {
16195,
},
["Sacoche de charmes vide"] = {
16197,
},
["Fuite de Juju"] = {
16321,
},
["Rafale de Juju"] = {
16322,
},
["Pouvoir de Juju"] = {
16323,
},
["Frisson de Juju"] = {
16325,
},
["Braise de Juju"] = {
16326,
},
["Fourberie de Juju"] = {
16327,
},
["Puissance de Juju"] = {
16329,
},
["Protection chromatique"] = {
16372,
},
["Relevé de température"] = {
16378,
},
["Invisibilité supérieure"] = {
203613,
},
["Trait de givre"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
304640,
308690,
},
["Déclencher le Défi d'Urok"] = {
16447,
},
["Jeune couveuse"] = {
16450,
},
["Trait incendiaire"] = {
16454,
},
["Don de la pierre"] = {
16470,
309411,
470645,
},
["Glande à venin immature"] = {
16537,
},
["Pics d'os"] = {
16550,
},
["Frappeur gangrené"] = {
265083,
},
["Courroux des flammes"] = {
248175,
470641,
},
["Complainte de la banshee"] = {
17639,
},
["Élixir Brouillecaboche"] = {
16589,
},
["Shahram"] = {
345875,
},
["Fourche démoniaque"] = {
16603,
},
["Cuirasse démoniaque"] = {
16611,
16667,
},
["Déplace une faille temporelle"] = {
16613,
},
["Foudre"] = {
23686,
107995,
109722,
109725,
193883,
},
["Ajoute des dégâts de Foudre - Arme 03"] = {
16615,
},
["Cœur de lion"] = {
34513,
144232,
364416,
},
["Invulnérabilité personnelle (proc)"] = {
16620,
},
["Perfectionnement d'arme contondante V"] = {
16622,
},
["Pointe de bouclier en thorium"] = {
16623,
16651,
},
["Capturer l'esprit d'un gangrechien"] = {
16627,
},
["Capturer un Esprit d'Infernal"] = {
16628,
},
["Atténuateur en phase"] = {
16629,
},
["Armure en thorium"] = {
16642,
},
["Ceinture en thorium"] = {
16643,
},
["Brassards en thorium"] = {
16644,
},
["Ceinture radieuse"] = {
16645,
},
["Epaulières impériales en plaques"] = {
16646,
},
["Ceinture impériale en plaques"] = {
16647,
},
["Cuirasse radieuse"] = {
16648,
},
["Brassards impériaux en plaques"] = {
16649,
},
["Cotte de mailles ronce-sauvage"] = {
16650,
},
["Bottes en thorium"] = {
16652,
},
["Heaume en thorium"] = {
16653,
},
["Gantelets radieux"] = {
16654,
},
["Gantelets en plaques de feu"] = {
16655,
},
["Bottes radieuses"] = {
16656,
},
["Bottes impériales en plaques"] = {
16657,
},
["Heaume impérial en plaques"] = {
16658,
},
["Diadème radieux"] = {
16659,
},
["Epaulières du point du jour"] = {
16660,
},
["Gantelets tempêtes"] = {
16661,
},
["Jambières en thorium"] = {
16662,
},
["Pansière impériale"] = {
16663,
},
["Epaulières runiques en plaques"] = {
16664,
},
["Bottes runiques en plaques"] = {
16665,
},
["Rune démoniaque"] = {
16666,
},
["Projeter"] = {
351306,
},
["Heaume d'âme blanche"] = {
16724,
},
["Jambières radieuses"] = {
16725,
},
["Heaume runique en plaques"] = {
16726,
},
["Heaume du grand chef"] = {
16728,
},
["Heaume Cœur-de-lion"] = {
16729,
},
["Jambières impériales en plaques"] = {
16730,
},
["Cuirasse runique"] = {
16731,
},
["Jambières runiques en plaques"] = {
16732,
},
["Orbe de tromperie"] = {
16739,
},
["Gantelets de la forteresse"] = {
16741,
},
["Heaume en thorium enchanté"] = {
16742,
},
["Jambières en thorium enchanté"] = {
16744,
},
["Cuirasse en thorium enchanté"] = {
16745,
},
["Cotte de mailles invulnérable"] = {
16746,
},
["Assemblage des charmes"] = {
16781,
},
["Invocation de Shy-Rotam"] = {
16796,
},
["Gel instantané"] = {
288164,
},
["Brasier"] = {
16898,
266949,
},
["Ouragan"] = {
74223,
89086,
},
["Force du Champion"] = {
16916,
144239,
},
["Chaîne d’éclairs"] = {
16921,
21179,
144230,
144240,
},
["Briser l'armure"] = {
16928,
},
["Vengeance ancestrale"] = {
144243,
},
["Estramaçon en thorium"] = {
16960,
},
["Houe du bois morne"] = {
16965,
},
["Marteau damasquiné en thorium"] = {
16967,
},
["Hache courte ornée en thorium"] = {
16969,
},
["Tranchant de l'aube"] = {
16970,
},
["Hache d'armes énorme en thorium"] = {
16971,
},
["Marteau d'armes enchanté"] = {
16973,
},
["Rapière flamboyante"] = {
16978,
},
["Charge sauvage"] = {
441560,
441561,
},
["Tranchante runique"] = {
16980,
},
["Orbe de feu"] = {
16982,
},
["Sérénité"] = {
16983,
},
["Marteau volcanique"] = {
16984,
},
["Serre de sang"] = {
16986,
},
["Sombrelance"] = {
16987,
},
["Marteau des titans"] = {
16988,
},
["Plante une bannière"] = {
16989,
},
["Championne en arcanite"] = {
16990,
},
["Annihilateur"] = {
16991,
},
["Garde de givre"] = {
16992,
},
["Marteau-tempête ouvragé"] = {
16993,
},
["Faucheuse en arcanite"] = {
16994,
},
["Crève-cœur"] = {
16995,
},
["Poudre d'incendia"] = {
16996,
},
["Détruire la tente"] = {
17015,
},
["Place la Torche-balise"] = {
17016,
},
["Eau-de-feu des Tombe-hiver"] = {
17038,
},
["Gambit d'Alexi"] = {
17045,
},
["Augmenter la réputation"] = {
17047,
24226,
},
["Revendication d'âme"] = {
17048,
},
["Décomposition"] = {
433080,
},
["Créer la Poupée de Pamela"] = {
17133,
},
["Trépaneuse"] = {
17148,
},
["Puissance arcanique"] = {
32980,
},
["Destinée"] = {
17152,
},
["La Tour verte"] = {
18097,
},
["Eau purifiée pétillante"] = {
17155,
},
["Collecte un échantillon au Puits de lune"] = {
17161,
},
["Libérer le yéti d'Umi"] = {
17166,
},
["Tir de l'ombre"] = {
29632,
},
["Clé de la cage de la panthère"] = {
17176,
},
["Bénédiction de vie"] = {
17179,
38332,
},
["Transmutation : Arcanite"] = {
17187,
},
["Batte suintante"] = {
265408,
},
["Sabre-de-givre de Berceau-de-l'Hiver"] = {
17229,
},
["Marque du seigneur dragon"] = {
17252,
},
["Test Crâne fétide"] = {
17271,
},
["Cœur de l'écaille"] = {
17275,
},
["Boutefeu de Smokey"] = {
17283,
},
["Eau sacrée de Stratholme"] = {
17291,
},
["Mise K.-O."] = {
149813,
},
["Tueur de morts-vivants"] = {
17319,
},
["Croc de l'araignée de cristal"] = {
17331,
},
["Baiser de l'araignée"] = {
28866,
},
["Aube d'argent"] = {
17350,
},
["Pétoire d'Egan"] = {
17368,
},
["Domination"] = {
359526,
359593,
},
["Cercle de flammes"] = {
17447,
470626,
},
["Testament d'espoir"] = {
17448,
},
["Mécanotrotteur brut"] = {
17454,
},
["Mécanotrotteur violet"] = {
17455,
},
["Mécanotrotteur rouge et bleu"] = {
17456,
},
["Mécanotrotteur vert fluo"] = {
17458,
},
["Mécanotrotteur bleu clair modèle A"] = {
17459,
},
["Bélier de givre"] = {
17460,
},
["Cheval squelette rouge"] = {
17462,
},
["Cheval squelette bleu"] = {
17463,
},
["Cheval squelette bai"] = {
17464,
},
["Cheval de guerre squelette vert"] = {
17465,
},
["Aura impie"] = {
17625,
},
["Familier poisson"] = {
17468,
},
["Familier pierre"] = {
17469,
},
["Réanimation morbide"] = {
372826,
},
["Trouver le Fragment de la relique"] = {
17474,
},
["Destrier de la mort de Vaillefendre"] = {
17481,
},
["Vindicte"] = {
17495,
},
["Disloqueur de Malown"] = {
364917,
472303,
},
["Brise-âme"] = {
472174,
},
["Potion de rage puissante"] = {
17552,
},
["Rage puissante"] = {
17528,
},
["Élixir des sages"] = {
17535,
17555,
},
["Réveiller Kerlonian"] = {
17536,
},
["Élixir de force de brute"] = {
17537,
17557,
},
["Élixir de la mangouste"] = {
17538,
17571,
},
["Élixir arcanique supérieur"] = {
17539,
17573,
},
["Bouclier de pierre supérieur"] = {
17540,
},
["Protection contre les Arcanes"] = {
17549,
28536,
53910,
},
["Potion de mana excellente"] = {
17553,
},
["Élixir de défense excellente"] = {
17554,
},
["Potion de soins majeure"] = {
17556,
},
["Transmutation : Air en Feu"] = {
17559,
},
["Transmutation : Feu en Terre"] = {
17560,
},
["Transmutation : Terre en Eau"] = {
17561,
},
["Transmutation : Eau en Air"] = {
17562,
},
["Transmutation : Non-mort en Eau"] = {
17563,
},
["Transmutation : Eau en Non-mort"] = {
17564,
},
["Transmutation : Vie en Terre"] = {
17565,
},
["Transmutation : Terre en Vie"] = {
17566,
},
["Invocation d'un perroquet de sang"] = {
17567,
},
["Potion de bouclier de pierre supérieure"] = {
17570,
},
["Potion de purification"] = {
17572,
},
["Potion de protection contre le Feu supérieure"] = {
17574,
},
["Potion de protection contre le Givre supérieure"] = {
17575,
},
["Potion de protection contre la Nature supérieure"] = {
17576,
},
["Potion de protection contre les Arcanes supérieure"] = {
17577,
},
["Potion de protection contre l'Ombre supérieure"] = {
17578,
},
["Potion de protection contre le Sacré supérieure"] = {
17579,
},
["Potion de mana majeure"] = {
17580,
},
["Pierre d'alchimiste"] = {
17619,
17632,
},
["Visions du passé"] = {
17623,
1257698,
},
["Pétrification"] = {
17624,
240888,
},
["Flacon des titans"] = {
17626,
17635,
},
["Sagesse distillée"] = {
17627,
},
["Pouvoir suprême"] = {
17628,
},
["Potion de pétrification"] = {
17634,
},
["Flacon de sagesse distillée"] = {
17636,
},
["Flacon de pouvoir suprême"] = {
17637,
},
["Éclairs de Ramstein"] = {
17668,
},
["Brevet de l'Aube d'argent"] = {
17670,
},
["Bébé panda"] = {
17707,
},
["Mini Diablo"] = {
17708,
},
["Zergling"] = {
17709,
},
["Soins par Pierre de vie"] = {
17712,
},
["Camouflage 5"] = {
17746,
},
["Rabotin aiguisé"] = {
17816,
},
["Illusion écarlate"] = {
19690,
},
["Biscuit de manne enrichi"] = {
18071,
},
["Tueur de morts-vivants 30"] = {
18074,
},
["Tueur de morts-vivants 45"] = {
18098,
},
["Fruit solaire béni"] = {
18124,
},
["Jus de fruit solaire béni"] = {
18140,
},
["Kombobulateur kodo"] = {
18153,
},
["Tueur de morts-vivants 66"] = {
18198,
},
["Tueur de bêtes 60"] = {
18207,
},
["Jaune-queue tacheté"] = {
18238,
},
["Barracuda luisant cuit"] = {
18239,
},
["Calmar grillé"] = {
18240,
},
["Filet de rouget"] = {
18241,
},
["Perche fumée"] = {
18242,
},
["Soupe de lutjan nagenuit"] = {
18243,
},
["Saumon solécaille poché"] = {
18244,
},
["Ragoût de homard"] = {
18245,
},
["Steak de barracuda"] = {
18246,
},
["Pain de saumon"] = {
18247,
},
["Artisan cuisinier"] = {
19887,
},
["Devoir du maître"] = {
18264,
},
["Appel du griffon d'os"] = {
18277,
},
["Tué par un paysan"] = {
18307,
18308,
93742,
},
["Hanté"] = {
53768,
170950,
},
["Kodo de monte"] = {
18363,
},
["Cape de feu"] = {
18364,
18422,
},
["Soins de familier"] = {
18386,
},
["Disparition rapide"] = {
18388,
},
["Tunique en tisse-givre"] = {
18403,
},
["Robe en tisse-givre"] = {
18404,
},
["Sac en étoffe runique"] = {
18405,
},
["Tunique en étoffe runique"] = {
18407,
},
["Gilet en étoffe cendrée"] = {
18408,
},
["Gants en tisse-givre"] = {
18411,
},
["Gants en étoffe cendrée"] = {
18412,
},
["Cape en étoffe cendrée"] = {
18418,
},
["Pantalon en gangrétoffe"] = {
18419,
},
["Bottes en étoffe runique"] = {
18423,
},
["Pantalon en tisse-givre"] = {
18424,
},
["Pantalon en étoffe cendrée"] = {
18434,
},
["Robe de la nuit hivernale"] = {
18436,
},
["Bottes en gangrétoffe"] = {
18437,
},
["Pantalon en étoffe lumineuse"] = {
18439,
},
["Jambières en étoffe lunaire"] = {
18440,
},
["Chaperon en gangrétoffe"] = {
18442,
},
["Sac en étoffe lunaire"] = {
18445,
},
["Gilet en étoffe lunaire"] = {
18447,
},
["Epaulières en étoffe lunaire"] = {
18448,
},
["Robe en gangrétoffe"] = {
18451,
},
["Diadème en étoffe lunaire"] = {
18452,
},
["Epaulières en gangrétoffe"] = {
18453,
},
["Gants de maîtrise magique"] = {
18454,
},
["Sac sans fond"] = {
18455,
},
["Habit de vraie foi"] = {
18456,
},
["Robe de l'archimage"] = {
18457,
},
["Robe du Vide"] = {
18458,
},
["Pioche démoniaque"] = {
18559,
},
["Étoffe lunaire"] = {
18560,
},
["Maladie affaiblissante"] = {
18633,
},
["Siphon de santé"] = {
18652,
},
["Main d'Iruxos"] = {
18762,
},
["Bénédiction céleste"] = {
18787,
},
["Clairvoyance"] = {
18820,
},
["Sacrifice du Sauveur"] = {
18826,
},
["Invocation d'une racine de lis"] = {
18831,
},
["Racine de lis"] = {
18832,
},
["Crée la Pique de Nimboya préparée"] = {
18887,
},
["Cor du lion de Hurlevent"] = {
20847,
},
["Rendre la vie"] = {
18956,
18957,
},
["Invocation de Lunegriffe"] = {
18974,
19138,
},
["Crée un Ensemble de reliques"] = {
18987,
},
["Kodo gris"] = {
18989,
},
["Kodo brun"] = {
18990,
},
["Kodo vert"] = {
18991,
},
["Kodo bleu"] = {
18992,
},
["Création de Pourriture coagulée"] = {
19029,
},
["Brassards en écailles de scorpide épaisses"] = {
19048,
},
["Gantelets corrompus en cuir"] = {
19049,
},
["Cuirasse en écailles de dragon vert"] = {
19050,
},
["Broigne en écailles de scorpide épaisses"] = {
19051,
},
["Brassards corrompus en cuir"] = {
19052,
},
["Gants chimériques"] = {
19053,
},
["Cuirasse en écailles de dragon rouge"] = {
19054,
},
["Gantelets runiques en cuir"] = {
19055,
},
["Jambières volcaniques"] = {
19059,
},
["Jambières en écailles de dragon vert"] = {
19060,
},
["Epaulières vivantes"] = {
19061,
},
["Epaulières en plumacier"] = {
19062,
},
["Bottes chimériques"] = {
19063,
},
["Gantelets en écailles de scorpide épaisses"] = {
19064,
},
["Brassards runiques en cuir"] = {
19065,
},
["Bottes de sabre-de-givre"] = {
19066,
},
["Pantalon tempétueux"] = {
19067,
},
["Harnais de l'ours de guerre"] = {
19068,
},
["Planter des Haricots magiques"] = {
19069,
},
["Ceinture en écailles de scorpide épaisses"] = {
19070,
},
["Bandeau corrompu en cuir"] = {
19071,
},
["Ceinture runique en cuir"] = {
19072,
},
["Jambières chimériques"] = {
19073,
},
["Jambières de sabre-de-givre"] = {
19074,
},
["Jambières en écailles de scorpide épaisses"] = {
19075,
},
["Cuirasse volcanique"] = {
19076,
},
["Cuirasse en écailles de dragon bleu"] = {
19077,
},
["Jambières vivantes"] = {
19078,
},
["Armure tempétueuse"] = {
19079,
},
["Haut-de-chausses de l'ours de guerre"] = {
19080,
},
["Gilet chimérique"] = {
19081,
},
["Bandeau runique en cuir"] = {
19082,
},
["Pantalon corrompu en cuir"] = {
19083,
},
["Gantelets diablosaures"] = {
19084,
},
["Cuirasse en écailles de dragon noir"] = {
19085,
},
["Cuirasse en plumacier"] = {
19086,
},
["Gants de sabre-de-givre"] = {
19087,
},
["Heaume en écailles de scorpide épaisses"] = {
19088,
},
["Epaulières en écailles de dragon bleu"] = {
19089,
},
["Epaulières tempétueuses"] = {
19090,
},
["Pantalon runique en cuir"] = {
19091,
},
["Ceinture corrompue en cuir"] = {
19092,
},
["Cape en écailles d'Onyxia"] = {
19093,
22683,
},
["Epaulières en écailles de dragon noir"] = {
19094,
},
["Cuirasse vivante"] = {
19095,
},
["Jambières diablosaures"] = {
19097,
},
["Armure corrompue en cuir"] = {
19098,
},
["Epaulières en écailles de scorpide épaisses"] = {
19100,
},
["Epaulières volcaniques"] = {
19101,
},
["Armure runique en cuir"] = {
19102,
},
["Epaulières runiques en cuir"] = {
19103,
},
["Tunique de sabre-de-givre"] = {
19104,
},
["Cuirasse en écailles d'Onyxia"] = {
19106,
},
["Jambières en écailles de dragon noir"] = {
19107,
},
["Précision"] = {
44488,
59619,
60340,
74232,
74236,
104398,
177269,
},
["Thé sucré"] = {
19199,
},
["Pose des explosifs de Smokey"] = {
19250,
},
["Pied sûr"] = {
27954,
},
["Invocation d'un yéti mécanique"] = {
19363,
},
["Tueur de bêtes 33"] = {
19380,
},
["Gemme du serpent"] = {
19470,
},
["Appliquer le baume"] = {
19512,
62644,
220415,
244636,
},
["Apprivoiser un ours griffeglace"] = {
19548,
},
["Récupérer un Echantillon d'eau"] = {
19564,
19565,
},
["Placer l'aimant fantôme"] = {
19588,
},
["Vitesse du sanglier"] = {
34008,
},
["Récupération de mana"] = {
19634,
},
["Pierreprisme"] = {
19638,
},
["Passe-partout en argent"] = {
19646,
},
["Passe-partout en or"] = {
19649,
},
["Passe-partout en vrai-argent"] = {
19651,
},
["Passe-partout en arcanite"] = {
20709,
},
["Apprivoiser un grand sanglier des rochers"] = {
19674,
},
["Apprivoiser un léopard des neiges"] = {
19687,
},
["Apprivoiser un trotteur des plaines adulte"] = {
19688,
},
["Apprivoiser un traqueur des prairies"] = {
19689,
},
["Tueur de bêtes 18"] = {
19691,
144340,
},
["Apprivoiser un rapace"] = {
19692,
},
["Apprivoiser une rôdeuse Tissebois"] = {
19693,
},
["Apprivoiser un sanglier tacheté redoutable"] = {
19694,
},
["Inferno"] = {
165988,
},
["Apprivoiser un clampant de l'écume"] = {
19696,
},
["Apprivoiser un scorpide blindé"] = {
19697,
},
["Apprivoiser un rôdeur sabre-de-nuit"] = {
19699,
},
["Apprivoiser un hurleur strigide"] = {
19700,
},
["Bien nourri"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Utiliser le Colifichet"] = {
19719,
},
["Combiner les Pendentifs"] = {
19720,
},
["Serre d'effroi"] = {
19755,
},
["Grenade en thorium"] = {
19769,
19790,
},
["Crapaud mécanique"] = {
19772,
19793,
},
["Inspirer"] = {
325942,
},
["Bombe en sombrefer"] = {
19784,
19799,
},
["Rouage en thorium"] = {
19791,
},
["Carabine en thorium"] = {
19792,
},
["Lunettes de concentration extrême"] = {
19794,
},
["Tube en thorium"] = {
19795,
},
["Carabine en sombrefer"] = {
19796,
},
["Tir tranquillisant"] = {
19801,
},
["Petit dragon en arcanite"] = {
19804,
19830,
},
["Leurre ouvragé"] = {
19805,
19814,
},
["Convertisseur d'arcanite délicat"] = {
19815,
},
["Modulateur d'amplification vocale"] = {
19819,
},
["Bombe des Arcanes"] = {
19821,
19831,
},
["Faire le mort"] = {
209997,
},
["Lunettes de maître ingénieur"] = {
19825,
},
["Carabine sans défaut en arcanite"] = {
19833,
},
["Expert cuisinier"] = {
19886,
},
["Illusion : draconien noir"] = {
19937,
},
["Réveiller un péon"] = {
19938,
268033,
},
["Force excellente"] = {
20010,
},
["Endurance excellente"] = {
20011,
104397,
},
["Intelligence excellente"] = {
74235,
104403,
},
["Agilité excellente"] = {
25080,
44500,
44589,
},
["Vie majeure"] = {
20026,
},
["Mana majeur"] = {
20028,
},
["Vol de vie"] = {
20032,
},
["Polyvalence excellente"] = {
20009,
},
["Défense excellente"] = {
20015,
},
["Vitalité"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Carac. supérieures"] = {
20025,
44616,
},
["Frisson glacial"] = {
20029,
},
["Impact excellent"] = {
20030,
},
["Frappe excellente"] = {
20031,
},
["Arme impie"] = {
20033,
},
["Croisé"] = {
20034,
},
["Polyvalence majeure"] = {
20035,
33990,
44593,
},
["Intelligence majeure"] = {
20036,
27968,
34001,
104445,
},
["Essence éternelle supérieure"] = {
20039,
},
["Essence éternelle inférieure"] = {
20040,
},
["Annulateur du seigneur-commandant"] = {
20211,
},
["Graine de Gaïa enchantée"] = {
20269,
},
["Capture des termites"] = {
20274,
},
["Enterrer le Cadavre de Samuel"] = {
20364,
},
["Cristal de résonite enchanté"] = {
20513,
},
["Relier Chapitre 1"] = {
20529,
},
["Relier Chapitre 2"] = {
20530,
},
["Relier Chapitre 3"] = {
20531,
},
["Régénération"] = {
38325,
330615,
},
["Fureur sanguinaire"] = {
24571,
},
["Résistance à l’Ombre"] = {
302356,
},
["Rapidité"] = {
191644,
},
["Fauchevent"] = {
265236,
},
["Chope sans fin de John le Loqueteux"] = {
20587,
},
["Soupe de palourdes de Terremine"] = {
20626,
},
["Sac-médecine furbolg"] = {
20631,
},
["Pierre d’âme"] = {
20707,
},
["Invocation de la bannière"] = {
20737,
},
["Triage"] = {
20804,
},
["Aura vampirique"] = {
225130,
334547,
443855,
445046,
},
["Récupérer de l'eau redoutable"] = {
20814,
},
["Mantelet Cœur-de-braise"] = {
20848,
},
["Gants Cœur-de-braise"] = {
20849,
},
["Bottes du Magma"] = {
20853,
},
["Casque de la fournaise"] = {
20854,
},
["Bottes en écailles de dragon noir"] = {
20855,
},
["Ceinturon en anneaux de feu"] = {
20872,
},
["Epaulières en anneaux de feu"] = {
20873,
},
["Brassards en sombrefer"] = {
20874,
},
["Rhum de Rumsey"] = {
20875,
},
["Jambières en sombrefer"] = {
20876,
},
["Dgt Épines +1"] = {
20888,
},
["Déchireuse en sombrefer"] = {
20890,
},
["Destructeur en sombrefer"] = {
20897,
},
["Truite tête-mithril"] = {
20916,
},
["Insaisissable"] = {
107951,
109778,
109779,
},
["Filet d'Anuniaq"] = {
21014,
},
["Extase mélodieuse"] = {
21050,
},
["Écho d'Archimonde"] = {
21079,
},
["Transir"] = {
428644,
},
["Biscuit en pain d'épice"] = {
21143,
},
["Lait de poule du Voile d’hiver"] = {
21144,
},
["Lait de poule"] = {
21149,
},
["Eventreur sanguinolent"] = {
21151,
69180,
69181,
},
["Trembleterre"] = {
21152,
},
["Tranchant dilacérateur"] = {
21153,
},
["Œil de Sulfuras"] = {
21160,
},
["Marteau en sulfuron"] = {
21161,
265240,
},
["Boule de neige"] = {
21343,
25677,
401751,
},
["Œil céleste de Ryson"] = {
21171,
21425,
},
["Invocation de Frappe-tonnerre"] = {
21180,
},
["Invocation de frappe-ténèbres"] = {
21181,
},
["Faucheuse spinale"] = {
21185,
},
["Aspect de Neptulon"] = {
21332,
},
["Pose de la balise de Guse"] = {
21355,
},
["Quintessence aquatique : Eteindre la Rune du Cœur du Magma"] = {
21358,
},
["Pose de la balise de Jeztor"] = {
21370,
},
["Pose de la balise de Mulverick"] = {
21371,
},
["Traqueur du Syndicat (MURP) DND"] = {
21391,
},
["Breuvage de soin"] = {
21393,
21394,
},
["Pose de la balise de Ryson"] = {
21537,
21538,
},
["Créer un Déchiqueteur"] = {
21544,
21565,
},
["Nuage de spores"] = {
32642,
},
["Pose de la balise d'Ichman"] = {
21728,
},
["Pose de la balise de Slidore"] = {
21729,
},
["Pose de la balise de Vipore"] = {
21730,
},
["Muselière loup-de-givre"] = {
21794,
},
["Glissement de terrain"] = {
74246,
214396,
},
["Bonhomme de neige"] = {
21848,
},
["Drapeau de défi"] = {
21855,
},
["Collier de bélier d'Alterac"] = {
21866,
},
["Changeforme du druide moins coûteux"] = {
38314,
},
["Collecter le cristal orange liquide"] = {
21884,
},
["Purifier la vigne de Vylevrille"] = {
21885,
},
["Méditation"] = {
343141,
},
["Tranchante de l'hiver"] = {
21913,
},
["Puissance du givre"] = {
21920,
25074,
},
["Élixir de puissance du Givre"] = {
21923,
},
["Puissance de l’hiver"] = {
21931,
},
["Maître-neige 9000"] = {
21935,
21940,
},
["Renne"] = {
25675,
},
["Gants du Grandpère"] = {
21943,
},
["Chemise verte de fête"] = {
21945,
},
["Récite les mots de Cerebras"] = {
21950,
},
["Dissipation du poison"] = {
21954,
},
["Racine de tranchefouet"] = {
21955,
},
["Protection physique"] = {
21956,
},
["Crée l'Amulette d'union"] = {
21957,
},
["Vaillance"] = {
34511,
40724,
144300,
},
["Manifestation des esprits"] = {
21960,
},
["Marque de l'élu"] = {
21969,
},
["Lame-tonnerre"] = {
21992,
},
["Steak de loup tendre"] = {
22480,
},
["Remplir la flasque d'améthyste"] = {
22562,
},
["Rappel"] = {
196079,
196080,
262100,
},
["Invocation d'Ar'lia"] = {
22567,
},
["Luisant (noir)"] = {
22578,
},
["Mantelet de l’Aube de flammes"] = {
22593,
},
["Mantelet de l’Aube de givre"] = {
22594,
},
["Mantelet de l’Aube de l’ombre"] = {
22596,
},
["Mantelet de l’Aube de la nature"] = {
22597,
},
["Mantelet de l’Aube des Arcanes"] = {
22598,
},
["Mantelet de l’Aube chromatique"] = {
22599,
},
["Disque de force réactif"] = {
22618,
22620,
22797,
},
["Griffes d'Eskhandar"] = {
22639,
244041,
},
["Rage d'Eskhandar"] = {
22640,
},
["Robot réparateur 74A"] = {
22700,
22704,
},
["Gants en peau d'ombre"] = {
22711,
},
["Palefroi de guerre noir"] = {
22717,
},
["Kodo de guerre noir"] = {
22718,
},
["Trotteur de bataille noir"] = {
22719,
},
["Bélier de guerre noir"] = {
22720,
},
["Raptor de guerre noir"] = {
22721,
},
["Cheval de guerre squelette rouge"] = {
22722,
},
["Tigre de guerre noir"] = {
22723,
},
["Loup de guerre noir"] = {
22724,
},
["Renfort d'armure du Magma"] = {
22725,
22727,
},
["Potion de régénération majeure"] = {
22732,
},
["Tenue d'ogre gordok"] = {
22736,
},
["Réduction de durée de désarmement"] = {
43588,
},
["Puissance des sorts"] = {
22749,
27917,
32956,
35337,
36432,
39201,
47816,
48875,
51984,
62959,
144130,
},
["Pouvoir de guérison"] = {
22750,
23802,
25079,
28491,
36347,
},
["Fureur des Loups-de-givre"] = {
175618,
},
["Pierre à aiguiser élémentaire"] = {
22756,
22757,
},
["Couvre-bras Cœur-de-braise"] = {
22759,
},
["Courante-surprise"] = {
22761,
},
["Brise-genou (Rage réduite)"] = {
22778,
},
["Hyperviseur Biznicks 247 x 128"] = {
22779,
22793,
},
["Grog vert gordok"] = {
22789,
},
["Bière-massue de Kreeg"] = {
22790,
},
["Planter épineux"] = {
22792,
},
["Carabine de tireur d'élite endurci"] = {
22795,
},
["Vitesse de loup fantôme"] = {
22801,
},
["Respiration aquatique supérieure"] = {
22807,
175844,
},
["Éclats stellaires"] = {
184876,
},
["Arcanum de rapidité"] = {
22840,
},
["Arcanum de focalisation"] = {
22844,
},
["Arcanum de protection"] = {
22846,
},
["Augmente de 35 les dégâts des sorts infligés aux Morts-vivants"] = {
22849,
},
["Dégâts du familier augmentés (chasseur)"] = {
22854,
},
["Dégâts d'Éclair de feu du diablotin augmentés"] = {
22855,
},
["Représailles"] = {
52423,
335718,
},
["Ceinture de l'archimage"] = {
22866,
},
["Gants en gangrétoffe"] = {
22867,
},
["Gants du feu d'enfer"] = {
22868,
},
["Gants en étoffe lunaire"] = {
22869,
},
["Cape de sauvegarde"] = {
22870,
},
["Annulation du contrôle des foules (voleur)"] = {
22891,
},
["Robe en étoffe lunaire"] = {
22902,
},
["Plonge la lame dans le cœur d'Onyxia"] = {
22906,
},
["Ceinturon de clairvoyance"] = {
22921,
},
["Bottes de la mangouste"] = {
22922,
},
["Brassards de vol rapide"] = {
22923,
},
["Cape chromatique"] = {
22926,
},
["Peau du Fauve"] = {
22927,
},
["Cape changeante"] = {
22928,
},
["Scelle le fragment de Gangrevigne"] = {
22949,
},
["Fonte de l'élémentium enchanté"] = {
22967,
},
["Fureur d’Illidan"] = {
22988,
},
["La Séparation"] = {
22989,
},
["La Fusion"] = {
22990,
},
["Etendard de bataille"] = {
23034,
23035,
23538,
23539,
170479,
170482,
},
["Robot d'alarme gnome"] = {
23096,
},
["Invocation d'un robot d'alarme gnome"] = {
23004,
},
["Puissante charge d'hydroglycérine"] = {
23008,
23080,
},
["Invocation d'un orphelin"] = {
23012,
23013,
},
["Prison de cristal"] = {
23015,
},
["Augmentation de l'absorption du Bouclier de mana"] = {
23037,
144318,
144319,
},
["Prononcer l'Anathème"] = {
23041,
},
["Prononcer la Bénédiction"] = {
23042,
},
["Interruption réduite au lancement d'Attaque mentale"] = {
23043,
},
["Augmentation de la durée de Cri psychique"] = {
23044,
},
["Interruption réduite au lancement de Douleur brûlante"] = {
23046,
},
["Augmentation de la durée de Sprint"] = {
23049,
},
["Raviver Kroshius"] = {
23054,
},
["Réparer Cloche du rituel (DND)"] = {
23058,
},
["Réparer le Nœud d'énergie"] = {
23061,
},
["Réparer Chandelle du rituel (DND)"] = {
23062,
},
["Dynamite dense"] = {
23063,
},
["Lancer de rocher"] = {
23065,
409277,
},
["Dynamite Ev-Lan II"] = {
23069,
},
["Altérateur de vrai-argent"] = {
23071,
},
["Réflectoglace gyrogivre"] = {
23077,
},
["Défibrillateur gobelin XL"] = {
23078,
},
["Recombobulateur majeur"] = {
23079,
},
["Réflectoflamme hyper-radiant"] = {
23081,
},
["Réflectombre ultra-flash"] = {
23082,
},
["Réflectofeu"] = {
23097,
},
["Œil de la divinité"] = {
23101,
},
["Agrandisseur de monde"] = {
23126,
23129,
},
["Porte de la mort"] = {
48810,
},
["Réflectogivre"] = {
23131,
},
["Réflectombre"] = {
23132,
172691,
},
["Bombe gobeline"] = {
23134,
},
["Balle en cuir lourd"] = {
23135,
23190,
},
["Libérer J'eevee"] = {
23136,
},
["Equilibre de la Lumière et de l'Ombre"] = {
23151,
},
["Invocation d'un destrier de l'effroi xorothien"] = {
23152,
},
["Réduction de concentration du Tir des Arcanes"] = {
23157,
},
["Corruption de l'Ombre"] = {
23179,
},
["Libération de diablotin"] = {
23180,
213451,
},
["Création de Rhok'delar"] = {
23192,
},
["Placer Clairvoyant"] = {
23204,
},
["Exorcisme des esprits"] = {
23208,
},
["Sabre-de-brume rapide"] = {
23219,
},
["Sabre-de-l'aube rapide"] = {
23220,
},
["Sabre-de-givre rapide"] = {
23221,
},
["Mécanotrotteur jaune rapide"] = {
23222,
},
["Mécanotrotteur blanc rapide"] = {
23223,
},
["Mécanotrotteur vert rapide"] = {
23225,
},
["Palomino rapide"] = {
23227,
},
["Palefroi blanc rapide"] = {
23228,
},
["Palefroi bai rapide"] = {
23229,
},
["Bénédiction"] = {
23236,
222275,
},
["Bélier brun rapide"] = {
23238,
},
["Bélier gris rapide"] = {
23239,
},
["Bélier blanc rapide"] = {
23240,
},
["Raptor bleu rapide"] = {
23241,
},
["Raptor vert olive rapide"] = {
23242,
},
["Raptor orange rapide"] = {
23243,
},
["Cheval de guerre squelette violet"] = {
23246,
},
["Grand kodo blanc"] = {
23247,
},
["Grand kodo gris"] = {
23248,
},
["Grand kodo brun"] = {
23249,
},
["Loup brun rapide"] = {
23250,
},
["Loup des bois rapide"] = {
23251,
},
["Loup gris rapide"] = {
23252,
},
["Rachat de l'âme"] = {
23254,
},
["Aura ardente"] = {
23266,
},
["Puissance éphémère"] = {
23271,
},
["Jugement Sceau du croisé augmenté"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Bannière de la Lame d'ébène"] = {
23301,
},
["Sabre-tempête rapide"] = {
23338,
},
["Transmogrifier !"] = {
23359,
},
["Brassards barbares"] = {
23399,
},
["Magie sauvage"] = {
53909,
},
["Gueule d'acier albinos"] = {
23428,
},
["Gueule d'acier caouanne"] = {
23429,
},
["Gueule d'acier olivâtre"] = {
23430,
},
["Gueule d'acier luth"] = {
23431,
},
["Gueule d'acier imbriquée"] = {
23432,
},
["Transporteur (Long-Guet)"] = {
23442,
},
["Transporteur gnome"] = {
23453,
},
["Berserker"] = {
59621,
},
["Aura de protection"] = {
23506,
},
["Feu d'artifice « Explosion serpentine »"] = {
23507,
},
["Hurleur loup-de-givre"] = {
23509,
},
["Destrier de bataille foudrepique"] = {
23510,
},
["Placer le message pour les Marteaux-hardis"] = {
23514,
},
["Minuscule dragon rouge"] = {
23530,
},
["Minuscule dragon vert"] = {
23531,
},
["Rations enrichies du goulet des Chanteguerres"] = {
23540,
},
["Rations de fer du goulet des Chanteguerres"] = {
23541,
},
["Rations de campagne du goulet des Chanteguerres"] = {
23542,
},
["Loofa"] = {
23595,
},
["Flèche de dispersion"] = {
191164,
},
["Réduire la menace"] = {
23604,
},
["Vulnérabilité aux sorts"] = {
23605,
},
["Ceinture épaisse grumegueule"] = {
23628,
},
["Bottes lourdes grumegueules"] = {
23629,
},
["Ceinturon de l'Aube"] = {
23632,
},
["Gants de l'Aube"] = {
23633,
},
["Heaume en sombrefer"] = {
23636,
},
["Gantelets en sombrefer"] = {
23637,
},
["Amnistie noire"] = {
23638,
},
["Fureur noire"] = {
23639,
},
["Sable de sablier"] = {
23645,
},
["Main d'ébène"] = {
23650,
},
["Garde noire"] = {
23652,
},
["Tombe-nuit"] = {
23653,
},
["Sagesse des Grumegueules"] = {
23662,
},
["Mantelet des Grumegueules"] = {
23663,
},
["Bottes de l'Aube d'argent"] = {
23664,
},
["Epaulières de l'Aube d'argent"] = {
23665,
},
["Robe Cœur-de-braise"] = {
23666,
},
["Jambières Cœur-de-braise"] = {
23667,
},
["Suite de Fauves"] = {
23677,
},
["Suite de Seigneurs de guerre"] = {
23678,
},
["Suite d'Élémentaires"] = {
23679,
},
["Suite de Portails"] = {
23680,
},
["Héroïsme"] = {
23689,
32955,
39200,
},
["Néant distordu"] = {
23701,
},
["Aura du dragon bleu"] = {
23688,
},
["Biscuit de manne d'Alterac"] = {
23692,
},
["Eau de source d'Alterac"] = {
23698,
},
["Pouvoir des Grumegueules"] = {
23703,
},
["Batailleurs grumegueules"] = {
23704,
},
["Bottines de l'aube"] = {
23705,
},
["Mantelet doré de l'Aube"] = {
23706,
},
["Ceinture de lave"] = {
23707,
},
["Gantelets chromatiques"] = {
23708,
},
["Ceinture du Magma"] = {
23709,
},
["Ceinture de la fournaise"] = {
23710,
},
["Fureur indomptée"] = {
23719,
},
["Bénédiction du Livre noir"] = {
23720,
},
["Imprégnation des Arcanes"] = {
23721,
51987,
},
["Vivacité d'esprit"] = {
23723,
},
["Rune de transformation"] = {
23724,
},
["Don de vie"] = {
23725,
339643,
378283,
},
["Totem venimeux"] = {
23726,
},
["Lumière aveuglante"] = {
23733,
},
["Alignement sur la nature"] = {
23734,
},
["Égide de préservation"] = {
23780,
},
["Sérum anti-venin puissant"] = {
23786,
23787,
},
["Polyvalence d’argent"] = {
23801,
},
["Polyvalence renforcée"] = {
23803,
53764,
104393,
},
["Intelligence renforcée"] = {
23804,
60344,
96262,
},
["Jubelin"] = {
23811,
},
["Eclosion"] = {
23851,
},
["Recharge de jubelin"] = {
23853,
},
["Sanguinaire"] = {
183846,
},
["Sceau de l'Aube"] = {
23930,
},
["Puissance des anciens"] = {
35733,
},
["Objet - Vitesse de course (mineure)"] = {
23990,
},
["Absorption des dégâts"] = {
23991,
25746,
25747,
25750,
},
["Don de la moisson"] = {
24006,
},
["Gilet en vignesang"] = {
24091,
},
["Jambières en vignesang"] = {
24092,
},
["Bottes en vignesang"] = {
24093,
},
["Pourpoint en peau de chauve-souris primordiale"] = {
24121,
},
["Gants en peau de chauve-souris primordiale"] = {
24122,
},
["Brassards en peau de chauve-souris primordiale"] = {
24123,
},
["Cuirasse du tigre-sang"] = {
24124,
},
["Epaulières du tigre-sang"] = {
24125,
},
["Cuirasse d'âmesang"] = {
24136,
},
["Epaulières d'âmesang"] = {
24137,
},
["Gantelets d'âmesang"] = {
24138,
},
["Cuirasse de ténébrâme"] = {
24139,
},
["Jambières de ténébrâme"] = {
24140,
},
["Epaulières de ténébrâme"] = {
24141,
},
["Présence de la puissance"] = {
24149,
},
["Cachet du syncrétiste"] = {
24160,
},
["Caresse de la mort"] = {
24161,
334728,
},
["Appel de l'épervier"] = {
24162,
},
["Étreinte vigilante du vaudouisan"] = {
24163,
},
["Présence de la vision"] = {
24164,
},
["Maléfice houdou"] = {
24165,
},
["Aura prophétique"] = {
24167,
},
["Caresse de l'animiste"] = {
24168,
},
["Marteau de la justice amélioré"] = {
24188,
},
["Mot de pouvoir : Bouclier amélioré"] = {
24191,
},
["Offrande à Uther"] = {
24194,
},
["Offrande à Grom"] = {
24195,
},
["Augmente de 48 les dégâts des sorts infligés aux Morts-vivants"] = {
24197,
},
["Rune de l'Aube"] = {
24198,
},
["Décapitation"] = {
25669,
},
["Raptor razzashi rapide"] = {
24242,
},
["Relier les têtes"] = {
24245,
},
["Hachoir zulien"] = {
24251,
},
["Tigre zulien rapide"] = {
24252,
},
["Sifflement du serpent"] = {
24254,
},
["Coup écrasant de Jeklik"] = {
24257,
},
["Extinction"] = {
24264,
68283,
279531,
},
["Accélération mentale de Mar'li"] = {
24268,
},
["Poupée vaudou percée DRU DND"] = {
24279,
},
["Poupée vaudou percée HUN DND"] = {
24280,
},
["Poupée vaudou percée ROG DND"] = {
24281,
},
["Poupée vaudou percée MAG DND"] = {
24282,
},
["Poupée vaudou percée PRT DND"] = {
24284,
},
["Poupée vaudou percée PAL DND"] = {
24285,
},
["Poupée vaudou percée SHM DND"] = {
24288,
},
["Poupée vaudou percée WAR DND"] = {
24289,
},
["Poupée vaudou percée WLK DND"] = {
24290,
},
["Tueur de dragons 48"] = {
24291,
},
["Tueur de dragons 117"] = {
24292,
},
["+14 à la compétence de pêche"] = {
24301,
174481,
},
["Ligne de pêche en éternium"] = {
24302,
},
["Ombre"] = {
107905,
},
["Guillotine"] = {
1291728,
},
["Siphon de sang"] = {
264108,
273516,
},
["Lancer de la pointe de Pagle - Créer Appât au Puant de vase"] = {
24325,
},
["Sang vicié"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Maître pêcheur"] = {
24347,
},
["Résistance à la Peur 4"] = {
24351,
},
["Fureur du diablosaure"] = {
24352,
},
["Instinct primal"] = {
50708,
273987,
},
["Bénédiction du chapelet"] = {
24354,
},
["Lunettes en vignesang"] = {
24356,
},
["Lentille en vignesang"] = {
24357,
},
["Sommeil sans rêve supérieur"] = {
24360,
},
["Élixir de sang de Troll puissant"] = {
24361,
24368,
},
["Élixir magesang"] = {
24363,
24365,
},
["Libre action ravivée"] = {
24364,
},
["Potion de sommeil sans rêve supérieure"] = {
24366,
},
["Potion de vive action"] = {
24367,
},
["Esprit de Zanza"] = {
24382,
},
["Rapidité de Zanza"] = {
24383,
},
["Mangue d’essence"] = {
24384,
},
["Lésions cérébrales"] = {
24388,
35409,
308776,
},
["Feu du chaos"] = {
24389,
},
["Gelée soudaine"] = {
24392,
},
["Bottes en sombrefer"] = {
24399,
},
["Rations de campagne du bassin Arathi"] = {
24409,
},
["Rations de fer du bassin Arathi"] = {
24410,
},
["Rations enrichies du bassin Arathi"] = {
24411,
},
["Brillance de Zanza"] = {
24417,
},
["Ragoût épais de crocilisque"] = {
24418,
},
["Signet de sérénité zandalar"] = {
24420,
},
["Signet de mojo zandalar"] = {
24421,
},
["Signet de puissance zandalar"] = {
24422,
},
["Flacon de diamant"] = {
24427,
},
["Brise-genou amélioré"] = {
24428,
},
["Contresort amélioré"] = {
24429,
},
["Pluie de feu/Flammes infernales améliorées"] = {
24430,
},
["Feindre la mort amélioré"] = {
24432,
},
["Coup de pied amélioré"] = {
24434,
},
["Lumière éclatante"] = {
24498,
},
["Bouclier dynamisé"] = {
24499,
},
["Refocalisation"] = {
24531,
},
["Explosion d'énergie"] = {
24532,
},
["Toucher guérisseur agile"] = {
24542,
},
["Destruction massive"] = {
24543,
},
["Toute-puissance des Arcanes"] = {
24544,
},
["Soins accélérés"] = {
24546,
},
["Armure fragile"] = {
24574,
},
["Moulinet cassé de Pagle"] = {
24610,
},
["Puissance instable"] = {
24658,
},
["Force inconstante"] = {
24661,
},
["Bourbie"] = {
24696,
},
["Cuirasse de rêvécaille"] = {
24703,
},
["Lancement de boule puante"] = {
24706,
},
["Costume de pirate"] = {
24717,
},
["Costume de ninja"] = {
24718,
},
["Costume de Gnome lépreux"] = {
24719,
},
["Costume aléatoire"] = {
24720,
},
["Costume de squelette"] = {
24724,
},
["Nommer un adjoint de Nozdormu"] = {
24726,
},
["Costume de chauve-souris"] = {
24733,
},
["Costume de fantôme"] = {
24737,
},
["Costume de feu follet"] = {
24741,
},
["Dessiner les glyphes anciens"] = {
24815,
95168,
},
["Pierre de pouvoir sacrée"] = {
24833,
},
["Brassards de crache-feu"] = {
24846,
},
["Gantelets de crache-feu"] = {
24847,
},
["Cuirasse de crache-feu"] = {
24848,
},
["Brassards de traqueuse des sables"] = {
24849,
},
["Gantelets de traqueuse des sables"] = {
24850,
},
["Cuirasse de traqueuse des sables"] = {
24851,
},
["Totem Fontaine de mana"] = {
24854,
},
["Orbe sanctifié"] = {
24865,
},
["Création d'un blason de signal : Feu"] = {
24874,
},
["Cachet terrestre"] = {
24884,
},
["Création d'un blason de signal : Air"] = {
24885,
},
["Création d'un blason de signal : Terre"] = {
24887,
},
["Création d'un blason de signal : Eau"] = {
24888,
},
["Création d'une chevalière de signal : Feu"] = {
24889,
},
["Création d'une chevalière de signal : Air"] = {
24890,
},
["Création d'une chevalière de signal : Terre"] = {
24891,
},
["Création d'une chevalière de signal : Eau"] = {
24892,
},
["Création d'un sceptre de signal : Feu"] = {
24895,
},
["Création d'un sceptre de signal : Air"] = {
24896,
},
["Création d'un sceptre de signal : Terre"] = {
24897,
},
["Création d'un sceptre de signal : Eau"] = {
24898,
},
["Jambières runiques ténébreuses"] = {
24901,
},
["Ceinture runique ténébreuse"] = {
24902,
},
["Bottes runiques ténébreuses"] = {
24903,
},
["Gantelets de sombrerune"] = {
24912,
},
["Heaume de sombrerune"] = {
24913,
},
["Cuirasse de sombrerune"] = {
24914,
},
["Bonbon de la Sanssaint"] = {
24930,
},
["Tunique de dragonnet noir"] = {
24940,
},
["Nettoyer la boule puante"] = {
24973,
96030,
97187,
100052,
},
["Albie"] = {
24988,
},
["Tueur d’élémentaires"] = {
74211,
},
["Explosion d'acide"] = {
24993,
},
["Soins des âges"] = {
24998,
},
["Totem des esprits"] = {
79614,
},
["Murki"] = {
25018,
},
["Lance-flammes"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Rhum doux de Rumsey"] = {
25037,
},
["Menace"] = {
25072,
},
["Finesse"] = {
25084,
},
["Huile de sorcier mineure"] = {
25117,
25124,
},
["Huile de mana mineure"] = {
25118,
25125,
},
["Huile de sorcier inférieure"] = {
25119,
25126,
},
["Huile de mana inférieure"] = {
25120,
25127,
},
["Huile de sorcier"] = {
25121,
25128,
},
["Huile de sorcier brillante"] = {
25122,
25129,
},
["Huile de mana brillante"] = {
25123,
25130,
},
["Transmutation : Feu élémentaire"] = {
25146,
},
["Suinteux dégoûtant"] = {
25162,
},
["Amulette de la lune"] = {
25207,
25339,
},
["Collier de bataille épais doré"] = {
25211,
25320,
},
["Anneau de pierre de lune pernicieux"] = {
25323,
},
["Feu d'artifice"] = {
25465,
},
["Pendentif du bouclier d'agate"] = {
25606,
25610,
},
["Pendentif de jade d'explosion"] = {
25607,
25618,
},
["Pendentif de citrine de soin doré"] = {
25608,
25622,
},
["Coup de poing lourd en fer"] = {
25612,
},
["Pendentif à la rose d'argent"] = {
25614,
},
["Anneau de citrine flamboyant"] = {
25617,
},
["L’Œil de jade"] = {
25619,
},
["Pyro-côtelettes de chimaerok à la Dirge"] = {
25659,
},
["Narain !"] = {
25688,
},
["Nourriture cérébrale"] = {
25690,
25691,
25692,
25693,
42309,
},
["Sagerelle fumée"] = {
25704,
},
["Relier Le draconique pour les nuls"] = {
25719,
},
["Déposer le butin"] = {
25720,
},
["Rhum brun de Rumsey"] = {
25722,
},
["Énergie primordiale"] = {
1225835,
},
["Disjonction mystique"] = {
25767,
},
["Placer la bouée en arcanite"] = {
25783,
},
["Torche d'invocation de démon"] = {
25793,
},
["Rhum de Rumsey label noir"] = {
25804,
},
["Dissipation"] = {
265007,
441153,
},
["Pétards"] = {
25822,
},
["Tache lumineuse"] = {
25823,
},
["Bébé requin"] = {
25849,
},
["Tête légère"] = {
25851,
},
["Chope de fête vide"] = {
25853,
},
["Choc de terre"] = {
25891,
},
["Grâce de la terre"] = {
25892,
},
["Dégâts des armes"] = {
25901,
26596,
26598,
33488,
40723,
},
["Sorts explosifs"] = {
25906,
},
["Char d'assaut qiraji bleu"] = {
25953,
},
["Délice de sagerelle"] = {
25954,
},
["Gâteau aux fruits secs de Graccu"] = {
25990,
},
["Gui"] = {
26004,
},
["Santé !"] = {
26008,
},
["Yéti mécanique paisible"] = {
26010,
26011,
},
["Justification"] = {
441092,
441093,
},
["Poursuite de la justice"] = {
441564,
441565,
441566,
},
["Baies de fleur-de-vent"] = {
26030,
},
["Mini-bonhomme de neige"] = {
26045,
},
["Char d'assaut qiraji rouge"] = {
26054,
},
["Char d'assaut qiraji jaune"] = {
26055,
},
["Char d'assaut qiraji vert"] = {
26056,
},
["Défenseur des Grumegueules"] = {
26066,
},
["Invocation d'un grinche mécanique"] = {
26067,
},
["Esprit des fêtes"] = {
26074,
},
["Bourse d'âme"] = {
26085,
},
["Sac en gangrétoffe"] = {
26086,
},
["Sac en gangrétoffe du Magma"] = {
26087,
},
["Aperçu de la folie"] = {
26108,
},
["Réputation auprès de Hurlevent"] = {
420226,
},
["Réputation auprès d’Orgrimmar"] = {
420225,
},
["Clairvoyance d'obsidienne"] = {
26166,
},
["Epines chitineuses"] = {
26168,
},
["Dim Sum"] = {
26263,
},
["Création d'une pierre d'Elune"] = {
26265,
},
["Maîtrise du feu supérieure"] = {
26276,
},
["Élixir de maîtrise du Feu supérieure"] = {
26277,
},
["Gants tempétueux"] = {
26279,
},
["Petite fusée rouge"] = {
26286,
26418,
},
["Petite fusée bleue"] = {
26291,
26416,
},
["Petite fusée verte"] = {
26292,
26417,
},
["Petite fusée violette"] = {
26293,
},
["Petite fusée blanche"] = {
26294,
},
["Petite fusée jaune"] = {
26295,
},
["Lanceur de feux d'artifice"] = {
26298,
26442,
129586,
},
["Lanceur de chapelets"] = {
26299,
26443,
},
["Chapelet de fusées bleu"] = {
26304,
},
["Chapelet de feux d'artifice verts"] = {
26325,
},
["Chapelet de feux d'artifice violets"] = {
26326,
},
["Chapelet de feux d'artifice rouges"] = {
26327,
},
["Chapelet de feux d'artifice blancs"] = {
26328,
},
["Chapelet de feux d'artifice jaunes"] = {
26329,
},
["Grande fusée bleue"] = {
26333,
26420,
},
["Grande fusée verte"] = {
26334,
26421,
},
["Grande fusée violette"] = {
26335,
},
["Grande fusée rouge"] = {
26336,
26422,
},
["Grande fusée blanche"] = {
26337,
},
["Grande fusée jaune"] = {
26338,
},
["Invitation lunaire"] = {
26373,
},
["Chandelle d'Elune"] = {
26374,
},
["Alcool Lueur de lune"] = {
26389,
},
["Appel du tentacule"] = {
26391,
463301,
},
["Bénédiction d'Elune"] = {
247066,
},
["Voile arcanique"] = {
26400,
},
["Robe de fête"] = {
26403,
},
["Habit de fête"] = {
26407,
},
["Chapelet de fusées bleues"] = {
26423,
},
["Chapelet de fusées vertes"] = {
26424,
},
["Chapelet de fusées rouges"] = {
26425,
},
["Chapelet de grandes fusées bleues"] = {
26426,
},
["Chapelet de grandes fusées vertes"] = {
26427,
},
["Chapelet de grandes fusées rouges"] = {
26428,
},
["Bouclier mercurien"] = {
26463,
},
["Bouclier persistant"] = {
26467,
},
["Ecusson de garde-essaim"] = {
26480,
},
["Grand chapelet de feux d'artifice bleus"] = {
26488,
},
["Grand chapelet de feux d'artifice verts"] = {
26490,
},
["Grand chapelet de feux d'artifice violets"] = {
26516,
},
["Grand chapelet de feux d'artifice rouges"] = {
26517,
},
["Grand chapelet de feux d'artifice blancs"] = {
26518,
},
["Grand chapelet de feux d'artifice jaunes"] = {
26519,
},
["Fusée lunaire porte-bonheur"] = {
26521,
},
["Renne de l'Hiver"] = {
26529,
},
["Assistant du Père Hiver"] = {
26533,
},
["Petite assistante de l'Hiver"] = {
26541,
},
["Chouette de jade"] = {
26551,
120501,
131897,
},
["Invocation de la porte d'Arete"] = {
26560,
},
["Pendentif d'aigue-marine du guerrier"] = {
26562,
},
["Lièvre doré"] = {
26571,
},
["Panthère de perle noire"] = {
26576,
},
["Camouflage 3"] = {
26578,
},
["Crabe en vrai-argent"] = {
26581,
},
["Ouverture du Coffre de scarabées"] = {
26587,
},
["Ouverture du Coffre de scarabées supérieur"] = {
26588,
},
["Sanglier en vrai-argent"] = {
26593,
},
["Serpent de rubis"] = {
26599,
},
["Chouette d'émeraude"] = {
26600,
},
["Couronne de sang"] = {
26605,
26920,
},
["Crabe de diamant noir"] = {
26609,
},
["Scorpide en sombrefer"] = {
26614,
},
["Char d'assaut qiraji noir"] = {
26656,
},
["Guérison du poison"] = {
26677,
},
["Création de Cœur en sucre"] = {
26678,
},
["Eau de Cologne"] = {
26681,
},
["Parfum"] = {
26682,
},
["Rouleau de tisse-néant imprégné"] = {
26747,
},
["Sac en tisse-néant imprégné"] = {
26749,
},
["Rouleau d'âmétoffe"] = {
26750,
},
["Étoffe lunaire primordiale"] = {
26751,
},
["Ceinture du feu-sorcier"] = {
26752,
},
["Gants du feu-sorcier"] = {
26753,
},
["Robe du feu-sorcier"] = {
26754,
},
["Sac du feu-sorcier"] = {
26755,
},
["Epaulières en tisse-ombre gelé"] = {
26756,
},
["Bottes en tisse-ombre gelé"] = {
26757,
},
["Robe en tisse-ombre gelé"] = {
26758,
},
["Ombresac d'ébène"] = {
26759,
},
["Ceinture d'étoffe lunaire primordiale"] = {
26760,
},
["Epaulières d'étoffe lunaire primordiale"] = {
26761,
},
["Robe d'étoffe lunaire primordiale"] = {
26762,
},
["Sac d'étoffe lunaire primordiale"] = {
26763,
},
["Robe en tisse-néant"] = {
26773,
},
["Tunique en tisse-néant"] = {
26774,
},
["Pantalon en tisse-néant imprégné"] = {
26775,
},
["Bottes en tisse-néant imprégné"] = {
26776,
},
["Robe en tisse-néant imprégné"] = {
26777,
},
["Tunique en tisse-néant imprégné"] = {
26778,
},
["Gants d'âmétoffe"] = {
26779,
},
["Epaulières d'âmétoffe"] = {
26780,
},
["Gilet d'âmétoffe"] = {
26781,
},
["Brassards en tisse-arcane"] = {
26782,
},
["Bottes en tisse-arcane"] = {
26783,
},
["Robe en tisse-arcane"] = {
26784,
},
["Éclat de l'étoile tombée"] = {
26789,
},
["Couverture à pique-nique"] = {
26846,
},
["Figurine de lièvre doré"] = {
26873,
},
["Figurine de panthère de perle noire"] = {
26875,
},
["Couronne de rubis de restauration"] = {
26878,
},
["Figurine de crabe en vrai-argent"] = {
26881,
},
["Figurine de sanglier en vrai-argent"] = {
26882,
},
["La garde d'aigue-marine"] = {
26887,
},
["Bague émaillée de gemmes"] = {
26896,
},
["Collier d'opale d'impact"] = {
26897,
},
["Cœur brisé"] = {
71909,
},
["Donner Bracelet d'amitié"] = {
26899,
},
["Figurine de serpent de rubis"] = {
26900,
},
["Couronne d'émeraude de destruction"] = {
26906,
},
["Figurine de chouette d'émeraude"] = {
26909,
},
["Anneau des ombres amères"] = {
26910,
},
["Figurine de crabe de diamant noir"] = {
26912,
},
["Figurine de scorpide en sombrefer"] = {
26914,
},
["Collier de la tour de diamant"] = {
26915,
},
["Pendentif de l'épée en arcanite"] = {
26918,
},
["Bandage en tisse-néant"] = {
27032,
},
["Bandage épais en tisse-néant"] = {
27033,
},
["Camouflage +8"] = {
27037,
},
["Points de vie du familier augmentés +3%"] = {
27038,
},
["Coups critiques du familier augmentés +2%"] = {
27043,
},
["Morceau gauche de l'amulette du seigneur Valthalak"] = {
27146,
},
["Invocation de Mor Sabot-gris DND"] = {
27184,
},
["Invocation d'Isalien DND"] = {
27190,
},
["Invocation de Jarien et Sothos DND"] = {
27191,
},
["Invocation de Kormok DND"] = {
27201,
},
["Invocation du seigneur Valthalak DND"] = {
27202,
},
["Invocation Divers DND"] = {
27203,
},
["Dégâts du familier augmentés +3%"] = {
27206,
},
["Armure du familier augmentée +10%"] = {
27225,
},
["Gloubie"] = {
27241,
},
["Siphon d'énergie"] = {
65008,
},
["Insuffler l'esprit du seigneur Valthalak DND"] = {
27360,
},
["Alambic ectoplasmique"] = {
27433,
},
["Invocation de Thelrin DND"] = {
27517,
},
["Réduction des dégâts des sorts"] = {
27518,
},
["Mana Drain Trigger"] = {
27522,
},
["Armure en obsidienne"] = {
27539,
},
["Silence Trigger"] = {
27561,
},
["Colportecœur"] = {
27570,
},
["Cascade de roses"] = {
27571,
},
["Ceinture lourde en obsidienne"] = {
27585,
},
["Bouclier dentelé en obsidienne"] = {
27586,
},
["Cuirasse épaisse en obsidienne"] = {
27587,
},
["Ceinture légère en obsidienne"] = {
27588,
},
["Emprise noire du Destructeur"] = {
27589,
},
["Tunique de mailles en obsidienne"] = {
27590,
},
["Révélateur de fantômes extradimensionnel"] = {
27616,
},
["Bloc de glace"] = {
361059,
397291,
397292,
397293,
},
["Élixir de résistance"] = {
27652,
},
["Élixir d'esquive"] = {
27653,
},
["Bourse enchantée en tisse-mage"] = {
27658,
},
["Sac enchanté en étoffe runique"] = {
27659,
},
["Grand sac d'enchantement"] = {
27660,
},
["Cœur d'artichaut"] = {
27661,
},
["Lancer une flèche de Cupidon"] = {
27662,
},
["Cadeau d'amitié de Hurlevent"] = {
27664,
},
["Cadeau d'amitié de Forgefer"] = {
27665,
},
["Cadeau d'amitié de Darnassus"] = {
27666,
},
["Création d'un assortiment de cadeaux de l'Alliance"] = {
27667,
},
["Création d'un assortiment de cadeaux de la Horde"] = {
27668,
},
["Cadeau d'amitié d'Orgrimmar"] = {
27669,
},
["Cadeau d'amitié des Pitons-du-Tonnerre"] = {
27670,
},
["Cadeau d'amitié de Fossoyeuse"] = {
27671,
},
["Infusion chromatique"] = {
27675,
},
["Création d'un sac de pain artisanal de Hurlevent"] = {
27700,
},
["Création d'un monceau de cartes de Hurlevent"] = {
27701,
},
["Création de Serments de loyauté de Hurlevent"] = {
27702,
},
["Création d'un ballot de cartes de Forgefer"] = {
27703,
},
["Création de Serments de loyauté de Forgefer"] = {
27704,
},
["Création d'une caisse de bière artisanale de Forgefer"] = {
27706,
},
["Création d'une boîte de sculptures sur bois de Darnassus"] = {
27708,
},
["Création d'une pile de cartes de Darnassus"] = {
27709,
},
["Création de Serments de loyauté de Darnassus"] = {
27710,
},
["Création d'un paquet de cartes d'Orgrimmar"] = {
27711,
},
["Création d'une boîte de tartelettes d'Orgrimmar"] = {
27712,
},
["Création de Serments de loyauté d'Orgrimmar"] = {
27713,
},
["Création d'un panier de fleurs des Pitons-du-Tonnerre"] = {
27714,
},
["Création d'un sac de cartes des Pitons-du-Tonnerre"] = {
27715,
},
["Création de Serments de loyauté des Pitons-du-Tonnerre"] = {
27716,
},
["Création d'un recueil de poèmes romantiques de Fossoyeuse"] = {
27717,
},
["Création d'une liasse de cartes de Fossoyeuse"] = {
27718,
},
["Création de Serments de loyauté de Fossoyeuse"] = {
27719,
},
["Sac d'herbes cénarien"] = {
27724,
},
["Sacoche de Cénarius"] = {
27725,
},
["Morceau droit de l'amulette du seigneur Valthalak"] = {
27738,
},
["Morceau supérieur de l'amulette du seigneur Valthalak"] = {
27739,
},
["Jambières titanesques"] = {
27829,
},
["Eloquente"] = {
27830,
},
["Lame feuille-de-saule"] = {
27832,
},
["Rune ténébreuse"] = {
27869,
},
["Masse musculaire"] = {
27899,
},
["Esquive supérieure"] = {
27906,
47051,
47766,
},
["Bâtonnet disciplinaire"] = {
27907,
},
["Soins excellents"] = {
27911,
},
["Polyvalence première"] = {
27913,
33991,
},
["Robustesse"] = {
27914,
27950,
67699,
67753,
},
["[PH] Get Token"] = {
27922,
},
["Dextérité"] = {
27951,
},
["Points de vie exceptionnels"] = {
27957,
},
["Points de mana exceptionnels"] = {
27958,
},
["Carac. exceptionnelles"] = {
27960,
},
["Armure majeure"] = {
27961,
28502,
33992,
},
["Frappe majeure"] = {
27967,
},
["Toute-puissance"] = {
27972,
268523,
},
["Puissance des sorts majeure"] = {
27975,
33997,
},
["Agilité majeure"] = {
27977,
44529,
54494,
60663,
74213,
},
["Feu solaire"] = {
27981,
},
["Âme de givre"] = {
27982,
},
["Mangouste"] = {
27984,
},
["Éruption de sort"] = {
28003,
},
["Maître de guerre"] = {
28004,
},
["Huile de mana excellente"] = {
28013,
28016,
},
["Huile de sorcier excellente"] = {
28017,
28019,
},
["Poussière arcanique"] = {
28021,
},
["Grand éclat prismatique"] = {
28022,
},
["Vitesse de l'éclair"] = {
60346,
},
["Créer de l'air primordial"] = {
28100,
},
["Créer de la terre primordiale"] = {
28101,
},
["Créer du feu primordial"] = {
28102,
},
["Créer de l'eau primordiale"] = {
28103,
},
["Créer de l'ombre primordiale"] = {
28104,
},
["Créer du mana primordial"] = {
28105,
},
["Créer de la vie primordiale"] = {
28106,
},
["Flash"] = {
333976,
},
["Vague de puissance"] = {
29271,
29308,
},
["Pouvoir du Gardien"] = {
28142,
28143,
28144,
28145,
},
["Portail : Karazhan"] = {
28148,
},
["Garde sauvage"] = {
28161,
},
["Garde-glace"] = {
28163,
},
["Ombregarde"] = {
28165,
},
["Ascendance"] = {
28200,
},
["Gants glaciaires"] = {
28205,
},
["Gilet glaciaire"] = {
28207,
},
["Cape glaciaire"] = {
28208,
},
["Poignets glaciaires"] = {
28209,
},
["Étreinte de Gaïa"] = {
28210,
},
["Tunique polaire"] = {
28219,
},
["Gants polaires"] = {
28220,
},
["Brassards polaires"] = {
28221,
},
["Cuirasse glacécaille"] = {
28222,
},
["Gantelets glacécaille"] = {
28223,
},
["Brassards glacécaille"] = {
28224,
},
["Invocation d'Aquantion"] = {
28226,
},
["Cuirasse plaie-de-glace"] = {
28242,
},
["Gantelets plaie-de-glace"] = {
28243,
},
["Brassards plaie-de-glace"] = {
28244,
},
["Placer le cristal infusé"] = {
28247,
},
["Surprise d'araignée croustillante"] = {
28267,
},
["Chardon sanglant"] = {
28273,
},
["Porte-Cendres"] = {
28282,
265170,
},
["Création de la Hampe d'Atiesh"] = {
28324,
},
["Commande de chariotte à vapeur"] = {
28327,
45440,
},
["Siphon dimensionnel"] = {
28347,
},
["Exorcisme d'Atiesh"] = {
28354,
},
["Brûler les restes de Trolls momifiés"] = {
28451,
},
["Trait noir"] = {
215444,
},
["Cuirasse de vignefer"] = {
28461,
},
["Gants de vignefer"] = {
28462,
},
["Ceinture de vignefer"] = {
28463,
},
["Casque de la ronceraie"] = {
28472,
},
["Bottes de la ronceraie"] = {
28473,
},
["Ceinture de la ronceraie"] = {
28474,
},
["Gilet sylvestre"] = {
28480,
},
["Couronne sylvestre"] = {
28481,
},
["Epaulières sylvestres"] = {
28482,
},
["Breuvage de plaie-du-Fléau"] = {
28486,
},
["Terkie"] = {
28487,
},
["Infusion de plaie-du-Fléau"] = {
28488,
},
["Dissimulation"] = {
28489,
},
["Force majeure"] = {
28490,
33995,
96261,
},
["Furtive"] = {
28492,
},
["Puissance du Givre majeure"] = {
28493,
},
["Potion de Force démente"] = {
28494,
28550,
},
["Détection du camouflage supérieure"] = {
28496,
},
["Agilité puissante"] = {
28497,
95471,
},
["Maîtrise du Feu majeure"] = {
28501,
},
["Puissance de l'Ombre majeure"] = {
28503,
},
["Sommeil sans rêve majeur"] = {
28504,
},
["Polet"] = {
28505,
},
["Potion des héros"] = {
28506,
},
["Destruction"] = {
28508,
347129,
},
["Renforcement"] = {
134870,
278427,
},
["Bouclier de fer"] = {
28515,
},
["Torrent du puits de soleil"] = {
28516,
},
["Flacon de fortifiant"] = {
28518,
},
["Flacon de polyvalence renforcée"] = {
28519,
},
["Flacon d’attaque implacable"] = {
28520,
},
["Flacon de lumière aveuglante"] = {
28521,
},
["Gangrelys"] = {
28527,
},
["Augmentation de dégâts de Flèches multiples"] = {
28539,
},
["Flacon de pure mort"] = {
28540,
},
["Élixir de dissimulation"] = {
28543,
},
["Potion furtive"] = {
28546,
},
["Voilage"] = {
28548,
},
["Élixir de puissance du Givre majeure"] = {
28549,
},
["Élixir de l'œil inquisiteur"] = {
28552,
},
["Élixir d'agilité majeure"] = {
28553,
},
["Potion de voilage"] = {
28554,
},
["Potion de super-mana"] = {
28555,
},
["Élixir de maîtrise du Feu majeure"] = {
28556,
},
["Élixir de défense majeure"] = {
28557,
},
["Élixir de puissance de l'Ombre majeure"] = {
28558,
},
["Potion de sommeil sans rêve majeure"] = {
28562,
},
["Potion héroïque"] = {
28563,
},
["Potion de hâte"] = {
28564,
},
["Potion de destruction"] = {
28565,
},
["Transmutation primordiale : Air en Feu"] = {
28566,
},
["Transmutation primordiale : Terre en Eau"] = {
28567,
},
["Transmutation primordiale : Feu en Terre"] = {
28568,
},
["Transmutation primordiale : Eau en Air"] = {
28569,
},
["Élixir magesang majeur"] = {
28570,
},
["Potion de protection contre le Feu majeure"] = {
28571,
},
["Potion de protection contre le Givre majeure"] = {
28572,
},
["Potion de protection contre la Nature majeure"] = {
28573,
},
["Potion de protection contre les Arcanes majeure"] = {
28575,
},
["Potion de protection contre l'Ombre majeure"] = {
28576,
},
["Potion de protection contre le Sacré majeure"] = {
28577,
},
["Élixir de renforcement"] = {
28578,
},
["Potion de bouclier de fer"] = {
28579,
},
["Guérison du survivant draeneï"] = {
28624,
},
["Répandre l'Agent neutralisant"] = {
28700,
},
["Chapeflamme"] = {
28714,
},
["Graine de cauchemardelle"] = {
28726,
},
["Bip-Bip"] = {
28738,
},
["M. Trémousse"] = {
28739,
},
["Moustaches le rat"] = {
28740,
},
["Quest - Prepare Field Duty Papers"] = {
28745,
},
["Infusion de mana"] = {
28760,
},
["Blason de tueur"] = {
28777,
},
["Reflet d'Horreb"] = {
28778,
},
["Essence de Saphiron"] = {
28779,
},
["L'Œil du mort"] = {
28780,
},
["Mot de dégel"] = {
28800,
},
["Alimenter le feu de joie"] = {
28806,
},
["Chances de coup critique augmentées"] = {
180962,
},
["L'Œil de diminution"] = {
28862,
},
["Consomption"] = {
214837,
},
["Tueur de morts-vivants 60"] = {
28870,
},
["Esprit de l'été"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Arme consacrée"] = {
28891,
37360,
},
["Huile de sorcier bénie"] = {
28898,
},
["Grenat sanguin brillant"] = {
28903,
},
["Grenat sanguin soutenu"] = {
28905,
},
["Spessarite de flamme intaillée"] = {
28910,
},
["Spessarite de flamme téméraire"] = {
28912,
},
["Draénite ombreuse luisante"] = {
28914,
},
["Spessarite de flamme toute-puissante"] = {
28915,
},
["Olivine radieuse"] = {
28916,
},
["Olivine dentelée"] = {
28917,
},
["Olivine régalienne"] = {
28918,
},
["Draénite ombreuse intemporelle"] = {
28925,
},
["Draénite ombreuse purifiée"] = {
28927,
},
["Draénite ombreuse changeante"] = {
28933,
},
["Draénite ombreuse souveraine"] = {
28936,
},
["Draénite dorée lisse"] = {
28944,
},
["Draénite dorée subtile"] = {
28947,
},
["Pierre de lune azur rigide"] = {
28948,
},
["Pierre de lune azur solide"] = {
28950,
},
["Pierre de lune azur étincelante"] = {
28953,
},
["Pierre de lune azur orageuse"] = {
28955,
},
["Transformation en danseur"] = {
29004,
},
["Rafraîchissement pétillant"] = {
29006,
},
["Boisson gazeuse énergétique"] = {
29029,
},
["Délicieux bonbon d'été"] = {
29041,
},
["Désactiver le cristal de lune des Elfes de la nuit"] = {
29049,
},
["Pomme rouge rafraîchissante"] = {
29055,
},
["Destrier de la mort de Naxxramas"] = {
29059,
},
["Bâtonnet souverain"] = {
29070,
},
["Champion de l'Aube"] = {
29112,
29113,
},
["Griller des S'morcs"] = {
29116,
},
["Pétoire pandan'leil"] = {
30740,
},
["Décharge électrique"] = {
29150,
},
["Étreinte stygienne"] = {
29162,
},
["Purification de la viande de sanglier infernal"] = {
29200,
},
["Bière de fête flamboyante"] = {
47175,
},
["Bière scintillante"] = {
29236,
},
["Racine flagellante enrichie"] = {
29251,
},
["Résidu de mana cristallisé"] = {
29276,
},
["Objet - Placer la Gemme de signal DND"] = {
29279,
},
["Fiole de purification"] = {
29297,
},
["Invocation d'un élémentaire de braise"] = {
29305,
},
["Jambières de la Furie du Néant"] = {
32502,
},
["Poudre de mana condensé"] = {
29312,
},
["Quest - Healing Salve"] = {
29314,
},
["Test Charge de sapeur"] = {
29324,
},
["Petit pain grillé"] = {
29332,
},
["Saucisse du solstice d'été"] = {
29333,
},
["S'morc grillé"] = {
29334,
},
["Tarte au sureau"] = {
29335,
},
["Renvoyer le cristal sanctifié"] = {
29343,
},
["Cuvée spéciale de Brume-d'or"] = {
29348,
},
["Enfermer un marcheur du Vide"] = {
29364,
},
["Allumer balise"] = {
29384,
},
["Capturer une jeune femelle Kaliri"] = {
29435,
},
["Invitation à la fête du Havre de Saltheril"] = {
29451,
},
["Pointe de bouclier en gangracier"] = {
29454,
29657,
},
["Puissance du Fléau"] = {
29467,
},
["Résilience du Fléau"] = {
29475,
},
["Robustesse du Fléau"] = {
29480,
},
["Pouvoir du Fléau"] = {
29483,
},
["Flèche de givre"] = {
29501,
},
["La Carapace du fouisseur"] = {
29506,
},
["Gardien de sauvegarde inférieur"] = {
29507,
29728,
},
["Poison d'apothicaire"] = {
29517,
},
["Inoculation d'un chouettide Nidebois"] = {
29528,
},
["Remplir la flasque azur"] = {
29542,
},
["Maillet en adamantite"] = {
29566,
},
["Fendoir en adamantite"] = {
29568,
},
["Dague en adamantite"] = {
29569,
},
["Rapière en adamantite"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Brassards en plaques d'adamantite"] = {
29603,
},
["Gants en plaques d'adamantite"] = {
29605,
},
["Cuirasse en adamantite"] = {
29606,
},
["Ceinture enchantée en adamantite"] = {
29608,
},
["Cuirasse enchantée en adamantite"] = {
29610,
},
["Bottes enchantées en adamantite"] = {
29611,
},
["Jambières enchantées en adamantite"] = {
29613,
},
["Brassards plaie-des-flammes"] = {
29614,
},
["Casque plaie-des-flammes"] = {
29615,
},
["Gants plaie-des-flammes"] = {
29616,
},
["Cuirasse plaie-des-flammes"] = {
29617,
},
["Gants en gangracier"] = {
29619,
},
["Jambières en gangracier"] = {
29620,
},
["Casque en gangracier"] = {
29621,
},
["Gantelets de la tour de fer"] = {
29622,
},
["Boulet de canon enflammé"] = {
29625,
},
["Ceinture en khorium"] = {
29628,
},
["Pantalon en khorium"] = {
29629,
},
["Bottes en khorium"] = {
29630,
},
["Tir d'épines"] = {
29634,
},
["Obus incendiaire"] = {
29635,
},
["Piqûre du gardien"] = {
29637,
},
["Gants rage-acier"] = {
29642,
},
["Casque rage-acier"] = {
29643,
},
["Cuirasse rage-acier"] = {
29645,
},
["Gants en vif-acier"] = {
29648,
},
["Cuirasse Paix-de-la-terre"] = {
29649,
},
["Pierre à aiguiser gangrenée"] = {
194484,
},
["Pierre à aiguiser adamantine"] = {
29656,
},
["Gantelets gangrefurie"] = {
29658,
},
["Gantelets poigne-d'acier"] = {
29662,
},
["Casque tempête"] = {
29663,
},
["Heaume du fidèle défenseur"] = {
29664,
},
["Casque de la parole donnée"] = {
29668,
},
["Brassards noirs en gangracier"] = {
29669,
},
["Brassards de la forteresse verte"] = {
29671,
},
["Brassards bénis"] = {
29672,
},
["Transmutation primordiale : Pouvoir"] = {
29688,
},
["Lame longue en gangracier"] = {
29692,
},
["Champion en khorium"] = {
29693,
},
["Hache de bataille à tranchant gangrené"] = {
29694,
},
["Faucheuse en gangracier"] = {
29695,
},
["Marteau runique"] = {
29696,
},
["Maillet corrompu durci"] = {
29697,
},
["Lame runique en éternium"] = {
29698,
},
["Complainte"] = {
29699,
},
["Main de l'éternité"] = {
29700,
},
["Gardien de sauvegarde supérieur"] = {
29720,
29729,
},
["Appel de l'esprit ancestral du loup"] = {
29731,
},
["Orbe d'Avruu"] = {
29764,
},
["Planter la bouture d'arbre"] = {
29773,
},
["Utiliser le Chapeau à boire de Mirren"] = {
29830,
},
["Présence immatérielle"] = {
230080,
},
["Mortelle floraison"] = {
275974,
},
["Lancer le filet de pêche"] = {
29866,
393734,
},
["Menottes elfiques"] = {
29909,
},
["Nourrir l'animal capturé"] = {
29917,
},
["Gueule béante"] = {
275968,
},
["Couronne de flammes"] = {
230257,
},
["Métamorphose de masse"] = {
361095,
},
["Souffle du dragon"] = {
371846,
397233,
397234,
397235,
},
["Invocation d'un robot"] = {
30009,
},
["Invocation de Naïas"] = {
30015,
},
["Vindicte de Carinda"] = {
30077,
},
["Marque de l'Aube inférieure"] = {
30088,
},
["Marque de l'Aube"] = {
30089,
},
["Marque de l'Aube supérieure"] = {
30090,
},
["Profanation du tombeau d'Uther"] = {
30098,
},
["Apprivoiser un faucon-dragon affolé"] = {
30099,
},
["Apprivoiser un ancien preste-patte"] = {
30102,
},
["Apprivoiser une brumoptère"] = {
30105,
},
["Ash’ana"] = {
30152,
},
["Jeune hippogriffe"] = {
30156,
},
["Feu d'artifice violet"] = {
30161,
},
["Costume d'ogre rouge"] = {
30167,
},
["Tortue de monte"] = {
30174,
},
["Brûler l'effigie de l'homme d'osier"] = {
30212,
},
["Bombe en gangrefer"] = {
30216,
},
["Grenade en adamantite"] = {
30217,
},
["Échantillon d’eau pure"] = {
30226,
},
["Récupérer une gangrebraise"] = {
30230,
},
["Hyper-vision"] = {
30249,
},
["Lunette en adamantite"] = {
30250,
30329,
},
["Lunette en khorium"] = {
30252,
30332,
},
["Lunette en éternium stabilisé"] = {
30260,
30334,
},
["Invocation d'un robot de combat"] = {
30261,
},
["Fumigène blanc"] = {
30262,
30341,
},
["Fumigène rouge"] = {
30263,
30342,
},
["Fumigène vert"] = {
30264,
30344,
},
["Fumigène bleu"] = {
30265,
30343,
},
["Sens amplifiés"] = {
30297,
221748,
},
["Déguisement d'arbre"] = {
30298,
},
["Carabine en adamantite"] = {
30313,
},
["Espingole en gangracier"] = {
30314,
},
["Carabine ornée en khorium"] = {
30315,
},
["Lunettes de Tournepignon"] = {
30316,
},
["Lunettes d'amplification de puissance"] = {
30317,
},
["Lunettes de détection ultra-spectroscopique"] = {
30318,
},
["Lunettes d'hyper-vision"] = {
30325,
},
["Robot Cogn’Baff"] = {
30337,
},
["Boîte à outils en gangrefer"] = {
30348,
},
["Boîte à outils en titane"] = {
30349,
},
["Ouverture de la cage Bras-hirsute"] = {
30406,
},
["Verser l'Eau la plus pure"] = {
30408,
},
["Manuel de lecture de langue furbolg"] = {
30419,
},
["Extraction de gaz"] = {
30427,
48929,
},
["Charge d'hydroglycérine élémentaire"] = {
30434,
30547,
},
["Agrandir une bestiole"] = {
30435,
},
["Bottes-fusées activées"] = {
51582,
},
["Quasi-invulnérabilité"] = {
30458,
},
["L'Encore-Plus-Mastoc"] = {
30461,
},
["Super-charge de sapeur"] = {
30486,
},
["Vision du prophète"] = {
30489,
},
["Pouletisateur"] = {
30507,
},
["Casque de contremaître renforcé"] = {
30519,
},
["Tourelle incendiaire"] = {
30526,
},
["Extracteur de granules Zappeur-Gazier"] = {
30548,
},
["La Rédemption des déchus"] = {
30550,
228859,
},
["Injecteur de potion de soins"] = {
30551,
67486,
},
["Injecteur de potion de mana"] = {
30552,
67487,
},
["La Fureur des titans"] = {
30557,
},
["Bottes-fusées extrêmes"] = {
30556,
},
["L'Héritage du roi de la montagne"] = {
30562,
228807,
},
["Les Tourments des Worgens"] = {
30567,
228849,
},
["Création de la Reproduction du monument"] = {
30602,
},
["Extraire un échantillon de cristal"] = {
30611,
30612,
30617,
},
["Placer la nourriture"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Pistage du nuage de gaz"] = {
30645,
},
["Apprivoise un clampant barbelé"] = {
30646,
},
["Apprivoiser un trotteur des bois supérieur"] = {
30653,
},
["Apprivoiser un traquenuit"] = {
30654,
},
["Infusion gangrenée"] = {
40396,
244176,
},
["Morsure enragée"] = {
328273,
},
["Ouverture de la cage"] = {
30767,
},
["Summon Kessel's Elekk Trigger"] = {
30840,
},
["Vitalité du pisteur"] = {
30845,
},
["Clairvoyance du pisteur"] = {
30847,
},
["Férocité du pisteur"] = {
30848,
},
["Marquer un Murloc"] = {
30877,
},
["Dévotion"] = {
1223952,
},
["Invocation de l'Aspect de Keanna"] = {
30978,
},
["Placer la bannière draeneï"] = {
30988,
},
["Absorption du Givre"] = {
30994,
232499,
},
["Absorption du Feu"] = {
30997,
},
["Absorption de Nature"] = {
30999,
},
["Absorption de l'Ombre"] = {
31000,
},
["Absorption des Arcanes"] = {
31002,
232500,
},
["Ouverture de la cage de la princesse Calmepin"] = {
31003,
},
["Collier épais en gangracier"] = {
31023,
31067,
},
["Pendentif de rubis vivant"] = {
31024,
31068,
},
["Chaîne en éternium tressé"] = {
31025,
31070,
},
["Étreinte de l'aube"] = {
31026,
31072,
},
["Œil de la nuit"] = {
31033,
31071,
},
["Chaîne de la chouette crépusculaire"] = {
31035,
31076,
},
["Flamme verdoyante"] = {
32981,
},
["Sanglier en gangracier"] = {
31038,
},
["Crabe de pierre d'aube"] = {
31039,
},
["Serpent de rubis vivant"] = {
31040,
},
["Chouette de talasite"] = {
31045,
},
["Panthère d'œil de nuit"] = {
31047,
},
["Bague des ombres en khorium"] = {
31053,
},
["Bague de givre en khorium"] = {
31054,
},
["Bague d'Inferno en khorium"] = {
31055,
},
["Bague des feuilles en khorium"] = {
31056,
},
["Bague arcanique en khorium"] = {
31057,
},
["Anneau épais en gangracier"] = {
31058,
},
["Anneau délicat en éternium"] = {
31060,
},
["Bague flamboyante en éternium"] = {
31061,
},
["Pendentif de la flamme gelée"] = {
31062,
},
["Pendentif du dégel"] = {
31063,
},
["Pendentif de flétrissure"] = {
31064,
},
["Pendentif de la fin des ombres"] = {
31065,
},
["Pendentif de la rune abolie"] = {
31066,
},
["Cerclet de la flamme verdoyante"] = {
31077,
},
["Diadème de puissance arcanique"] = {
31078,
},
["Figurine de sanglier en gangracier"] = {
31079,
},
["Figurine de crabe de pierre d'aube"] = {
31080,
},
["Figurine de serpent de rubis vivant"] = {
31081,
},
["Figurine de chouette de talasite"] = {
31082,
},
["Figurine de panthère d'œil de nuit"] = {
31083,
},
["Rubis vivant soutenu"] = {
31084,
},
["Rubis vivant délicat"] = {
31085,
},
["Rouille"] = {
408106,
},
["Rubis vivant brillant"] = {
31088,
},
["Pierre d'aube subtile"] = {
31090,
},
["Rubis vivant miroitant"] = {
31091,
},
["Etoile d'Elune solide"] = {
31092,
},
["Etoile d'Elune orageuse"] = {
31095,
},
["Pierre d'aube lisse"] = {
31097,
},
["Etoile d'Elune rigide"] = {
31098,
},
["Pierre d'aube mystique"] = {
31101,
},
["Œil de nuit souverain"] = {
31102,
},
["Œil de nuit changeant"] = {
31103,
},
["Œil de nuit intemporel"] = {
31104,
},
["Topaze noble intaillée"] = {
31106,
},
["Topaze noble toute-puissante"] = {
31107,
},
["Topaze noble téméraire"] = {
31108,
},
["Œil de nuit luisant"] = {
31109,
},
["Talasite radieuse"] = {
31111,
},
["Œil de nuit purifié"] = {
31112,
},
["Talasite dentelée"] = {
31113,
},
["Journal de Medivh"] = {
31114,
},
["Tracé de l'écliptique"] = {
31118,
},
["Représentation des constellations"] = {
31120,
},
["Détermination des orbites"] = {
31121,
},
["Etoile d'Elune étincelante"] = {
31149,
},
["Recueillir l'énergie de la Lumière"] = {
45351,
},
["Calice chatoyant"] = {
31225,
},
["Incinération des os de dragons"] = {
31268,
},
["Fusée de signalisation"] = {
31333,
77488,
163878,
},
["Filet en tisse-néant"] = {
31367,
},
["Filet épais en tisse-néant"] = {
31368,
31461,
},
["Fil ensorcelé argenté"] = {
31369,
31431,
},
["Fil ensorcelé doré"] = {
31370,
31433,
},
["Fil ensorcelé mystique"] = {
31371,
31430,
},
["Fil ensorcelé runique"] = {
31372,
31432,
},
["Étoffe ensorcelée"] = {
31373,
},
["Brassards inflexibles"] = {
31434,
},
["Brassards de Sans-quartier"] = {
31435,
},
["Brassards de noire frappe"] = {
31437,
},
["Cape du vide noir"] = {
31438,
},
["Cape d'éternité"] = {
31440,
},
["Cape du remède blanc"] = {
31441,
},
["Ceinturon inflexible"] = {
31442,
},
["Ceinturon de saccage"] = {
31443,
},
["Ceinture noire de connaissance"] = {
31444,
},
["Cape résolue"] = {
31448,
},
["Houppelande vengeresse"] = {
31449,
},
["Cape en tisse-mana"] = {
31450,
},
["Pantalon de la blanche guérison"] = {
31451,
},
["Pantalon frappe-sort"] = {
31452,
},
["Pantalon d'escarmouche"] = {
31453,
},
["Chaperon de la blanche guérison"] = {
31454,
},
["Chaperon frappe-sort"] = {
31455,
},
["Chaperon d'escarmouche"] = {
31456,
},
["Sac de joyaux"] = {
31459,
},
["Invocation d'un auxiliaire dragon du Noir Marécage"] = {
31479,
},
["Réparation"] = {
239187,
239189,
250209,
316364,
316372,
316373,
316374,
316375,
333306,
333725,
363809,
404322,
},
["Échantillon d’eau de Brume-Sang"] = {
31549,
},
["Amulette du corbeau des tempêtes"] = {
31606,
},
["Retour auprès de Hargne"] = {
31613,
},
["Désactivation de la source d'énergie"] = {
31614,
},
["Force de la Terre"] = {
273461,
},
["Carapace anti-magie"] = {
371909,
397272,
397273,
397274,
},
["Sensation étrange"] = {
31694,
193841,
},
["Décret du caveau des Ombres"] = {
31696,
},
["Charge statique"] = {
136082,
443663,
443670,
},
["Graines de vignefer"] = {
31736,
},
["Jet de lance"] = {
156304,
231976,
},
["Éclair sacré"] = {
230015,
},
["Carapace de dissuasion"] = {
31771,
},
["Esprit focalisé"] = {
31794,
},
["Visuel d'Atiesh"] = {
31796,
},
["Cerise de Nagrand"] = {
31920,
},
["Feu vivant"] = {
31927,
},
["Invocation de cage à Murloc"] = {
31949,
},
["Fire Bomb Trigger"] = {
31958,
},
["Bombe incendiaire"] = {
314806,
},
["Lancer de rocher de Gordawg"] = {
32001,
},
["Perforation"] = {
277673,
},
["Abattage"] = {
258657,
289597,
},
["Fusée de l'Expédition"] = {
32027,
},
["Étreinte d'Elune"] = {
32028,
},
["Invocation de Gurok"] = {
32036,
},
["Placer le totem Tourbe-farouche"] = {
32037,
},
["Illusion d'esprit oiseau"] = {
32038,
},
["Cristal de divination pourpre"] = {
32042,
},
["Faveur du bastion de l'Honneur"] = {
32098,
},
["Faveur de Thrallmar"] = {
32096,
},
["Mousse médicinale des marais"] = {
32125,
},
["Talisman de la Horde"] = {
32140,
},
["Feu liquide"] = {
32146,
},
["Placer l'étendard de bataille de Mag'har"] = {
32205,
},
["Griffon doré"] = {
32235,
},
["Griffon d’ébène"] = {
32239,
},
["Griffon neigeux"] = {
32240,
},
["Griffon bleu rapide"] = {
32242,
},
["Coursier du vent fauve"] = {
32243,
},
["Coursier du vent bleu"] = {
32244,
},
["Coursier du vent vert"] = {
32245,
},
["Coursier du vent rouge rapide"] = {
32246,
},
["Ouverture de la prison de Corki"] = {
32249,
32255,
32384,
},
["Statue en pierre brute"] = {
32254,
},
["Rune de garde inférieure"] = {
32274,
},
["Rune de garde supérieure"] = {
32282,
32285,
},
["Griffon rouge rapide"] = {
32289,
},
["Griffon vert rapide"] = {
32290,
},
["Griffon violet rapide"] = {
32292,
},
["Coursier du vent vert rapide"] = {
32295,
},
["Coursier du vent jaune rapide"] = {
32296,
},
["Coursier du vent violet rapide"] = {
32297,
},
["Dragonnet du Néant"] = {
32298,
},
["Champignon Grand-pied"] = {
32304,
},
["Toxine d'amanite"] = {
32305,
},
["Planter la bannière des Ogres Cogneguerre"] = {
32307,
},
["Planter la bannière de Kil'sorrau"] = {
32314,
},
["Ouverture de la prison des Cogneguerre"] = {
32347,
},
["Puissance focalisée"] = {
32355,
},
["Haine ardente"] = {
32362,
},
["Puissance de la prière"] = {
32367,
},
["Renfort d'armure de redresseur de torts"] = {
32398,
32457,
},
["Renfort d'armure de magistère"] = {
32399,
32458,
},
["Faire des signaux de fumée"] = {
32408,
},
["Semelles confortables"] = {
32426,
32482,
},
["Neutraliser les défenses du Voile Shalas"] = {
32446,
},
["Cuir granuleux"] = {
163205,
},
["Cuir granuleux lourd"] = {
32455,
},
["Cravache d'équitation"] = {
32461,
47103,
},
["Chapeau violet stylé"] = {
32485,
},
["Chapeau d'aventurier stylé"] = {
32487,
},
["Chapeau cramoisi stylé"] = {
32488,
},
["Chapeau de jungle stylé"] = {
32489,
},
["Gants en gangrecuir"] = {
32490,
},
["Bottes en gangrecuir"] = {
32493,
},
["Jambières en gangrecuir"] = {
32494,
},
["Gilet lourd de sabot-fourchu"] = {
32495,
},
["Jambières lourdes de sabot-fourchu"] = {
32496,
},
["Bottes lourdes de sabot-fourchu"] = {
32497,
},
["Ceinture de traqueur gangrené"] = {
32498,
},
["Brassards de traqueur gangrené"] = {
32499,
},
["Cuirasse de traqueur gangrené"] = {
32500,
},
["Ceinture de la Furie du Néant"] = {
32501,
},
["Bottes de la Furie du Néant"] = {
32503,
},
["Schémas de la bombe des Arcanes - Page 1 (Alliance)"] = {
32574,
},
["Schémas de la bombe des Arcanes - Page 2 (Alliance)"] = {
32575,
},
["Schémas de la bombe des Arcanes - Page 3 (Alliance)"] = {
32576,
},
["Schémas de la bombe des Arcanes - Page 4 (Alliance)"] = {
32577,
},
["Pommade de Gor'drek"] = {
32578,
},
["Fétiche salement fortiche"] = {
32580,
},
["Evitement"] = {
32600,
146343,
},
["Purifier l'autel"] = {
32633,
},
["Renversement"] = {
1222739,
},
["Sort de divination"] = {
34717,
},
["Extrait de l'au-delà"] = {
32646,
},
["Communion avec les ancêtres"] = {
32649,
},
["Pose d'une bombe incendiaire"] = {
32744,
},
["Transmutation : diamant tonneterre"] = {
32765,
},
["Transmutation : diamant brûleciel"] = {
32766,
},
["Statue en pierre grossière"] = {
32802,
},
["Statue en pierre lourde"] = {
32803,
},
["Statue en pierre solide"] = {
32804,
},
["Statue en pierre dense"] = {
32805,
},
["Statue en pierre primordiale"] = {
32806,
32810,
},
["Fumigène violet"] = {
32812,
32814,
},
["Sauver les restes de draeneï"] = {
32834,
},
["Diamant tonneterre de puissance"] = {
32866,
},
["Diamant tonneterre tonifiant"] = {
32867,
},
["Diamant tonneterre de ténacité"] = {
32868,
},
["Diamant tonneterre de brutalité"] = {
32869,
},
["Diamant tonneterre de perspicacité"] = {
32870,
},
["Diamant brûleciel de destruction"] = {
32871,
},
["Diamant brûleciel de mysticisme"] = {
32872,
},
["Diamant brûleciel de rapidité"] = {
32873,
},
["Diamant brûleciel énigmatique"] = {
32874,
},
["Regard furieux"] = {
273231,
},
["Cris des morts"] = {
214798,
214817,
},
["Stoïcisme"] = {
32957,
},
["Bonus à la portée des horions (chaman)"] = {
32973,
},
["Essence planaire supérieure"] = {
32977,
},
["Essence planaire inférieure"] = {
32978,
},
["Enflammer un engin de siège de la Horde"] = {
32979,
},
["Consommer l'essence"] = {
33012,
},
["Consommer la vie"] = {
33014,
},
["Bonus au Bouclier de foudre (chaman)"] = {
33020,
},
["Écrevisse magique"] = {
33050,
},
["Faire un vœu"] = {
33060,
},
["Demonic Circle Cooldown Reduction"] = {
33063,
},
["Bonus à la portée de Trait de feu (mage)"] = {
33066,
},
["Enflammer un engin de siège de l'Alliance"] = {
33067,
},
["Vigilance du colosse"] = {
33089,
},
["Détermination"] = {
411126,
},
["Steak de lynx"] = {
33276,
},
["Filet de frôle-lune rôti"] = {
33277,
},
["Bouchées à la chauve-souris"] = {
33278,
},
["Bouchées de busard"] = {
33279,
},
["Croque-ravageur"] = {
33284,
},
["Basilic noirci"] = {
33286,
},
["Sabot-fourchu rôti"] = {
33287,
},
["Steak dimensionnel"] = {
33288,
},
["Steak de talbuk"] = {
33289,
},
["Truite noircie"] = {
33290,
},
["Délice de gangre-queue"] = {
33291,
},
["Poisson-spore noirci"] = {
33292,
},
["Eperlan grillé"] = {
33293,
},
["Tassergal poché"] = {
33294,
},
["Bâtonnets de poisson doré"] = {
33295,
},
["Écrevisse épicée"] = {
33296,
},
["Frénésie fongique"] = {
33297,
},
["Soins majeurs"] = {
33999,
34010,
},
["Maître cuisinier"] = {
33361,
},
["Guérison accélérée"] = {
33400,
},
["Coquille adamantine"] = {
33479,
},
["Mystique du cœur"] = {
33486,
},
["Vitesse aveuglante"] = {
33489,
},
["Restauration de la vie"] = {
33510,
},
["Restauration du mana 2"] = {
33522,
},
["Gangrecanon : Haine"] = {
33531,
},
["Gangrecanon : Peur"] = {
33532,
},
["Longe éclair"] = {
452883,
},
["Reflet de Tourment"] = {
33648,
101288,
127926,
194607,
},
["Rage du détrameur"] = {
60066,
},
["Largage du modulateur néantin"] = {
33655,
},
["Faucon-pérégrin rose rapide"] = {
33660,
},
["Énergie arcanique"] = {
33662,
144073,
144108,
},
["Férocité"] = {
33667,
144074,
},
["Ténacité"] = {
33668,
40538,
45049,
},
["Lancement d'explosifs"] = {
33670,
},
["Téléportation : Shattrath"] = {
46149,
},
["Clé de Nekrogg"] = {
33715,
},
["Élixir d'assaut"] = {
33720,
},
["Élixir de puissance des sorts"] = {
33721,
},
["Élixir de maîtrise"] = {
33726,
},
["Élixir d'adepte"] = {
54452,
},
["Champignon gorgé de puissance"] = {
33759,
},
["Largage de Gros Gnome et Petit Elfe"] = {
33744,
},
["Champignon gorgé d'essence"] = {
33746,
},
["Palmes de sporielles éternelles"] = {
33770,
},
["Cosse de sporielle"] = {
33772,
},
["Brûler"] = {
206680,
302242,
428661,
},
["Boulier des probabilités agressives"] = {
33807,
},
["Largage de l'exploseur de saccageur"] = {
33824,
},
["Talisman de l'Alliance"] = {
33828,
},
["Augmentation de la portée de Cyclone"] = {
33830,
},
["Largage d'une bombe lourde"] = {
33836,
},
["Utilisation de la commande de chariotte à vapeur"] = {
45257,
},
["Roussir"] = {
345705,
},
["Essence de vie"] = {
33953,
101290,
127914,
195008,
},
["Enterrer le pendentif"] = {
33980,
},
["Frappes précises"] = {
33994,
48847,
},
["Assaut"] = {
33996,
60606,
60616,
},
["La pierre de l'arcaniste"] = {
34000,
},
["Assaut inférieur"] = {
34002,
},
["Puissance (JcJ)"] = {
34003,
},
["Rapidité du félin"] = {
34007,
},
["Endurance majeure"] = {
34009,
62256,
},
["Miroir des âmes"] = {
34063,
95007,
},
["Courage inflexible"] = {
34106,
},
["Éclair de braise"] = {
343538,
},
["Placer le Tome de Belmara"] = {
34140,
},
["Placer la Lame de Dathric"] = {
34141,
},
["Placer le Mantelet de Luminrath"] = {
34142,
},
["Placer la Coiffe de Cohlien"] = {
34144,
},
["Protection lugubre"] = {
34199,
},
["Bénédictions infinies"] = {
34210,
},
["Toucher des Arcanes"] = {
308915,
},
["Rechargement des batteries"] = {
34219,
},
["Effondrement"] = {
234142,
},
["Appel du nexus"] = {
34320,
},
["Equilibrer l'arme"] = {
34340,
},
["Siphon de gemme de sang"] = {
34367,
},
["Parler à l'archimage Vargoth"] = {
34372,
},
["Détonation de pierres runiques"] = {
34387,
},
["Elekk brun"] = {
34406,
},
["Grand elekk d'élite"] = {
34407,
},
["Déplacement"] = {
38351,
225823,
},
["Maître tacticien"] = {
92188,
},
["Résistance à la Peur 5"] = {
34514,
},
["Résistance à la Peur 8"] = {
34515,
},
["Protection du Néant"] = {
34518,
},
["Faveur du temps"] = {
34519,
},
["Extracteur de puissance élémentaire"] = {
34520,
},
["Brûler de l'équipement elfe de sang"] = {
34526,
},
["Marteau poing-de-drake"] = {
265274,
},
["Gueule de dragon"] = {
265276,
},
["Tonnerre"] = {
445822,
},
["Tonnerre-profond"] = {
265278,
},
["Touché par l'amour"] = {
34584,
},
["Poison de Romulo"] = {
34586,
},
["Grenat sanguin délicat"] = {
34590,
},
["Karazhan Caster Robe"] = {
34598,
},
["Déguisement solfurie"] = {
34603,
},
["Pierre de lest d'adamantite"] = {
34608,
},
["Inflexibles souffler cor Flammes infernales"] = {
34622,
},
["Saccageur ferrailleur X6000"] = {
34630,
},
["Activation de la rune de Kirin'Var"] = {
34646,
},
["Administrer l'antidote"] = {
34665,
},
["Vue de l'ombre"] = {
170183,
},
["Puissance récurrente"] = {
34749,
},
["Ecusson du protecteur"] = {
34750,
},
["Bijou de mêlée de Magtheridon"] = {
34774,
},
["Talbuk de guerre sombre"] = {
34790,
},
["Faucon-pérégrin rouge"] = {
34795,
},
["Déluge des Arcanes"] = {
273265,
},
["Point de triangulation 1"] = {
34830,
},
["Point de triangulation 2"] = {
34857,
},
["Invocation d'une faille dimensionnelle"] = {
34888,
},
["Failles dimensionnelles - Récolter Néant dimensionnel"] = {
34893,
},
["Défier Veraku"] = {
34895,
},
["Talbuk de guerre cobalt"] = {
34896,
},
["Talbuk de guerre blanc"] = {
34897,
},
["Talbuk de guerre argenté"] = {
34898,
},
["Talbuk de guerre brun"] = {
34899,
},
["Création du Blason d'inquisiteur"] = {
34990,
},
["Invocation d'Ekkorash"] = {
34992,
},
["Faucon-pérégrin violet"] = {
35018,
1250370,
},
["Faucon-pérégrin bleu"] = {
35020,
},
["Faucon-pérégrin noir"] = {
35022,
},
["Faucon-pérégrin vert rapide"] = {
35025,
},
["Faucon-pérégrin violet rapide"] = {
35027,
},
["Faucon de guerre rapide"] = {
35028,
},
["Invocation d'une faille dimensionnelle sur la crête du Vide"] = {
35036,
},
["Bague du défenseur éternel"] = {
35077,
},
["Bague du champion éternel"] = {
35080,
},
["Bague du sage éternel"] = {
35083,
},
["Bague du guérisseur éternel"] = {
35086,
},
["Mesure dimensionnelle"] = {
35113,
},
["Résistance au silence 20%"] = {
35126,
},
["Foudroyante-des-brutes de la Masse-Sanglante brune"] = {
35129,
},
["Boum"] = {
400190,
},
["Lancer une bourreau-de-Boum"] = {
35139,
},
["Wyrmelin de mana"] = {
35156,
},
["Bénédiction du Croissant d'argent"] = {
35163,
194645,
},
["Essence du martyr"] = {
35165,
194637,
},
["Soif de bataille"] = {
35166,
194632,
194638,
},
["Bandage"] = {
72925,
372009,
},
["Vague de chaleur"] = {
1315083,
},
["Lapin marron"] = {
35239,
},
["Placer Repère de géomètre"] = {
35246,
},
["Zappeur gangrené"] = {
35282,
},
["Blessure hémorragique"] = {
58279,
318272,
1227291,
},
["Ouverture des prisons de l'Ethereum"] = {
35349,
},
["Faille temporelle"] = {
35353,
},
["Calligraphie de sauvegarde"] = {
35355,
},
["Boute-feu du Protectorat"] = {
35372,
},
["Calligraphie supérieure de sauvegarde"] = {
35402,
},
["Calligraphie de foi"] = {
35403,
},
["Calligraphie supérieure de foi"] = {
35404,
},
["Calligraphie de discipline"] = {
35405,
},
["Calligraphie supérieure de discipline"] = {
35406,
},
["Calligraphie de vengeance"] = {
35407,
},
["Graine de revitalisation"] = {
35413,
},
["Calligraphie supérieure de vengeance"] = {
35417,
},
["Calligraphie du chevalier"] = {
35432,
},
["Calligraphie supérieure du chevalier"] = {
35433,
},
["Calligraphie de l'oracle"] = {
35434,
},
["Calligraphie supérieure de l'oracle"] = {
35435,
},
["Calligraphie de l'orbe"] = {
35436,
},
["Calligraphie supérieure de l'orbe"] = {
35437,
},
["Calligraphie de la lame"] = {
35438,
},
["Calligraphie supérieure de la lame"] = {
35439,
},
["Calligraphie d'endurance"] = {
35441,
},
["Fureur des anciens crapuches"] = {
35460,
},
["Tambours de panique"] = {
35474,
35538,
},
["Tambours de guerre"] = {
35475,
310463,
},
["Tambours de bataille"] = {
35476,
35543,
},
["Tambours de vitesse"] = {
35477,
35544,
},
["Tambours de restauration"] = {
35478,
35539,
},
["Armure de jambe en peau de cobra"] = {
35488,
35549,
},
["Armure de jambe en cuir-fourchu"] = {
35489,
35555,
},
["Armure de jambe de cobra du Néant"] = {
35490,
35554,
},
["Armure de jambe de faille du Néant"] = {
35495,
35557,
},
["Détruire"] = {
1270421,
1289909,
},
["Jambières enchantées en gangrécailles"] = {
35525,
},
["Gants enchantés en gangrécailles"] = {
35526,
},
["Bottes enchantées en gangrécailles"] = {
35527,
},
["Bottes en flamécaille"] = {
35528,
},
["Jambières en flamécaille"] = {
35529,
},
["Sac de mineur renforcé"] = {
35530,
},
["Ceinture en flamécaille"] = {
35531,
},
["Jambières enchantées en sabot-fourchu"] = {
35532,
},
["Gants enchantés en sabot-fourchu"] = {
35533,
},
["Bottes enchantées en sabot-fourchu"] = {
35534,
},
["Pantalon de déminage"] = {
35535,
},
["Bottes de déminage"] = {
35536,
},
["Ceinture de déminage"] = {
35537,
},
["Capuche en écailles de cobra"] = {
35558,
},
["Gants en écailles de cobra"] = {
35559,
},
["Capuche en écailles du vent"] = {
35560,
},
["Chaperon de vie primordiale"] = {
35561,
},
["Gants du toucher de vie"] = {
35562,
},
["Protège-mains de tueur du vent"] = {
35563,
},
["Casque vivant en écailles de dragon"] = {
35564,
},
["Bottes terrestres en écailles du Néant"] = {
35567,
},
["Gants du Frappevent"] = {
35568,
},
["Casque de drake du Néant"] = {
35572,
},
["Gants de drake du Néant"] = {
35573,
},
["Cuirasse épaisse en écailles du Néant"] = {
35574,
},
["Fouetter un fiel de la terreur"] = {
35673,
},
["Placer un disrupteur du Protectorat"] = {
35683,
},
["Thérapie aux électrochocs"] = {
35685,
},
["Ouverture de la prison de Tyralius"] = {
35707,
},
["Elekk gris"] = {
35710,
},
["Elekk violet"] = {
35711,
},
["Grand elekk vert"] = {
35712,
},
["Grand elekk bleu"] = {
35713,
},
["Grand elekk violet"] = {
35714,
},
["Lancer une torche"] = {
35724,
45819,
69228,
72940,
214114,
254058,
265957,
268665,
273646,
273860,
},
["Ouverture de la chambre de stase de l'Ethereum"] = {
35725,
41267,
},
["Largage d'un disrupteur de phase"] = {
35734,
},
["Détonation du gangrecanon"] = {
35738,
},
["Fermer la porte de la Légion ardente"] = {
35739,
},
["Pierre de Socrethar"] = {
35745,
},
["Prise de relevés du générateur de dôme"] = {
35755,
},
["Marquer un talbuk soumis"] = {
35771,
},
["Modulateur de champ d'énergie"] = {
35772,
},
["Tempête arcanique"] = {
304471,
387111,
397654,
397656,
397658,
},
["Phalène bleu"] = {
35907,
},
["Phalène rouge"] = {
35909,
},
["Phalène jaune"] = {
35910,
},
["Phalène blanc"] = {
35911,
},
["Entrer le code final"] = {
35936,
},
["Jeune faucon-dragon doré"] = {
36027,
},
["Jeune faucon-dragon rouge"] = {
36028,
},
["Jeune faucon-dragon argenté"] = {
36029,
},
["Le rameau de Rina"] = {
36030,
},
["Jeune faucon-dragon bleu"] = {
36031,
},
["Luciole"] = {
36034,
},
["Tranchecœur"] = {
36041,
},
["Puissance du roi-soleil"] = {
36070,
},
["Appel du totem des esprits"] = {
36107,
},
["Briseur de monde"] = {
36111,
},
["Lame légère de forge-terre"] = {
36125,
},
["Rapière de forge-vent"] = {
36131,
},
["Claymore de forge-pierre"] = {
36133,
},
["Hache de Forge-foudre"] = {
36134,
},
["Bardiche forge-ciel"] = {
36135,
},
["Marteau de guerre de forge-lave"] = {
36136,
},
["Grand marteau de forge-terre"] = {
36137,
},
["Bâtonnet de palourdes"] = {
36210,
},
["Frappe aérienne"] = {
244161,
},
["Héraut de la tempête"] = {
265282,
},
["Poudre diminutive de Rina"] = {
36310,
},
["La présence du voyant"] = {
36314,
},
["Ceinture d'explosion"] = {
36315,
},
["Ceinture du long chemin"] = {
36316,
},
["Bottes d'explosion"] = {
36317,
},
["Bottes du long chemin"] = {
36318,
},
["Super-Lancement de roquette"] = {
36342,
},
["Ceinture de puissance naturelle"] = {
36349,
},
["Ceinture des ombres profondes"] = {
36351,
},
["Ceinture de l'aigle noir"] = {
36352,
},
["Ceinture de la mousson"] = {
36353,
},
["Bottes de grâce naturelle"] = {
36355,
},
["Bottes de l'obscurité totale"] = {
36357,
},
["Bottes du faucon écarlate"] = {
36358,
},
["Bottes de l'ouragan"] = {
36359,
},
["Phalange"] = {
36372,
},
["Invocation d'une balise fumigène"] = {
36374,
},
["Ceinture de bataille rouge"] = {
36390,
},
["Bottes du protecteur"] = {
36391,
},
["Bottes du tumulte rouges"] = {
36392,
},
["Coups mortels"] = {
36413,
},
["Zappeur d'ultra-déconsolidation"] = {
36460,
},
["Infusion de vitesse"] = {
36479,
},
["Champ de protection mentale"] = {
36480,
},
["Barrière des Arcanes"] = {
36481,
},
["Perturbation de l'armure"] = {
36482,
},
["Protection infernale"] = {
36488,
},
["Bannière du clan Flèchelame"] = {
36532,
},
["Bouillir le sang de l'Orbite-Sanglante"] = {
36546,
},
["Ouverture d'un coffre glissentaille"] = {
36548,
},
["Combinaison de cristaux"] = {
36565,
},
["Explosion de cadavre"] = {
127344,
},
["Incubation"] = {
318542,
},
["Sifflet à tubercule"] = {
36652,
},
["Robe de flamme-du-Néant"] = {
36665,
},
["Ceinture de flamme-du-Néant"] = {
36667,
},
["Bottes de flamme-du-Néant"] = {
36668,
},
["Jambières sang-de-vie"] = {
36669,
},
["Ceinture sang-de-vie"] = {
36670,
},
["Brassards sang-de-vie"] = {
36672,
},
["Étoffe d'ombre"] = {
36686,
},
["Cheval de guerre embrasé"] = {
36702,
},
["Choc électrique"] = {
285469,
},
["Barrière de choc"] = {
337825,
},
["Perturbation des Arcanes"] = {
49590,
},
["Défi de l'épée de Bethod"] = {
36851,
},
["Transporteur de la Zone 52"] = {
36890,
},
["Canalisation lashh'an"] = {
36904,
},
["Signer la décharge"] = {
36923,
},
["Transporteur Poste de Toshley"] = {
36941,
},
["Drake du Néant rapide"] = {
37015,
},
["Activation du communicateur de la Légion"] = {
37020,
},
["Détruire les infernaux du bastion de la Légion"] = {
37055,
},
["Whisky halaani"] = {
37058,
},
["Placer le fagot de chardons sanglants"] = {
37062,
},
["Carcasse de Trachela"] = {
37065,
},
["Illusion elfe de sang"] = {
37096,
160331,
},
["Déguisement de caisse"] = {
37097,
},
["Surcharger"] = {
84973,
},
["Augmentation de la puissance"] = {
291068,
},
["Collecteur magnétique proto-voltaïque"] = {
37136,
},
["Imprégnation du cristal"] = {
37172,
},
["Pénétration d'armure"] = {
37173,
},
["Frappe du croisé améliorée"] = {
44300,
},
["Dégâts des sorts"] = {
37197,
},
["Le Décapiteur"] = {
37208,
},
["Dynamisé"] = {
38553,
},
["Contrôle du cristal"] = {
37221,
37320,
37322,
37323,
},
["Vague de soins améliorée"] = {
298690,
},
["Prononcer les mots de damnation"] = {
37236,
},
["Récupérer du mana"] = {
37247,
},
["Interrompre le rituel d'invocation"] = {
37285,
},
["Objet des formes du druide"] = {
37336,
},
["Convertisseur de puissance"] = {
37346,
},
["Scanner à fréquence oscillante"] = {
37390,
},
["Invocation d'un Messager du Corbeau"] = {
37426,
},
["Jet"] = {
291514,
291624,
291784,
291786,
295851,
298979,
324357,
},
["Gemmes de mana améliorées"] = {
37447,
},
["Ouverture du coffre du docteur"] = {
37452,
},
["Lunectoplasmes"] = {
37468,
37495,
39841,
},
["Attirance de l'âme"] = {
37475,
},
["Tirs améliorés"] = {
37507,
},
["Cri de guerre amélioré"] = {
37536,
},
["Marque de Lumière"] = {
1250582,
},
["Modulateur de phase temporel"] = {
37573,
},
["Toucher"] = {
192411,
},
["Plaie des Illidari"] = {
37649,
},
["Bonus à la régénération du mana"] = {
37655,
49622,
},
["Condensateur de foudre"] = {
37657,
},
["Élixir des ombres"] = {
37678,
162358,
},
["Remise sur les soins"] = {
37705,
},
["Fouiller la crotte"] = {
37822,
},
["Magnéto-sphère repolarisée"] = {
37830,
},
["Annuler le bannissement d'Azaloth"] = {
37834,
},
["Anneau de protection contre les arcanes"] = {
37855,
},
["Cape d'évasion arcanique"] = {
37873,
},
["Bénédiction de foi"] = {
37877,
},
["Brassards cœur-de-flammes"] = {
37882,
},
["Gants cœur-de-flammes"] = {
37883,
},
["Gilet cœur-de-flammes"] = {
37884,
},
["Parachute"] = {
55001,
},
["Verser le sang"] = {
37898,
},
["Piège à lumière multispectrale"] = {
37899,
},
["Planter la lance"] = {
37904,
404841,
},
["Livre des noms gangrenés"] = {
37906,
},
["Tremper la Lame plaie-des-Illidari"] = {
37984,
},
["Demander une frappe aérienne"] = {
130373,
},
["Appel d'un Coursier du vent kor'kron"] = {
38119,
},
["Création du déguisement de surveillant"] = {
38156,
},
["Déguisement de surveillant"] = {
38157,
},
["Chevaliers inflexibles"] = {
38164,
},
["Faire tourner la girouette néantine"] = {
38170,
},
["Invocation d'Esprit"] = {
38173,
},
["Filet à dragonnet noir"] = {
38177,
},
["Chauffer le moule"] = {
38202,
},
["Ouverture de la Lourde herse en fer"] = {
38214,
},
["Appel d'un chevaucheur de griffon Marteau-Hardi"] = {
38249,
},
["Ouverture du coffre éclipsion"] = {
38273,
},
["Le chant de la lame"] = {
38282,
},
["Destin accompli"] = {
38284,
},
["Bénédiction de Santos"] = {
38290,
},
["Soins sur la durée sur les soins"] = {
38299,
},
["Au cœur de la nuit"] = {
38307,
},
["Connaissance oubliée"] = {
38319,
},
["Transformation - Dragonnet noir"] = {
38318,
},
["Réduction de la menace des critiques en mêlée"] = {
38326,
},
["Réduction de la menace des critiques des sorts"] = {
38327,
},
["Bracelet des bénédictions infinies"] = {
38334,
},
["Placer l'encens de cérémonie"] = {
38336,
},
["Allumer la torche de l'Orbite-Sanglante"] = {
38345,
},
["Dégâts des sorts déclenchés par critiques"] = {
38347,
},
["Sifflet de Souffleur"] = {
38362,
},
["Siphon d'essence"] = {
40291,
101140,
244330,
},
["Placer une carcasse d'écorcheur ongleroc"] = {
38439,
},
["Energiser le bourdon"] = {
38444,
},
["Masque à gaz de Gangrelige"] = {
38448,
},
["Amasser les abats"] = {
38453,
},
["Cuirasse de la garde fauve"] = {
38473,
},
["Jambières de la garde fauve"] = {
38475,
},
["Heaume de la garde fauve"] = {
38476,
},
["Cuirasse de gardeglace"] = {
38477,
},
["Jambières de gardeglace"] = {
38478,
},
["Heaume de gardeglace"] = {
38479,
},
["Interrompre le rituel du sombre Conclave"] = {
38482,
},
["Chances de critique d'Afflux de soins du chaman"] = {
38501,
},
["L’Œil givré"] = {
38503,
},
["La garde naturelle"] = {
38504,
},
["Poudre somnifère de Sablecrin"] = {
38510,
},
["Chances de critique d'Éclair lumineux augmentées"] = {
38522,
},
["Essence de drake"] = {
38543,
},
["Amadouer la marmotte"] = {
38544,
},
["Camouflage amélioré"] = {
38552,
},
["Absorption de l'Œil de Grillok"] = {
38554,
},
["Plume d'exorcisme"] = {
38606,
},
["Plumule redoutable - Création d'une plume d'exorcisme"] = {
38612,
},
["Orbe grishnath - Création d'une plume d'exorcisme"] = {
38613,
},
["Création d'un échantillon d'étoffe lunaire primordiale"] = {
38614,
},
["Harmonisation"] = {
38707,
74903,
254714,
373966,
},
["Bâtonnet de purification"] = {
38736,
},
["Clé du camp Colère"] = {
38746,
},
["Force de Neltharaku"] = {
38762,
},
["Ouverture de la cage du Voile Skith"] = {
38779,
},
["Totem d'appel des esprits"] = {
38780,
},
["Signal druidique"] = {
38782,
},
["Déverrouillage des chaînes de Zuluhed"] = {
38790,
},
["Char mortier jouet télécommandé"] = {
38842,
},
["Totem collecteur d'orbes"] = {
38862,
},
["Côtelettes mok'nathal"] = {
38867,
},
["Serpent croustillant"] = {
38868,
},
["Dévorer"] = {
290464,
},
["Potion de régénération gangrenée"] = {
38908,
38962,
},
["Interférence mentale"] = {
38915,
},
["Gangremana"] = {
38929,
},
["Élixir de force gangrené"] = {
38954,
38960,
},
["Potion de mana gangrenée"] = {
38961,
},
["Défi de la Horde"] = {
39010,
},
["Ouvrir le coffre"] = {
39040,
},
["Cristal des ombres profondes"] = {
39094,
},
["Activation de la balise d'âme en peine du Néant"] = {
39105,
},
["Botterang"] = {
40742,
},
["Déposer le totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Pititaile"] = {
39181,
},
["Créer une relique d'anachorète"] = {
39183,
},
["Torche sha'tari"] = {
39189,
},
["Gangrecanon de la Porte de la mort"] = {
39219,
},
["Appel de Rexxar"] = {
39223,
},
["Appel de Sablecrin"] = {
39224,
},
["Baguette du Bosquet éternel"] = {
39226,
},
["Boussole argusséenne"] = {
39228,
},
["Martelheurt"] = {
39238,
39246,
},
["Invocation du dragon mort-vivant"] = {
39239,
},
["Invocation de Zeppit"] = {
39242,
},
["Invocation d’un esprit"] = {
272707,
},
["Talbuk de monte cobalt"] = {
39315,
},
["Talbuk de monte sombre"] = {
39316,
},
["Talbuk de monte argenté"] = {
39317,
},
["Talbuk de monte brun"] = {
39318,
},
["Talbuk de monte blanc"] = {
39319,
},
["Chapelet"] = {
39371,
},
["Aura de la croisade"] = {
39438,
39440,
},
["Aura de courroux"] = {
39442,
},
["Aura de vengeance"] = {
39444,
},
["Aura de folie"] = {
39446,
},
["Draénite ombreuse voilée"] = {
39466,
},
["Spessarite de flamme mortelle"] = {
39467,
},
["Œil de nuit voilé"] = {
39470,
},
["Topaze noble mortelle"] = {
39471,
},
["Infortune"] = {
226812,
},
["Appeler Salandria"] = {
39478,
},
["Appeler Dornaa"] = {
39479,
},
["Suite de Bénédictions"] = {
39480,
},
["Suite d'Orages"] = {
39481,
},
["Suite de Furies"] = {
39483,
},
["Suite de Déraison"] = {
39484,
},
["Ruse cendrelangue"] = {
39527,
},
["Élixir de robustesse majeure"] = {
39625,
},
["Élixir terrestre"] = {
39626,
39637,
},
["Élixir de sagesse draenique"] = {
39627,
},
["Élixir peau-de-fer"] = {
39628,
39639,
},
["Ouverture de la chambre de stase de l'Ethereum Alpha"] = {
39629,
},
["Ouverture de la chambre de stase de Tombes-mana"] = {
39640,
},
["Ouverture de la chambre de stase de Shaffer"] = {
39677,
},
["Invocation de chariotte gobeline"] = {
39681,
},
["Invocation de chariotte gnome"] = {
39684,
},
["Spinelle cramoisi soutenu"] = {
39705,
},
["Spinelle cramoisi délicat"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Spinelle cramoisi brillant"] = {
39711,
},
["Œil de lion subtil"] = {
39713,
},
["Spinelle cramoisi miroitant"] = {
39714,
},
["Saphir empyréen solide"] = {
39715,
},
["Saphir empyréen étincelant"] = {
39716,
},
["Saphir empyréen orageux"] = {
39718,
},
["Œil de lion lisse"] = {
39720,
},
["Saphir empyréen rigide"] = {
39721,
},
["Œil de lion mystique"] = {
39724,
},
["Améthyste chantelombre souveraine"] = {
39727,
},
["Améthyste chantelombre changeante"] = {
39728,
},
["Améthyste chantelombre intemporelle"] = {
39731,
},
["Pyrolithe intaillée"] = {
39733,
},
["Pyrolithe toute-puissante"] = {
39734,
},
["Améthyste chantelombre luisante"] = {
39736,
},
["Améthyste chantelombre voilée"] = {
39737,
},
["Pyrolithe mortelle"] = {
39738,
},
["Emeraude d'écume régalienne"] = {
39739,
},
["Emeraude d'écume radieuse"] = {
39740,
},
["Améthyste chantelombre purifiée"] = {
39741,
},
["Emeraude d'écume dentelée"] = {
39742,
},
["Améliorer la vue"] = {
39750,
},
["Appel d'une crécerelle cénarienne"] = {
39793,
},
["Raie du Néant verte"] = {
39798,
},
["Raie du Néant rouge"] = {
39800,
},
["Raie du Néant violette"] = {
39801,
},
["Raie du Néant argentée"] = {
39802,
},
["Raie du Néant bleue"] = {
39803,
},
["Filet à crécerelle"] = {
39810,
},
["Détonateur de la Garde-ciel"] = {
39844,
},
["Câble avec fusible"] = {
39895,
},
["Rien ne vaut son chez-soi"] = {
39937,
},
["Lancer l'épine"] = {
39948,
69466,
},
["Diamant tonneterre implacable"] = {
39961,
},
["Diamant brûleciel foudroyant"] = {
39963,
},
["Grenade de givre"] = {
39965,
},
["Baril de bière ogre des Tranchantes"] = {
39980,
},
["Bottes des âmes entravées"] = {
39997,
},
["Grèves des âmes entravées"] = {
40001,
},
["Sangle des âmes entravées"] = {
40002,
},
["Mocassins d'âme rachetée"] = {
40003,
},
["Garde-poignets d'âme rachetée"] = {
40004,
},
["Garde-jambes d'âme rachetée"] = {
40005,
},
["Cordelière d'âme rachetée"] = {
40006,
},
["Mules garde-âme"] = {
40020,
},
["Poignets garde-âme"] = {
40021,
},
["Jambières garde-âme"] = {
40023,
},
["Ceinturon garde-âme"] = {
40024,
},
["Sabots en ombracier"] = {
40033,
},
["Brassards en ombracier"] = {
40034,
},
["Grèves en ombracier"] = {
40035,
},
["Ceinturon en ombracier"] = {
40036,
},
["Introspection"] = {
307531,
},
["Au bout de la nuit"] = {
40060,
},
["Invocation du dieu corbeau"] = {
40098,
},
["Coup de poing de la fournaise"] = {
163762,
},
["Larguer la bombe"] = {
40160,
71024,
},
["Invocation du fétiche"] = {
40164,
},
["Cendres d'Al'ar"] = {
40192,
},
["Possession du démon"] = {
40309,
},
["Verni"] = {
40319,
40405,
},
["Chants de Vim'gol"] = {
40328,
},
["Résistance aux étourdissements augmentée +10%"] = {
40386,
},
["Remise du corbeau"] = {
40389,
},
["Braises d'Azzinoth"] = {
40393,
244193,
},
["Méditation profonde"] = {
40402,
},
["Bouclier tank d'Illidan"] = {
40407,
},
["Incassable"] = {
244292,
},
["Faille dimensionnelle"] = {
214869,
},
["Bijou prêtre palier 6"] = {
40438,
},
["Bijou druide palier 6"] = {
40442,
},
["Bénédiction de Cénarius"] = {
420830,
},
["Vigueur du protecteur"] = {
40464,
244189,
},
["Bijou guerrier palier 6"] = {
40458,
},
["Bijou voleur palier 6"] = {
40460,
},
["Bijou chaman palier 6"] = {
40463,
},
["Servir le mouton empoisonné"] = {
40468,
},
["Bijou paladin palier 6"] = {
40470,
},
["Temple noir Bijou Mêlée"] = {
40475,
},
["Bijou démoniste palier 6"] = {
40478,
},
["Bijou mage palier 6"] = {
40482,
},
["Bijou chasseur palier 6"] = {
40485,
},
["Diablotin dans une bouteille (objet)"] = {
40527,
},
["Pique-nique"] = {
40530,
},
["Création d'un focalisateur en cristal chargé"] = {
40548,
},
["Bananas"] = {
40549,
},
["Flacon instable du bandit"] = {
40567,
},
["Flacon instable de l'ancien"] = {
40568,
},
["Flacon instable de la bête"] = {
40572,
},
["Flacon instable du médecin"] = {
40573,
},
["Flacon instable du soldat"] = {
40575,
},
["Flacon instable du sorcier"] = {
40576,
},
["Willy"] = {
40613,
},
["Egbert"] = {
40614,
},
["Cahouète"] = {
40634,
},
["Rayon des Arcanes"] = {
225826,
},
["Attaque d'ombre"] = {
253323,
},
["Réflexes amplifiés"] = {
40729,
},
["Imprégnation aux cristaux apogides"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Coudre les écailles"] = {
40764,
40765,
40766,
40767,
},
["Zoomer"] = {
303011,
},
["Allié de l'Aile-du-Néant"] = {
40811,
40815,
},
["Invocation d'un portail de bannissement"] = {
40817,
},
["Lasso"] = {
40856,
173686,
174070,
1218551,
},
["Appel de la crécerelle d'Arthorn"] = {
40889,
},
["Coup direct"] = {
454883,
470696,
},
["Baguette de givre de Malister"] = {
40969,
},
["Soins bonus"] = {
40971,
},
["Pétards de Fauboulon"] = {
40978,
},
["Schlingo"] = {
40990,
},
["Jus de terocône enrichi"] = {
41031,
},
["Retour"] = {
292764,
},
["Brassards en vif-acier"] = {
41132,
},
["Epaulières en vif-acier"] = {
41133,
},
["Brassards en acier de l'aube"] = {
41134,
},
["Epaulières en acier de l'aube"] = {
41135,
},
["Lancer de dague"] = {
177273,
},
["Brassards du regain de vie"] = {
41156,
},
["Protège-épaules du regain de vie"] = {
41157,
},
["Brassards de frappe rapide"] = {
41158,
},
["Epaulières de frappe rapide"] = {
41160,
},
["Manchettes des réflexes éclairs"] = {
41161,
},
["Epaulières des réflexes éclairs"] = {
41162,
},
["Manchettes de la terre vivante"] = {
41163,
},
["Epaulières de la terre vivante"] = {
41164,
},
["Déguisement arakkoa miteux"] = {
41181,
},
["Brassards de la pensée agile"] = {
41205,
},
["Mantelet de la pensée agile"] = {
41206,
},
["Couvre-bras des soins vifs"] = {
41207,
},
["Mantelet des soins vifs"] = {
41208,
},
["Eau de Brute"] = {
41233,
},
["Téléportation : Temple noir"] = {
41234,
1248491,
},
["Focalisateur en cristal chargé"] = {
41237,
},
["Drain de sang"] = {
64579,
},
["Seigneur corbeau"] = {
41252,
},
["Dessein d'Aviana"] = {
41260,
},
["Volonté d'Aviana"] = {
41262,
},
["Canon à âmes"] = {
41291,
},
["Figurine perdue dans le temps"] = {
41301,
},
["Breuvage bleu"] = {
41304,
},
["Breuvage rouge"] = {
41306,
},
["Libérer Lucille"] = {
41423,
},
["Chaudron de protection contre les Arcanes majeure"] = {
41443,
},
["Chaudron de protection contre le Feu majeure"] = {
41494,
},
["Chaudron de protection contre le Givre majeure"] = {
41495,
},
["Chaudron de protection contre la Nature majeure"] = {
41497,
},
["Chaudron de protection contre l'Ombre majeure"] = {
41498,
},
["Drake de l'Aile-du-Néant onyx"] = {
41513,
},
["Drake de l'Aile-du-Néant azur"] = {
41514,
},
["Drake de l'Aile-du-Néant cobalt"] = {
41515,
},
["Drake de l'Aile-du-Néant violet"] = {
41516,
},
["Drake de l'Aile-du-Néant viride"] = {
41517,
},
["Drake de l'Aile-du-Néant pourpre"] = {
41518,
},
["Marque de Vashj"] = {
320291,
},
["Pouvoir suprême de Shattrath"] = {
41611,
},
["Puissante restauration de Shattrath"] = {
41610,
},
["Attaque implacable de Shattrath"] = {
41608,
},
["Fortifiant de Shattrath"] = {
41609,
},
["Filet à wolpertinger"] = {
41621,
},
["Utiliser bock de la fête des Brasseurs plein"] = {
41921,
41943,
41944,
41945,
41946,
},
["Rayon de dissipation des elekk"] = {
41985,
},
["Poings de fureur"] = {
99439,
},
["Fureur des déferlantes"] = {
42083,
},
["Headless Horseman - Fire Extinguish (with missile)"] = {
42114,
},
["Headless Horseman - Create Fire Node"] = {
42118,
},
["Headless Horseman - Start Fire"] = {
42132,
},
["Lunettes Cul-de-bouteille"] = {
42156,
43944,
},
["Poussière réfléchissante"] = {
42169,
},
["Résistance au silence 10%"] = {
42184,
},
["Découverte"] = {
205253,
216767,
319244,
319246,
319247,
},
["Protection"] = {
53763,
74207,
74234,
},
["Déjeuner de Kyle"] = {
42222,
},
["Equipement de plongée réparé"] = {
42275,
},
["Récupération d'épave"] = {
42287,
},
["Bijou JcJ"] = {
42292,
},
["Combiner les Notes du Totem-Sinistre"] = {
42301,
},
["Ouvrir Cage de Sabot-noir"] = {
42323,
},
["Capturer un raptor"] = {
42325,
},
["Seau d’eau"] = {
42336,
},
["Appât à raptor"] = {
42338,
},
["Lancer seau"] = {
42340,
257171,
},
["Lancer de crâne"] = {
276057,
334786,
},
["Brûler le poste de Navrecorne"] = {
42356,
},
["Costume de Murloc"] = {
42365,
190824,
},
["Crâne vaudou"] = {
42383,
},
["Déposer la couronne"] = {
42390,
},
["Lancer de gnôle"] = {
42391,
},
["Bombes à fragmentation de Petrov"] = {
42406,
},
["Totem de Brogg"] = {
42411,
},
["Sauver les restes"] = {
42418,
},
["Planter la Bannière cognepierre"] = {
42425,
},
["Boire !"] = {
42436,
},
["Planter le Totem capturé"] = {
42452,
},
["Démembrer le cadavre"] = {
43036,
},
["Lancement de Zapper limon quand dynamisé"] = {
42489,
},
["Allumer la Torche en sorbier"] = {
42521,
},
["A une chope de la fête des Brasseurs"] = {
42533,
},
["Cape des ténèbres"] = {
42546,
},
["Cœur de don Julio"] = {
42558,
},
["Torches semperardentes"] = {
42564,
},
["Rose de Kailee"] = {
42588,
},
["Soleil cramoisi"] = {
42589,
},
["Etoile filante"] = {
42590,
},
["Pierre des lames"] = {
42591,
},
["Sang d'ambre"] = {
42592,
},
["Facette d'éternité"] = {
42593,
},
["Sprotchelin sinistre"] = {
42609,
},
["Pâte de poisson de Nat Pagle"] = {
42644,
},
["Epaulières rage-acier"] = {
42662,
},
["Dragonne en adamantite"] = {
42687,
42688,
},
["Dynamite sécurisée d'Anneau-d'acier"] = {
42703,
},
["Choc sombre"] = {
220115,
},
["Corselet de rôdeur des ombres"] = {
42731,
},
["Marmite de gumbo gobelin"] = {
42753,
},
["Gumbo gobelin"] = {
42760,
},
["Siège de pêche"] = {
42766,
},
["Libérer un chien pestiféré"] = {
42769,
},
["Création de bonbons à la citrouille (empilables)"] = {
42775,
},
["Tigre spectral"] = {
42776,
},
["Tigre spectral rapide"] = {
42777,
},
["Écho d'Ymiron"] = {
42786,
43466,
},
["Nourrir le chien pestiféré"] = {
42788,
},
["Brûler le corps"] = {
42793,
},
["La marque des Illidari"] = {
42801,
},
["Cor mande-wyrm"] = {
42817,
},
["Ouverture d'une cage de Gjalerbron"] = {
42822,
},
["Ouverture de la grande cage de Gjalerbron"] = {
42836,
},
["Bonbon farceur"] = {
44436,
},
["Hue !"] = {
42924,
},
["Bourreau"] = {
42974,
},
["Ouverture d'une cage écorche-dragon"] = {
42981,
},
["Insigne de commandement de la Garde de l'ouest"] = {
43042,
},
["Marquer le canon"] = {
43076,
},
["Parchemin d'ascension vrykul"] = {
43089,
},
["Emblème de Sabot-d’Hiver"] = {
43102,
},
["Fiole de peste"] = {
43115,
},
["Peste en boîte de Tillinghast"] = {
43157,
},
["Viande pestiférée de Tillinghast"] = {
43172,
},
["Planter la bannière des Réprouvés"] = {
43178,
},
["Cor de test"] = {
43189,
},
["Placer la viande de bélier"] = {
43209,
},
["Carabine à plomb"] = {
43210,
},
["Combiner la viande de bélier"] = {
43214,
},
["Invocation de chien pestiféré traqueur"] = {
43232,
},
["Brûler l'édifice"] = {
43233,
},
["Utiliser la scie à os de Grick"] = {
43286,
},
["Lancer une bouteille"] = {
51661,
382038,
},
["Découverte de poissons"] = {
43308,
},
["Insulte vrykule"] = {
43315,
},
["Tir de peste"] = {
43333,
},
["Pendentif de Lurielle"] = {
49624,
},
["Cœur de glace enchanté"] = {
43354,
},
["Déguisement de worg"] = {
43369,
},
["Remplissage du flacon"] = {
43373,
43973,
},
["Mélanger le sang"] = {
43972,
},
["Mélanger le sang de Vrykul"] = {
43375,
},
["Pestorisateur"] = {
43381,
},
["Mélange spécial de Peppy"] = {
43386,
},
["Assemblage d'abomination"] = {
43392,
},
["Bombes de précision de Martel-à-minerai"] = {
43403,
},
["Découpe"] = {
296625,
},
["Jeter une lance"] = {
137660,
},
["Création du livre des runes"] = {
43490,
},
["Talasite stable"] = {
43493,
},
["Création d'une sombrerune"] = {
43521,
},
["Lancer de glace"] = {
56099,
},
["Lourde épée longue en cuivre"] = {
43549,
},
["Rune de commandement"] = {
49859,
},
["Vide"] = {
1244254,
1245052,
1253220,
},
["Désactivation des runes"] = {
43666,
},
["Ours de guerre amani"] = {
43688,
},
["Comparaison des runes"] = {
43692,
},
["Chicot"] = {
43697,
},
["Bourbe-Haleine"] = {
43698,
},
["Appât du chapeau de pêche"] = {
43699,
128587,
},
["Soupe de poisson-crâne"] = {
43707,
},
["Remède diabolique"] = {
43710,
},
["Folie mojo"] = {
43712,
},
["Peau durcie"] = {
43713,
71586,
},
["Appel du berserker"] = {
43716,
},
["Ragoût de kaliri"] = {
43718,
},
["Surprise grillée sur démon"] = {
43723,
},
["Soupe spirituelle"] = {
43724,
},
["Electrifié"] = {
43730,
},
["Délivrance de la malédiction amani"] = {
43732,
},
["Côtelettes foudroyantes"] = {
43758,
},
["Aileron-de-sang grillé"] = {
43761,
},
["Talbuk extra piquant"] = {
43765,
},
["Grappin"] = {
268431,
291506,
458201,
},
["Friandise pour familier"] = {
43771,
142205,
},
["Croquettes de Kibler"] = {
43772,
},
["Gâteau au chocolat délicieux"] = {
43779,
},
["Tonnelet de la fête des Brasseurs"] = {
43808,
},
["Charme du saigneur"] = {
43816,
},
["Charme de mojo puissant"] = {
43818,
},
["Charme du féticheur"] = {
43820,
},
["Charme du défenseur déchaîné"] = {
43822,
},
["Deuillegivre"] = {
43827,
},
["Points de vie augmentés"] = {
180960,
218194,
},
["Marteau de la puissance pieuse"] = {
43846,
},
["Rire du cavalier sans tête"] = {
43873,
},
["Commande du cristal flaellant"] = {
50133,
},
["Bélier de la fête des Brasseurs"] = {
43899,
},
["Bélier rapide de la fête des Brasseurs"] = {
43900,
},
["Hippogriffe de guerre cénarien"] = {
43927,
},
["Appât frais de rascasse"] = {
43955,
},
["Charme orné de plumes"] = {
43969,
},
["La mort par les Gnomes vaudou"] = {
43995,
98275,
},
["Utilisation de lance-harpon vrykul"] = {
44002,
},
["Traque-étoiles"] = {
44010,
},
["Déguisement de pirate"] = {
44018,
},
["Tient la balle"] = {
44021,
},
["Robustesse époustouflante"] = {
44055,
55915,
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
["Course de relais - avec tonneau portable"] = {
44066,
},
["Boisson de la fête des Brasseurs"] = {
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
},
["Placer la bannière de l'Alliance"] = {
44117,
},
["Essence cosmique inférieure"] = {
44122,
},
["Essence cosmique supérieure"] = {
44123,
},
["Lancement de roquette"] = {
46567,
},
["Machine volante à turbo-injection"] = {
44151,
},
["Machine volante"] = {
44153,
},
["Rafraîchissement"] = {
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
57324,
57326,
57328,
57331,
57333,
57335,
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
58067,
59227,
64354,
95197,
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
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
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
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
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
296453,
297042,
297043,
297044,
297045,
297050,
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
398453,
403012,
428639,
428654,
428657,
454087,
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
473166,
1219187,
1227060,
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
1232925,
1232926,
1232927,
1232928,
1269305,
},
["Citrouillé !"] = {
44212,
},
["A comme butin une grosse citrouille de la Sanssaint"] = {
44245,
},
["Tube à air"] = {
50002,
},
["Flotteur"] = {
208890,
},
["Cri psychique amélioré"] = {
44297,
},
["Reduced Blink GCD"] = {
44301,
},
["Drake du Néant impitoyable"] = {
44744,
},
["Chasse à l'épervier"] = {
44323,
44407,
50019,
},
["Pachyderme rose au format pinte"] = {
44369,
},
["Robot réparateur 110G"] = {
44389,
44391,
},
["Aveuglement"] = {
219694,
},
["Soupe de brochepelle"] = {
44438,
},
["Délicieux poisson des récifs"] = {
44454,
},
["Potion de récupération de plongeur"] = {
44467,
},
["Santé puissante"] = {
44492,
},
["Récolteur"] = {
44506,
},
["Polyvalence exceptionnelle"] = {
44510,
74231,
74237,
},
["Assaut supérieur"] = {
44513,
44575,
60763,
},
["Brise-glace"] = {
44524,
188258,
},
["Robustesse supérieure"] = {
44528,
},
["Alcool sombrefer"] = {
44540,
},
["Intel. exceptionnelle"] = {
44555,
},
["Gardevie"] = {
44576,
},
["Puissance mineure"] = {
44582,
},
["Vitalité supérieure"] = {
44584,
},
["Armure exceptionnelle"] = {
44588,
},
["Esquive excellente"] = {
44591,
74229,
},
["Puiss. des sorts exceptionnelle"] = {
44592,
44629,
},
["Plaie-du-Fléau"] = {
44595,
},
["Explosion supérieure"] = {
44612,
},
["Marcheglace"] = {
60623,
},
["Tueur de géant"] = {
44621,
},
["Super caractéristiques"] = {
44623,
},
["Homme d’armes"] = {
44625,
},
["Sauvagerie supérieure"] = {
44630,
},
["Armure de l’ombre"] = {
44631,
},
["Agilité exceptionnelle"] = {
44633,
},
["Puissance des sorts sup."] = {
44635,
62948,
},
["Renne volant"] = {
44655,
},
["Placer l'étendard de Kael"] = {
44740,
},
["Flocons de neige"] = {
44755,
},
["Renforts de gants"] = {
44769,
},
["Diamant brûleciel chaotique"] = {
44794,
},
["Lancer la balle"] = {
110557,
465265,
},
["En train de manger"] = {
455289,
},
["Machine éclipsante de Bash'ir"] = {
44856,
},
["Fusée vivante"] = {
44879,
},
["Charmer un ravageur"] = {
44881,
},
["Gangresiphon"] = {
44937,
},
["Placer le drapeau pirate"] = {
44942,
},
["Vêtements d'hiver verts"] = {
44950,
},
["Bottes d'hiver"] = {
44953,
},
["Vêtements d'hiver rouges"] = {
44958,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Conversion de factionnaire"] = {
44997,
},
["Boisson de fête"] = {
45019,
45020,
},
["Cidre chaud"] = {
45022,
},
["Empaler l'Émissaire"] = {
45030,
},
["Téléporteur de la Légion"] = {
45038,
},
["Cercle de puissance"] = {
45042,
},
["Potion de l'alchimiste fou"] = {
45051,
45061,
},
["Dédain"] = {
45354,
},
["Augmentation de la douleur"] = {
45054,
},
["Manœuvres d'évasion"] = {
45057,
},
["Calice des Naaru"] = {
45059,
45064,
},
["Charges arcaniques"] = {
45072,
},
["Minuscule sporoptère"] = {
45082,
},
["Pique-nique romantique"] = {
45094,
},
["Orbe de contrôle des Murlocs"] = {
45109,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Sac des nombreuses peaux"] = {
45117,
},
["Poulet-fusée"] = {
45125,
},
["Cerf-volant dragon"] = {
45127,
},
["Lancer un zeppelin en papier"] = {
45129,
65357,
},
["Création d'un avion en papier, zeppelin"] = {
45131,
},
["Lancer une machine volante en papier"] = {
45133,
},
["Création d'un avion en papier, machine volante"] = {
45135,
},
["Création d'un avion en papier"] = {
45136,
},
["Purification des armes d'Ata'mal"] = {
45149,
},
["Lancer de feu d’artifice"] = {
45153,
},
["Cochon doré"] = {
45174,
},
["Cochon argenté"] = {
45175,
},
["Sonder le champ de lignes telluriques"] = {
45191,
},
["Explosion de feu"] = {
60871,
},
["Lames de l'ombre"] = {
253263,
},
["La conque vide du roi"] = {
45274,
},
["Costume de rechange du roi Mrgl-Mrgl"] = {
45278,
},
["Rapporter l'artéfact vrykul"] = {
45323,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Sangrelle"] = {
45373,
},
["Crachat de feu de la fête"] = {
45385,
},
["Enduit d'arme béni"] = {
45395,
},
["Enduit d'arme vertueux"] = {
45397,
},
["Calcul des relevés sismiques"] = {
45414,
},
["Pieds de feu"] = {
45416,
},
["Pluie de fleurs d'été"] = {
45417,
},
["Danse de feu"] = {
45418,
},
["Brasero des flammes dansantes"] = {
45426,
},
["Ouverture d'une prison arcanique"] = {
45441,
},
["Torche de Ragepoing"] = {
45474,
},
["Courroux de la Lumière"] = {
208011,
},
["Sunwell Exalted Caster Neck"] = {
45481,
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
["Pose de la charge de profondeur à l'hydroglycérine"] = {
45503,
},
["Libérer un esprit de Kaskala"] = {
45504,
},
["Accomplir le rituel ancestral"] = {
45536,
},
["Bandage épais en tisse-givre"] = {
45546,
},
["Ragoût d'épaulard succulent"] = {
45547,
},
["Grand festin"] = {
57301,
},
["Méga-menu de mammouth"] = {
45555,
},
["Steak de brochepelle tendre"] = {
45556,
},
["Steak de ver épicé"] = {
45557,
},
["Worg cuit"] = {
45558,
},
["Saucisses de rhinocéros puissant"] = {
45559,
},
["Rascasse nordique pochée"] = {
45567,
},
["Saumon brûle-langue"] = {
45568,
},
["Steak de raie manta impériale"] = {
45570,
},
["Méduse bleue piquante"] = {
45571,
},
["Lancer de grenade gnome"] = {
45583,
},
["Prime-essence d'Impéréen"] = {
45594,
},
["Fétiche de Kaganishu"] = {
45606,
},
["Chaînes arcaniques"] = {
45611,
},
["Voile du Fléau"] = {
45614,
},
["Aiguille neurale"] = {
45634,
},
["Placer le totem de la sage Aeire"] = {
45653,
},
["Pétoire Raccourcissante Proto-Typique Ultra-Avancée de Fufute"] = {
51912,
},
["Utiliser la torche rohart"] = {
45692,
},
["Brune du capitaine Rumsey"] = {
45694,
45695,
},
["Ligne de pêche en vrai-argent"] = {
45697,
},
["Appel du vieux marinier"] = {
45703,
},
["Lancer le marron de terre"] = {
45729,
},
["Hameçon aiguisé"] = {
45731,
},
["Planter la bannière chanteguerre"] = {
45742,
},
["Déguisement d'orc chanteguerre"] = {
45759,
},
["Bris de vide"] = {
45765,
},
["Lancer le détonateur contre le bouclier de Béryl"] = {
45780,
},
["Déverrouillage de la cage du Fléau"] = {
45807,
},
["Graines purificatrices de Haute-mesa"] = {
45834,
},
["Poudre inhibitrice de Bixie"] = {
45835,
},
["Observer les puisards"] = {
45853,
},
["Chevaucher le kodo"] = {
45875,
},
["Brûletin incendiaire"] = {
45890,
},
["Frappe de sang"] = {
240936,
},
["Ouverture de la babiole de Grouillebarbouille"] = {
45932,
},
["Ouverture de la babiole de Brouillegargouille"] = {
45933,
},
["Invocation d'Alluvius"] = {
45942,
},
["Signal de l'Alliance"] = {
45958,
},
["Injecteur transmatière re-maudisseur"] = {
45980,
},
["Collecte de naphte"] = {
45990,
},
["Saccage de spore-sang"] = {
45995,
46010,
},
["Ténèbres"] = {
361628,
397309,
397310,
397311,
},
["Invocation du Sismo-trembleur"] = {
46017,
},
["Le Tournevis ultrasonique"] = {
46023,
},
["Vision vertueuse"] = {
46078,
},
["Placer la fausse fourrure"] = {
46085,
},
["Lunettes de soleil fabulosoin XT68"] = {
46106,
},
["Bésicles Porte-justice 3000"] = {
46107,
},
["Lentille fulgurosoin 9000"] = {
46108,
},
["Bésicles lunaires hyper-amplifiées"] = {
46109,
},
["Lunettes d'harmonisation primordiale"] = {
46110,
},
["Holo-binocles d'annihilateur"] = {
46111,
},
["Bésicles gravées aux éclairs"] = {
46112,
},
["Lunettes vise-juste v3.0"] = {
46113,
},
["Lunettes de projection de désordre"] = {
46114,
},
["Lunettes en khorium durci"] = {
46115,
},
["Quadrilunettes coup-de-grâce X44"] = {
46116,
},
["Jonc de la puissance forgée"] = {
46122,
},
["Anneau de la vie fluide"] = {
46123,
},
["Bague en khorium durci"] = {
46124,
},
["Pendentif du feu solaire"] = {
46125,
},
["Amulette de la vie fluide"] = {
46126,
},
["Sautoir en khorium durci"] = {
46127,
},
["Protège-mains du feu solaire"] = {
46128,
},
["Mains de la lumière éternelle"] = {
46129,
},
["Robe du feu solaire"] = {
46130,
},
["Robe de la lumière éternelle"] = {
46131,
},
["Gantelets du soleil en cuir"] = {
46132,
},
["Gants de fléchier du phénix"] = {
46133,
},
["Gants de la pénombre immortelle"] = {
46134,
},
["Gantelets d'écailles inondés de soleil"] = {
46135,
},
["Corselet du soleil en cuir"] = {
46136,
},
["Étreinte du phénix"] = {
46137,
},
["Carapace du soleil et de l'ombre"] = {
46138,
},
["Corselet d'écailles inondé de soleil"] = {
46139,
},
["Gantelets bénis par le soleil"] = {
46140,
},
["Poings armés en khorium durci"] = {
46141,
},
["Cuirasse bénie par le soleil"] = {
46142,
},
["Harnois de bataille en khorium durci"] = {
46144,
},
["Biscuit pour mascotte"] = {
46168,
},
["Détruire une épave de machine volante"] = {
46171,
},
["Fusée-de-néant X-51"] = {
46197,
},
["Fusée-de-néant X-51 X-TREME"] = {
46199,
},
["Destruction du piège à mammouth"] = {
46201,
},
["Machine météorologique gobeline"] = {
46203,
},
["Lunettes multiphases"] = {
46273,
},
["Prendre relevé multiphase"] = {
46281,
},
["Déguisement de crabe"] = {
46337,
},
["Invocation de Jenny"] = {
46338,
},
["Fonte du khorium trempé"] = {
46353,
},
["Filet renforcé"] = {
46361,
},
["Souffler dans le cor cénarien"] = {
46368,
},
["Planter le Totem âmevent"] = {
46379,
},
["Traiter la peau de caribou"] = {
46387,
},
["Pierre d'aube rapide"] = {
46403,
},
["Talasite énergique"] = {
46405,
},
["Puissance de l'orage"] = {
46432,
},
["Patibulle"] = {
46425,
},
["Chuck"] = {
46426,
},
["Le capturâme de la grande-mère"] = {
46485,
},
["Activation du refabricateur interdimensionnel"] = {
46547,
},
["Brûler les céréales"] = {
46574,
},
["Givre mortel"] = {
46578,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Diamant tonneterre éternel"] = {
46597,
},
["Jeune phénix"] = {
46599,
},
["Diamant brûleciel brasillé"] = {
46601,
},
["Harponner le drake"] = {
46607,
},
["Faucon-pérégrin blanc rapide"] = {
46628,
},
["Faux de givre"] = {
46643,
372331,
},
["Enorme boule de neige"] = {
46661,
},
["Kébab d'ours grillé"] = {
46684,
},
["Steak d'ours juteux"] = {
46688,
},
["Bottes-fusées extrêmes légères"] = {
46697,
},
["Ne nécessite pas de munitions"] = {
46699,
},
["Briser"] = {
46700,
434651,
},
["Familier félin"] = {
100330,
},
["Ouverture de la prison arcanique"] = {
46760,
},
["Feu liquide d'Elune"] = {
46770,
},
["Figurine de tortue empyréenne"] = {
46775,
},
["Figurine de sanglier en khorium"] = {
46776,
},
["Figurine de cobra cramoisi"] = {
46777,
},
["Figurine de panthère de chantelombre"] = {
46778,
},
["Figurine d'albatros en écume"] = {
46779,
},
["Tortue empyréenne"] = {
46780,
},
["Sanglier en khorium"] = {
46782,
},
["Cobra cramoisi"] = {
46783,
},
["Panthère chantelombre"] = {
46784,
},
["Albatros en écume"] = {
46785,
},
["Activation du focalisateur de puissance"] = {
46793,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Talasite régalienne"] = {
46803,
},
["Pure mort de Shattrath"] = {
46837,
},
["Lumière aveuglante de Shattrath"] = {
46839,
},
["Fusée de Raelorasz"] = {
46849,
},
["Fusée de feu d'artifice rouge"] = {
47004,
},
["Lancer un rocher"] = {
47005,
55818,
},
["Réassemblage du journal"] = {
47039,
},
["Assembler la cage"] = {
47042,
},
["Pierre d'alchimiste de gardien"] = {
47046,
},
["Pierre d'alchimiste d'ensorceleur"] = {
47048,
},
["Pierre d'alchimiste de rédempteur"] = {
47049,
},
["Pierre d'alchimiste d'assassin"] = {
47050,
},
["Emeraude d'écume énergique"] = {
47053,
},
["Emeraude d'écume stable"] = {
47054,
},
["Pyrolithe téméraire"] = {
47055,
},
["Œil de lion rapide"] = {
47056,
},
["Pierre-clé runique"] = {
47058,
},
["Téléporteur du capteur tellurique"] = {
47097,
},
["Invocation de l'image de Drakuru"] = {
47110,
},
["Balise totémique"] = {
47129,
},
["Déployer le sismographe"] = {
47130,
},
["Appât à Tu'u'gwar"] = {
47159,
},
["Conversion de collecteur des moissons"] = {
47166,
},
["Empaler Leviroth"] = {
47170,
},
["Brûlotin"] = {
47207,
},
["Infusion runique"] = {
47215,
48846,
},
["Rage écumante"] = {
47217,
},
["Parachute d'entraînement de Spumelevier"] = {
47228,
},
["Brûler la lettre"] = {
47256,
},
["Invocation de Lourid"] = {
47276,
},
["Collecte de sang noir de Yogg-Saron"] = {
47291,
},
["Etendard de bataille chanteguerre"] = {
47304,
},
["Charge explosive toute-puissante"] = {
47305,
},
["A la sombrebière de la vierge"] = {
47331,
},
["Sombrebière de la vierge"] = {
47371,
},
["Anneau de contrôle des lignes telluriques"] = {
47374,
},
["Bénédiction de Kurun"] = {
47394,
},
["Déverrouillage de la prison anub'ar"] = {
47412,
},
["Appel d'un Chevaucheur de guerre kor'kron"] = {
47423,
},
["Indigeste"] = {
47430,
},
["Capturer un rejeton jormungar"] = {
47431,
},
["Racler le crachat corrosif"] = {
47435,
},
["Invocation d'un membre d'une tribu rohart"] = {
47455,
},
["Amulette de contrôle des lignes telluriques"] = {
47469,
},
["Invocation de la taupe mécanique"] = {
265404,
},
["Ecorce des marcheurs"] = {
47530,
},
["Extraire la puissance"] = {
47542,
},
["Dispersion"] = {
373016,
397275,
397276,
397278,
},
["Briserune de Gavrock"] = {
47604,
},
["Inoculation des animaux sauvages"] = {
47627,
},
["Talisman de contrôle des lignes telluriques"] = {
47634,
},
["Endurance renforcée"] = {
47672,
},
["Frapper le gong"] = {
47701,
},
["Union impie"] = {
47702,
},
["Prise de givre"] = {
47722,
},
["Puits de gravité"] = {
89496,
},
["Lancer les dés"] = {
47770,
},
["Un coup de dés"] = {
47776,
95214,
},
["Souffler de la neige"] = {
47778,
},
["Invocation d'un golem de guerre"] = {
47794,
},
["Rage monumentale"] = {
47806,
},
["Focalisation des soins"] = {
47807,
},
["Vitesse supérieure"] = {
47898,
74256,
},
["Super santé"] = {
47900,
},
["Vitalité rohart"] = {
47901,
},
["Huile de mana exceptionnelle"] = {
47904,
},
["Invocation d'un golem de guerre chargé"] = {
47910,
},
["Appeler le déchiqueteur de Xink"] = {
47919,
},
["Détruire la batterie"] = {
47935,
},
["Sang de Loguhn"] = {
47970,
},
["Balai magique"] = {
47977,
},
["Ouvrir la cage de Dun Argol"] = {
47978,
},
["Cristal d'harmonisation aux lignes telluriques"] = {
48021,
},
["Monture du Cavalier sans tête"] = {
48025,
},
["Elekk de guerre noir"] = {
48027,
},
["Invocation de la vierge bierrière"] = {
48041,
68270,
101286,
178422,
286577,
},
["Invocation de la vierge bierrière noire"] = {
48042,
68271,
101285,
286542,
},
["Utiliser l'appareil photographique"] = {
48046,
},
["Imprégner l'offrande"] = {
48052,
},
["Placer l'offrande"] = {
50564,
121172,
},
["Summon Offering Bunny"] = {
48061,
},
["Déguisement de surveillant Rune-de-fer"] = {
48064,
},
["Parchemin de rappel"] = {
48129,
60320,
60321,
},
["Bénédiction de la Lumière"] = {
220058,
},
["Flacon de flétrissure"] = {
48188,
},
["Mesure de l'énergie"] = {
48218,
},
["Suite de Voleurs"] = {
48221,
48234,
48235,
},
["Suite d'Epées"] = {
48239,
48240,
48242,
48244,
},
["Prototype d'aiguille neurale"] = {
48252,
},
["Avancée de la mort"] = {
441751,
441752,
},
["Caisse de rats"] = {
48268,
},
["Cravache de l'Assaut"] = {
48290,
},
["Invocation de Grom'thar le Portefoudre"] = {
48328,
},
["Singeries !"] = {
48332,
},
["Bombes de poliorcète"] = {
48345,
},
["Vessie respiratoire de Tua'kea"] = {
48359,
},
["Appel d'un griffon de Garde-Hiver"] = {
48388,
},
["Carotte et bâton"] = {
48401,
},
["Esprit de Compétition"] = {
48406,
},
["Essence de compétition"] = {
48408,
},
["Termites de la famille Levine"] = {
48427,
},
["Eau brûlante de l'apothicaire"] = {
48455,
},
["Torche verdoyante"] = {
48481,
},
["Cendres de Vordrassil"] = {
48549,
},
["Fer à marquer du grand exécuteur"] = {
48603,
},
["Suralimenter"] = {
446764,
},
["Collecte de minerai étrange"] = {
48625,
},
["Miroir magique de la banshee"] = {
48679,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Imprégnation de puissance"] = {
300968,
},
["Garde de destruction"] = {
48711,
},
["Bâtonnet de contrainte"] = {
48712,
},
["Laisse en corde pour mascotte"] = {
48722,
},
["Robot-chercheur de Quatreflash"] = {
48731,
},
["Sauveteur aileron-d'hiver"] = {
48739,
},
["Bombe de la mine de Garde-Hiver"] = {
48741,
},
["Flamme de Neltharion"] = {
48790,
},
["Lancer le filet"] = {
48794,
66474,
77682,
},
["Injecteur de soins runique"] = {
48807,
67489,
},
["Rénovation du tirailleur"] = {
48812,
},
["Crédit de mort"] = {
319926,
},
["Rénovation de l'infanterie"] = {
48845,
},
["Fureur farouche"] = {
48848,
},
["Pureté guérisseuse"] = {
48855,
},
["Aura des oubliés"] = {
48864,
},
["Grâce parfumée"] = {
48865,
},
["Chanson d'Orik"] = {
48866,
},
["Agitation affolée"] = {
48867,
},
["Rapidité du mande-ciel"] = {
48868,
48874,
},
["Bonbon à la cannelle pyrotechnique"] = {
48889,
},
["B.I.G.B.A.N.G."] = {
48890,
},
["Bonbon à la menthe verte apaisant"] = {
48891,
},
["Gangrecaramel mou"] = {
48892,
},
["Zhévra rapide"] = {
48954,
49322,
},
["Appel du Portebrune"] = {
140453,
},
["Brûler le cadavre"] = {
48974,
58515,
85555,
136711,
},
["Sourire étincelant"] = {
49007,
},
["Expérience hors du corps"] = {
49097,
},
["Fléchette tranquillisante"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Instabilité perpétuelle"] = {
49163,
},
["Drake du Néant vengeur"] = {
49193,
},
["Création d'air éternel"] = {
49234,
},
["Création de feu éternel"] = {
49244,
},
["Création d'eau éternelle"] = {
49245,
},
["Création d'ombre éternelle"] = {
49246,
},
["Création de vie éternelle"] = {
49247,
},
["Création de terre éternelle"] = {
49248,
},
["Suspendre la carotte sauvage"] = {
49266,
},
["Effrayer un mustang des hautes-terres"] = {
49319,
},
["Appel d'un drake émeraude"] = {
49345,
},
["Planter le gland de rubis"] = {
49349,
},
["Commande du Cogn’Baff de course"] = {
49352,
},
["Kodo de monte de la fête des Brasseurs"] = {
49378,
},
["Grand kodo de la fête des Brasseurs"] = {
49379,
},
["Appel d'un drake ambre"] = {
49461,
},
["Appel d'un drake rubis"] = {
49462,
},
["Dégrisement"] = {
177784,
},
["Yeux d'aigle"] = {
49546,
},
["Mues de serre-du-ciel"] = {
49566,
},
["Poigne de la mort"] = {
361126,
397224,
397225,
397226,
},
["Graines de courroux naturel"] = {
49587,
},
["Fumigène du brave"] = {
49625,
},
["Fumigène du sergent"] = {
49634,
},
["Rênes de griffon de l'Assaut"] = {
49642,
},
["Chaussures habillées"] = {
49677,
},
["Mixture expérimentale"] = {
49736,
},
["Grenade autopropulsée gobeline"] = {
49761,
},
["Vision de Zelig"] = {
49817,
},
["Utilisation de la télécommande de Navrebière"] = {
49844,
},
["Fusées d'appoint"] = {
73077,
77814,
},
["Sablier de l'éternité"] = {
49890,
60808,
},
["Marchand-d'âme éthérien"] = {
49964,
},
["Serment de sang"] = {
50141,
},
["Lunettes de soleil fantaisie"] = {
50009,
},
["Lâcher la momie"] = {
50032,
},
["Invocation de soldats de citrouille"] = {
50070,
177944,
},
["Bâtonnet d'éveil"] = {
50165,
},
["Sang de worg"] = {
50166,
},
["Sac de botanique de Mycah"] = {
50194,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Voie d'Illidan"] = {
50247,
},
["Prise de sang"] = {
50251,
},
["Doigts agiles"] = {
50261,
},
["Rapidité du marin"] = {
50263,
},
["Lancer la relique"] = {
50282,
},
["Invocation de la boule disco"] = {
50317,
},
["Contrôle de harpon vrykul"] = {
50331,
},
["Assembler les schémas du golem"] = {
50342,
},
["Liqueur éthérienne"] = {
50369,
},
["Essence de l'Ethereum diluée"] = {
50425,
},
["Appel d'un vainqueur du Repos du ver"] = {
50426,
},
["Lien d'élémentaire d'eau"] = {
50427,
},
["Zone anti-magie"] = {
361629,
397306,
397307,
397308,
},
["Nourrir"] = {
255363,
280093,
359936,
367764,
377990,
},
["Sphère d'essence éthérienne"] = {
50477,
},
["Éclat de glace"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Amarre vers le plan de l'Eau"] = {
50632,
},
["Veste d'Haliscan"] = {
50644,
},
["Culotte d'Haliscan"] = {
50647,
},
["Ranimer"] = {
50662,
},
["Mojo modifié"] = {
50706,
},
["Écraser la pomme"] = {
50749,
},
["Rune-destin d'énergie primale"] = {
50781,
},
["Huile de foie de Murloc"] = {
50809,
},
["Furoncle sanglant"] = {
229102,
},
["Rat de Zul'Drak"] = {
50894,
},
["Armure de jambe du jormungar"] = {
50901,
},
["Armure de jambe nérubienne"] = {
50902,
},
["Armure de jambe en écailles de wyrm"] = {
50913,
},
["Protection bestiale"] = {
50929,
},
["Armure de jambe givrepeau"] = {
60581,
},
["Armure de jambe en écailles de glace"] = {
60582,
},
["Sac de voyage de trappeur"] = {
50970,
},
["Sac de mineur colossal"] = {
50971,
},
["Chapeau grisonnant"] = {
55248,
},
["Coiffe du Nord"] = {
55247,
},
["Chapeau confortable en raton-laveur"] = {
55246,
},
["Le Tireur d'élite robuste"] = {
55245,
},
["Poing-doux apeuré"] = {
50979,
},
["Casse-pattes de Sulfuron"] = {
50986,
},
["Matière noire"] = {
65025,
},
["Mouture"] = {
210219,
295356,
},
["Navre-bière"] = {
51010,
},
["Lancer un ingrédient"] = {
1276072,
},
["Possession du topinambour"] = {
51047,
},
["Possession de l'œuf d'aigle mariné"] = {
51056,
},
["Possession du guano moucheté"] = {
51058,
},
["Possession de l'aile de chauve-souris desséchée"] = {
51060,
},
["Possession de cidre cathartique ravigoté"] = {
51063,
},
["Possession de dent de gargouille pilée"] = {
51065,
},
["Possession de l'asticot fangeux"] = {
51068,
},
["Possession de l'œuf d'araignée épineuse"] = {
51070,
},
["Barrage d’ombre"] = {
395758,
397673,
397675,
397677,
},
["Possession de la tête de hareng chevelu"] = {
51075,
},
["Possession de sueur putride de pirate"] = {
51078,
},
["Possession d'eau en bouteille de la Couronne de glace"] = {
51080,
},
["Possession des ailes de guêpe"] = {
51082,
},
["Possession du mojo prismatique"] = {
51084,
},
["Possession de la griffe de raptor"] = {
51086,
},
["Possession de l'ambregraine"] = {
51088,
},
["Possession de la glace ardente"] = {
51090,
},
["Possession de la griffe de dragon réduite"] = {
51092,
},
["Possession du mucus de serpent glacé"] = {
51094,
},
["Possession de la morve de cochon cristallisée"] = {
51096,
},
["Possession des cristaux de basilic écrasés"] = {
51098,
},
["Possession de Trollemort"] = {
51101,
},
["Possession de l'ichor givré d'araignée"] = {
51104,
},
["Invocation de l'esprit coyote"] = {
51149,
},
["Placer les cristaux des Confins-du-Ciel"] = {
51151,
},
["Lance-écheveau enchevêtré"] = {
51165,
},
["Invocation de Goregek le chasseur de pins-hirsutes"] = {
51186,
},
["Invocation de Dajik le Chasse-guêpe"] = {
51188,
},
["Invocation de Zepik le chasseur de gorloc"] = {
51189,
},
["Invocation de Lafoo"] = {
51190,
},
["Invocation de Jaloot"] = {
51191,
},
["Invocation de Moudel"] = {
51192,
},
["Utiliser l'encens de Soo-fiett"] = {
51210,
},
["Placer la bannière"] = {
51247,
156222,
},
["Incinérer le cadavre"] = {
51276,
},
["Déguisement en fougères des sables"] = {
51319,
},
["Tir à la carabine RJR"] = {
51330,
},
["Creuser à la recherche de trésors"] = {
51333,
},
["Massue de la KapitalRisk !"] = {
51346,
51352,
},
["Massue de la KapitalRisk"] = {
51349,
51359,
},
["Lanceur de harpon"] = {
51355,
},
["Luge"] = {
51358,
},
["Lancer de grenade"] = {
51381,
},
["Clé rituelle en cristal"] = {
51404,
},
["Grand ours de bataille"] = {
51412,
},
["Aura de Souffle venimeux"] = {
51414,
},
["Orage"] = {
372532,
397265,
397266,
397267,
},
["E.N.G.I.N. festif"] = {
51510,
},
["Jambières arctiques sombres"] = {
51569,
},
["Plastron arctique sombre"] = {
51570,
},
["Taunt Flag Targeting"] = {
51640,
},
["Passer le harnais"] = {
51659,
},
["Frai du Néant"] = {
51716,
},
["Orner la lame runique"] = {
51737,
51769,
},
["Décharge statique"] = {
245745,
},
["Ame égarée"] = {
333801,
},
["Croissance cristalline"] = {
196783,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Typhon"] = {
91341,
144205,
371793,
},
["Gardien de Freya"] = {
51845,
},
["Chauve-souricette vampirique"] = {
51851,
},
["Donner un coup de pied à Nass"] = {
51866,
},
["Moustache de Har'koa"] = {
51895,
},
["Chance sombrefer"] = {
51952,
},
["Pipe à herbe sombrefer"] = {
51953,
},
["Houblonné"] = {
51954,
},
["Poivrot redoutable"] = {
51955,
},
["Appel de la Gardienne de vie"] = {
51957,
},
["Téléportation : Zul'Farrak"] = {
51958,
},
["Filet à poulet"] = {
51959,
},
["Proposer du punch de la jungle"] = {
51962,
},
["Encens du tourmenteur"] = {
51964,
},
["Déguisement du Fléau"] = {
51966,
},
["Gelée de jormungar"] = {
51978,
},
["Yeux long-voyants"] = {
51985,
},
["Mutagène éthérien"] = {
52009,
},
["Invocation du bol"] = {
52023,
},
["Kill Credit"] = {
156630,
228175,
314808,
331854,
345728,
369381,
369383,
372732,
},
["L'appel de l'Etymidian"] = {
52066,
},
["Couteau d'Ahunae"] = {
52090,
},
["Œil de Sombrelune"] = {
132789,
},
["Filet à chauve-souris"] = {
52151,
},
["Célèbre chapeau de don Carlos"] = {
52172,
},
["Déchiffrage"] = {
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
451741,
},
["Diluer le chaudron de chancre"] = {
52227,
},
["Badine maléficieuse de Quetz'lun"] = {
52251,
},
["Canalisation de charme"] = {
52252,
52389,
52487,
53102,
},
["Invocation de Kartak"] = {
52276,
},
["Prendre un échantillon de glaire"] = {
52308,
},
["Placer les charges"] = {
52315,
},
["Invocation de Soo-palonion"] = {
52333,
},
["Rituel de Quetz'lun"] = {
52366,
},
["Placer la charge d'hydroglycérine"] = {
52410,
},
["Porte de l'hydroglycérine"] = {
52418,
66271,
},
["Déviation"] = {
52420,
},
["Don du moissonneur"] = {
52481,
},
["Médaillon de Mam'toth"] = {
52596,
},
["Frigy"] = {
52615,
170225,
170293,
},
["Destructeur de maléfice tiki"] = {
52655,
},
["Epée de Yara"] = {
52668,
},
["Cérémonie du derviche tiki"] = {
52669,
},
["Tiki de Drek'Maz"] = {
52673,
},
["Incantation magique de Tiri"] = {
52674,
},
["Aura de sceptre du téléporteur"] = {
52678,
},
["Cuvée spéciale de Noth"] = {
52697,
},
["Chargé de foudre"] = {
202887,
},
["Brassards des âmes entravées"] = {
52733,
},
["Teinture du sombre réparateur"] = {
52741,
},
["Coup persuasif"] = {
52781,
},
["Clé du seigneur de guerre Zol'Maz"] = {
52815,
},
["Victoire"] = {
96908,
97121,
},
["Chant du Vent et de l'Eau"] = {
52892,
},
["Chant de purification"] = {
52941,
},
["Convocation du prophète d'Akali"] = {
52956,
},
["Recueillir de l'eau de Solegrâce"] = {
52963,
},
["Création du sang du cœur de Solegrâce"] = {
52967,
},
["Tremper dans le sang l'épée de Rejek"] = {
52992,
},
["Drapeau de duel"] = {
1269623,
},
["Corne de fécondité"] = {
53020,
},
["Parachute de croisé"] = {
53031,
},
["Didjeridou de contemplation"] = {
53038,
},
["Kungaloosh"] = {
53056,
},
["Cachette"] = {
53061,
},
["Bombe à clous"] = {
53075,
},
["Piège volatil"] = {
53079,
},
["Piège d'enracinement"] = {
53078,
},
["Mini Tyraël"] = {
53082,
},
["Lancer les explosifs de la KapitalRisk"] = {
53145,
},
["Possession de la bave de goule"] = {
53146,
},
["Possession des tripes d'abomination"] = {
53147,
},
["Possession du cristal chancreux"] = {
53149,
},
["Appel des Couvegivres"] = {
53173,
},
["Apocalypse"] = {
202618,
214839,
},
["Grenade en saronite"] = {
54466,
},
["Leurre explosif"] = {
54359,
},
["Cristal de la poigne gelée"] = {
53279,
},
["Cristal de la tempête violente"] = {
53286,
},
["Cristal de l'énergie instable"] = {
53287,
},
["Crâne fantomatique"] = {
53316,
},
["Lancer l'appât à loup"] = {
53326,
},
["Puissance des Frénécœurs"] = {
53355,
},
["Pouvoir des Tout-puissants"] = {
53371,
},
["Tonnebière raide"] = {
53373,
},
["Préparation de la puissance secrète des Frénécœurs"] = {
53392,
},
["Energiser le cristal poli"] = {
53416,
},
["Eventreur en arcanite"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Élixir de courroux"] = {
53746,
},
["Élixir de polyvalence"] = {
53747,
},
["Force puissante"] = {
53748,
74254,
},
["Élixir de gourou"] = {
53749,
},
["Potion de l'alchimiste dément"] = {
53750,
},
["Élixir de robustesse puissante"] = {
53751,
},
["Flacon de résistance inférieur"] = {
53752,
},
["Léthargie cauchemardesque"] = {
53753,
},
["Flacon du wyrm de givre"] = {
53755,
},
["Flacon de sang de pierre"] = {
53758,
},
["Flacon de la rage infinie"] = {
53760,
},
["Indestructible"] = {
53762,
},
["Huile de pygmée"] = {
53808,
},
["Rubis écarlate soutenu"] = {
53830,
},
["Cristal soleil mystique"] = {
53857,
},
["Cristal ombreux mystérieux"] = {
53865,
},
["Cristal ombreux du défenseur"] = {
53869,
},
["Enorme citrine resplendissante"] = {
53875,
},
["Enorme citrine mortelle"] = {
53877,
},
["Enorme citrine transparente"] = {
53879,
},
["Enorme citrine obstinée"] = {
53884,
},
["Enorme citrine téméraire"] = {
53885,
},
["Jade sombre leste"] = {
53917,
},
["Jade sombre stable"] = {
53919,
},
["Cristal ombreux purifié"] = {
53921,
},
["Jade sombre trouble"] = {
53924,
},
["Jade sombre radieux"] = {
53932,
},
["Jade sombre brisé"] = {
53933,
},
["Potion de protection contre les Arcanes puissante"] = {
53936,
},
["Potion de protection contre le Givre puissante"] = {
53937,
},
["Potion de protection contre l'Ombre puissante"] = {
53938,
},
["Potion de protection contre le Feu puissante"] = {
53939,
},
["Potion de protection contre la Nature puissante"] = {
53942,
},
["Calcédoine orageuse"] = {
53943,
},
["Rubis écarlate délicat"] = {
53945,
},
["Rubis écarlate brillant"] = {
53946,
},
["Halo de l'automne subtil"] = {
53948,
},
["Rubis écarlate miroitant"] = {
53949,
},
["Rubis écarlate précis"] = {
53951,
},
["Saphir céleste solide"] = {
53952,
},
["Saphir céleste étincelant"] = {
53954,
},
["Saphir céleste orageux"] = {
53955,
},
["Halo de l'automne lisse"] = {
53957,
},
["Saphir céleste rigide"] = {
53958,
},
["Halo de l'automne mystique"] = {
53960,
},
["Halo de l'automne rapide"] = {
53961,
},
["Opale crépusculaire souveraine"] = {
53962,
},
["Opale crépusculaire changeante"] = {
53963,
},
["Opale crépusculaire intemporelle"] = {
53965,
},
["Opale crépusculaire purifiée"] = {
53966,
},
["Opale crépusculaire mystérieuse"] = {
53968,
},
["Opale crépusculaire de défenseur"] = {
53972,
},
["Opale crépusculaire de gardien"] = {
53974,
},
["Topaze monarchique intaillée"] = {
53975,
},
["Opale crépusculaire gravée"] = {
53976,
},
["Topaze monarchique de champion"] = {
53977,
},
["Topaze monarchique resplendissante"] = {
53978,
},
["Topaze monarchique mortelle"] = {
53988,
},
["Opale crépusculaire luisante"] = {
53980,
},
["Topaze monarchique transparente"] = {
53981,
},
["Topaze monarchique toute-puissante"] = {
53984,
},
["Opale crépusculaire voilée"] = {
53985,
},
["Topaze monarchique obstinée"] = {
53986,
},
["Topaze monarchique téméraire"] = {
53987,
},
["Topaze monarchique adroite"] = {
53991,
},
["Topaze monarchique infrangible"] = {
53993,
},
["Opale crépusculaire fiable"] = {
53994,
},
["Emeraude forestière dentelée"] = {
53996,
},
["Emeraude forestière leste"] = {
53997,
},
["Emeraude forestière régalienne"] = {
53998,
},
["Emeraude forestière stable"] = {
54000,
},
["Emeraude forestière énergique"] = {
54001,
},
["Emeraude forestière brumeuse"] = {
54003,
},
["Emeraude forestière trouble"] = {
54005,
},
["Emeraude forestière foudroyante"] = {
54009,
},
["Emeraude forestière énergisée"] = {
54011,
},
["Emeraude forestière radieuse"] = {
54012,
},
["Emeraude forestière brisée"] = {
54014,
},
["Topaze monarchique féroce"] = {
54019,
},
["Topaze monarchique résolue"] = {
54023,
},
["Allumage des lampes"] = {
60535,
},
["Trousse de tueur de monstre"] = {
54092,
},
["Rob-fusée mécanique"] = {
54187,
},
["Siphon à sang-de-vie"] = {
54191,
},
["Vol par temps froid"] = {
54197,
},
["Flacon de pur mojo"] = {
54212,
},
["Rafale d'eau"] = {
77571,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Invocation d'une matriarche ours de guerre"] = {
54301,
56345,
},
["Invocation d'un chevalier d'argent"] = {
54308,
},
["Bannière de l'Aube d'argent"] = {
54329,
},
["Pierre du Fléau"] = {
54403,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Armure inférieure"] = {
54497,
},
["Voile de ténèbres"] = {
220110,
},
["Mine améliorée"] = {
54536,
},
["Ouverture d'une malle de l'Assaut écarlate"] = {
54544,
},
["Lancer le T.E.M.O.R."] = {
54577,
},
["Explosifs instables"] = {
54584,
},
["Commissaire-priseur à vapeur"] = {
54614,
},
["Déverrouillage de la prison d'âme"] = {
54669,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Pistage des machines"] = {
229533,
},
["Vigilance sonore"] = {
54707,
},
["FAC-TEUR"] = {
54710,
},
["Robot-ferrailleur"] = {
54711,
},
["Palefroi ailé de la Lame d'ébène"] = {
54729,
},
["Générateur de P.E.M."] = {
54736,
},
["Etoile de lumière"] = {
54738,
},
["Ours polaire blanc"] = {
54753,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Bouclier sonore"] = {
54808,
},
["Esprit purifié"] = {
54838,
},
["Condensateur de tonnerre"] = {
54841,
},
["Bésicles à rayons-X"] = {
54844,
},
["Nitro-survolteurs"] = {
55016,
},
["Marque de l’épaulard"] = {
54872,
},
["Combinaison mécanique ZX-5103"] = {
54903,
},
["Harpon hyldnir"] = {
54933,
},
["Bombe toquante"] = {
175631,
},
["Batterie de téléporteur"] = {
54963,
},
["Invoquer et chevaucher un molosse de givre"] = {
54964,
},
["Epaulières en cobalt renforcé"] = {
54978,
},
["Heaume en cobalt renforcé"] = {
54979,
},
["Cuissards en cobalt renforcé"] = {
54980,
},
["Plastron en cobalt renforcé"] = {
54981,
},
["Doublure en toile flexible"] = {
55002,
},
["Extincteur"] = {
55037,
},
["Entrer en contact avec Brann"] = {
61122,
},
["Générateur d'éclairs gnome"] = {
55039,
},
["M. Glagla"] = {
55068,
},
["Lunette solaire"] = {
55076,
},
["Déverrouiller la chaîne"] = {
55083,
103878,
103879,
103880,
},
["Destrier lumineux"] = {
55115,
},
["Lunette crève-cœur"] = {
55135,
},
["Récupération des données"] = {
55161,
},
["Combiner les fragments de disque"] = {
55165,
},
["Disque chargé"] = {
55197,
},
["Avalanche"] = {
74197,
},
["Boire du vin"] = {
55296,
},
["Lentille de focalisation en jade sombre"] = {
55346,
},
["Absorption de la puissance"] = {
299104,
},
["Invocation de Stefan"] = {
55368,
},
["Diamant flambeciel protégé"] = {
55384,
},
["Diamant flambeciel infatigable"] = {
55386,
},
["Diamant flambeciel lugubre"] = {
55387,
},
["Diamant flambeciel impassible"] = {
55388,
},
["Diamant flambeciel chaotique"] = {
55389,
},
["Diamant flambeciel de destruction"] = {
55390,
},
["Diamant flambeciel brasillé"] = {
55392,
},
["Diamant flambeciel énigmatique"] = {
55393,
},
["Diamant flambeciel de rapidité"] = {
55394,
},
["Diamant flambeciel foudroyant"] = {
55395,
},
["Diamant siègeterre de perspicacité"] = {
55396,
},
["Diamant siègeterre tonifiant"] = {
55397,
},
["Diamant siègeterre éternel"] = {
55398,
},
["Diamant siègeterre de puissance"] = {
55399,
},
["Diamant siègeterre implacable"] = {
55400,
},
["Diamant siègeterre austère"] = {
55401,
},
["Diamant siègeterre persistant"] = {
55402,
},
["Diamant siègeterre incisif"] = {
55403,
},
["Diamant siègeterre vivifiant"] = {
55404,
},
["Diamant siègeterre flambant"] = {
55405,
},
["Diamant flambeciel revitalisant"] = {
55407,
},
["Feu d'artifice de Dalaran"] = {
55420,
},
["Invocation d'une fleur"] = {
61818,
},
["Appel de la terre"] = {
299393,
},
["Placer le paquet d'explosifs"] = {
55522,
},
["Faire sauter le verrou de Gymer"] = {
55525,
},
["Mécabécane"] = {
55531,
60866,
433865,
},
["Filet en tisse-givre"] = {
55536,
},
["Toilettage"] = {
55592,
},
["Fil ensorcelé rayonnant"] = {
55630,
},
["Fil ensorcelé brillant"] = {
55631,
56009,
},
["Fil ensorcelé azur"] = {
55632,
},
["Fil ensorcelé saphir"] = {
55634,
56011,
},
["Boucle de ceinture éternelle"] = {
55655,
},
["Extraire de la terre enchantée"] = {
55705,
},
["Tir gelé"] = {
55735,
},
["Fureur d'argent"] = {
55747,
},
["Frappe glaciale"] = {
55755,
},
["Vol de mammouth"] = {
395425,
},
["Cataplasme tellurique"] = {
55797,
},
["Dragonne en titane"] = {
55836,
},
["Vortex"] = {
398870,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Rendre les derniers honneurs"] = {
55983,
},
["Chemise de bûcheron rouge"] = {
55993,
},
["Chemise de bûcheron bleue"] = {
55994,
},
["Chemise de bûcheron jaune"] = {
55995,
},
["Chemise de bûcheron verte"] = {
55996,
},
["Chemise de travailleur rouge"] = {
55997,
},
["Chemise de travailleur bleue"] = {
55998,
},
["Chemise de travailleur rustique"] = {
55999,
},
["Chemise de travailleur verte"] = {
56000,
},
["Voile lunaire"] = {
56001,
},
["Tisse-ébène"] = {
56002,
},
["Tisse-sort"] = {
56003,
},
["Sac abyssal"] = {
56004,
},
["Sac glaciaire"] = {
56005,
},
["Sac mystérieux"] = {
56006,
},
["Sac en tisse-givre"] = {
56007,
},
["Cape aérienne"] = {
56016,
},
["Cape de Froidemort"] = {
56017,
},
["Chapeau de catastrophe hivernale"] = {
56018,
},
["Bottes en glacéclat soyeux"] = {
56019,
},
["Pantalon Givrelune"] = {
56021,
},
["Mitaines bénies par la Lumière"] = {
56022,
},
["Mules de l'aurore"] = {
56023,
},
["Robe lunaire"] = {
56024,
},
["Gants lunaires"] = {
56025,
},
["Robe en tisse-ébène"] = {
56026,
},
["Gants en tisse-ébène"] = {
56027,
},
["Robe en tisse-sort"] = {
56028,
},
["Gants en tisse-sort"] = {
56029,
},
["Bâton de discipline"] = {
56033,
},
["Eau cristallisée"] = {
56040,
},
["Terre cristallisée"] = {
56041,
},
["Feu cristallisé"] = {
56042,
},
["Vie cristallisée"] = {
56043,
},
["Ombre cristallisée"] = {
56044,
},
["Air cristallisé"] = {
56045,
},
["Œil de dragon soutenu"] = {
56049,
},
["Œil de dragon délicat"] = {
56052,
},
["Œil de dragon brillant"] = {
56053,
},
["Œil de dragon subtil"] = {
56055,
},
["Œil de dragon miroitant"] = {
56056,
},
["Œil de dragon mystique"] = {
56079,
},
["Œil de dragon précis"] = {
56081,
},
["Œil de dragon rapide"] = {
56083,
},
["Œil de dragon rigide"] = {
56084,
},
["Œil de dragon lisse"] = {
56085,
},
["Œil de dragon solide"] = {
56086,
},
["Œil de dragon étincelant"] = {
56087,
},
["Œil de dragon orageux"] = {
56088,
},
["Lièvre de rubis"] = {
56121,
},
["Ale - Drink Tracker"] = {
56128,
},
["Serpent crépusculaire"] = {
56184,
},
["Chouette de saphir"] = {
56186,
},
["Sanglier d'émeraude"] = {
56188,
},
["Faire sonner le cor de guerre"] = {
56189,
},
["Lentille de focalisation en cristal ombreux"] = {
56190,
},
["Lentille de focalisation en jade ombreuse"] = {
56191,
},
["Déverrouillage de la cage de Jotunheim"] = {
56192,
},
["Récupération de cadavre"] = {
56227,
},
["Gâteau d'anniversaire au chocolat"] = {
56245,
},
["Délicieux gâteau"] = {
56255,
},
["Grande tarte aux baies"] = {
56261,
},
["Bombe de Rochecombe"] = {
56275,
},
["Lire la déclaration"] = {
56278,
},
["Gangregarde"] = {
56285,
},
["Invocation d'un worg éthérien"] = {
56313,
},
["Bombe en saronite"] = {
56350,
},
["Pointe de bouclier en titane"] = {
56353,
},
["Nourrir un aigle foudrecrête"] = {
56393,
},
["Injecteur de mana runique"] = {
56403,
67490,
},
["Le serment des Terrestres"] = {
56409,
},
["Foi aveugle"] = {
355893,
364828,
},
["Marteau des tempêtes"] = {
56448,
},
["Bombe à fragmentation en cobalt"] = {
67769,
},
["Charge thermique globale de sapeur"] = {
56488,
},
["Bague d'impact en titane"] = {
56496,
},
["Anneau garde-terre en titane"] = {
56497,
},
["Anneau des horions en titane"] = {
56498,
},
["Sautoir d'impact en titane"] = {
56499,
},
["Collier garde-terre en titane"] = {
56500,
},
["Collier des horions en titane"] = {
56501,
},
["Activation de la banque de données mobile"] = {
56510,
},
["Découper un flanchet d'ours"] = {
56562,
},
["Appâter Jorcuttar"] = {
56573,
},
["Œufs de poule sauvage"] = {
56576,
},
["Métamorphose : Bestiole"] = {
56599,
},
["Lance de Hodir"] = {
56671,
},
["Champion d'argent"] = {
57819,
},
["Dent d'Arngrim"] = {
56727,
},
["Boire de l'alcool"] = {
91292,
},
["Planter le totem du chef"] = {
56765,
},
["Poser les œufs volés"] = {
56788,
},
["Trombe"] = {
452221,
},
["Devenir Sabot-Tempête"] = {
56863,
},
["Cor de fureur élémentaire"] = {
56893,
},
["Invocation de la diseuse de bonne aventure de la foire de Sombrelune"] = {
56894,
},
["Suite de Seigneurs"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Cor de l’hiver"] = {
224678,
},
["Carte de Sombrelune : Grandeur"] = {
57345,
},
["Porte un LG-AG"] = {
57348,
},
["Barrière illusoire"] = {
57350,
},
["Berserker !"] = {
57351,
},
["Carte de Sombrelune : Mort"] = {
57352,
},
["Bonus à l'expérience Héritage +10%"] = {
57353,
},
["Mines"] = {
57375,
},
["Porte des mines gonflables"] = {
57378,
},
["Bouchée de bestiole"] = {
57388,
},
["Festin de poisson"] = {
57423,
57426,
},
["Hareng frit piquant"] = {
57433,
},
["Steak de ver rhinolicieux"] = {
57434,
},
["Bouchées de bestiole"] = {
57435,
},
["Rhinocéros sain"] = {
57436,
},
["Lutjan extrême"] = {
57437,
},
["Steak de worg noirci"] = {
57438,
},
["Steak de seiche"] = {
57439,
},
["Friandises de mammouth épicées"] = {
57440,
},
["Aileron-de-dragon noirci"] = {
57441,
},
["Filet d'aileron-de-dragon"] = {
57442,
},
["En-cas du pisteur"] = {
57443,
},
["La bombe nue"] = {
57489,
},
["Échapper à Voltarus"] = {
57553,
},
["Bol de pommes de Dalaran"] = {
57653,
},
["Rune-destin d'intention nocive"] = {
57672,
},
["Pain de viande aux champignons infusés"] = {
57686,
},
["Rassasié"] = {
375330,
},
["Rune-destin du pied-léger"] = {
57727,
},
["Plateau de vin et de fromages"] = {
57729,
},
["Panier de hot-dogs à la moutarde"] = {
57760,
},
["Ragoût de légumes"] = {
57768,
},
["Commande de l'activation du cristal"] = {
57804,
},
["Asperger d'eau bénite"] = {
57806,
},
["A un tabard"] = {
57818,
},
["Champion d'ébène"] = {
57820,
},
["Champion du Kirin Tor"] = {
57821,
},
["Champion du Repos du ver"] = {
57822,
},
["Palourde des eaux sombres"] = {
57844,
},
["Bâton du maître invocateur"] = {
57853,
},
["Stature réduite"] = {
58188,
},
["Cor de guerre d'Achérus"] = {
57906,
},
["Tacher l'étoffe"] = {
57908,
},
["Harmoniser le marteau de la connaissance"] = {
57939,
},
["Placer l'orbe du regard de la mort"] = {
57957,
},
["Planter la Bannière bénie"] = {
58013,
},
["Amulette en jade de sang"] = {
58069,
},
["Figurine luminescente en ivoire"] = {
58073,
},
["Broche du soleil pernicieux"] = {
58074,
},
["Figurine complexe en os"] = {
58075,
},
["Relique de l'armure éclatante"] = {
58076,
},
["Bibelot du soleil changeant"] = {
58077,
},
["Fonte des éclats dentelés"] = {
58085,
},
["Superbe collier en calcédoine"] = {
58115,
},
["Calligraphie de grande discipline"] = {
58126,
},
["Calligraphie de la givrelame"] = {
58128,
},
["Calligraphie des rois"] = {
58129,
},
["Anneau de puissance terrestre"] = {
58147,
},
["Anneau des ombres écarlates"] = {
58148,
},
["Bague brûlevent"] = {
58149,
},
["Anneau des larmes nordiques"] = {
58150,
},
["Traqueur agile soumis"] = {
58151,
},
["Le caméléon d’Ursol"] = {
58158,
},
["Palourde jaggale"] = {
58160,
},
["Palourde à large bouche"] = {
58165,
},
["Palourde à coquille épaisse"] = {
58168,
},
["Petite palourde spiralée"] = {
58172,
},
["Vengeance ailée"] = {
58244,
},
["Feu des cieux"] = {
58247,
},
["Loup spectral"] = {
58261,
92232,
},
["Puits des âmes"] = {
58275,
},
["Puissance de la victoire"] = {
58281,
},
["Brune tombeneige"] = {
58441,
},
["Bière ambrée légère"] = {
58442,
},
["Bière brune dent-de-worg"] = {
58444,
},
["Bière drakefeu pimentée"] = {
58454,
},
["Festin gigantesque"] = {
58465,
58527,
},
["Petit festin"] = {
58474,
58528,
},
["Anneau sauvage en titane"] = {
58492,
},
["Punk !"] = {
58493,
},
["Triste"] = {
58496,
},
["Heureux"] = {
58499,
438543,
},
["En colère"] = {
58500,
},
["Flacon de botte en fer"] = {
58501,
},
["Apeuré"] = {
58502,
},
["Bague sauvage en titane"] = {
58507,
},
["Délicieux petit four"] = {
58512,
},
["Mammouth de la semaine dernière"] = {
58521,
},
["Palourdes avariées"] = {
58523,
},
["Hareng hanté"] = {
58525,
},
["Cadavre de guetteur"] = {
58539,
},
["Honorable"] = {
170493,
},
["Drake du Néant brutal"] = {
58615,
},
["Torche d'Olakin"] = {
58641,
},
["Geist"] = {
58707,
},
["Immonde ménagerie"] = {
58723,
},
["Vraiment génial"] = {
58783,
},
["Réanimer le croisé Olakin"] = {
58856,
},
["Larmes d'angoisse"] = {
58901,
},
["Anneau garde-givre en titane"] = {
58954,
},
["Grand ours du Blizzard"] = {
58983,
},
["Invocation d'un leurre"] = {
59036,
},
["Élixir de courroux cassé"] = {
59042,
},
["Dans la nuit noire"] = {
59043,
},
["Élixir de puissance des sorts cassé"] = {
59066,
},
["Élixir Brouillecaboche cassé"] = {
59070,
},
["Ragoutoutou"] = {
59090,
},
["Chanceux"] = {
59125,
389402,
},
["+1000 à la compétence de pêche"] = {
59188,
},
["Majestueux"] = {
59191,
},
["Rusé"] = {
59202,
},
["Rat d'égout géant"] = {
59250,
},
["Contrariété"] = {
59345,
},
["Acte de propriété"] = {
59387,
},
["Récupération de tissu"] = {
59390,
},
["Passe-partout en titane"] = {
59403,
},
["Passe-partout en cobalt"] = {
59404,
},
["Invocation d'une abomination réanimée"] = {
59565,
},
["Drake azur"] = {
59567,
},
["Drake bleu"] = {
59568,
},
["Drake bronze"] = {
59569,
246836,
},
["Drake rouge"] = {
59570,
},
["Drake du Crépuscule"] = {
59571,
},
["Ours polaire noir"] = {
59572,
},
["Ours polaire brun"] = {
59573,
},
["Fusée antiaérienne"] = {
459838,
},
["Magie noire"] = {
59625,
},
["Élixir des Entrailles"] = {
59640,
},
["Création de fluide spinal pustuleux"] = {
59648,
},
["Drake noir"] = {
59650,
},
["Neutraliser la peste"] = {
59655,
},
["Vaillance d'argent"] = {
59657,
},
["Héroïsme d'argent"] = {
59658,
},
["+13 à la compétence de pêche"] = {
59731,
},
["Fureur frénécœur"] = {
59755,
59818,
},
["Figurine de crabe monarchique"] = {
59757,
},
["Calligraphie de triomphe"] = {
59771,
},
["Calligraphie de domination"] = {
59773,
},
["L'oracle roxx"] = {
59776,
},
["Mammouth de guerre noir"] = {
59785,
59788,
},
["Ablutions de l'oracle"] = {
59787,
},
["Mammouth laineux"] = {
59791,
59793,
},
["Mammouth des glaces"] = {
59797,
59799,
},
["Grand mammouth des glaces"] = {
61469,
61470,
},
["Rossée du mâtin"] = {
182395,
},
["Main de justice rapide"] = {
59906,
},
["Œil de la Bête perspicace"] = {
59915,
},
["Construire une barricade"] = {
59925,
},
["Cuir boréen"] = {
59926,
},
["Calligraphie de l'orage"] = {
59927,
},
["Calligraphie de la roche"] = {
59928,
},
["Calligraphie de la hache"] = {
59929,
},
["Calligraphie du pinacle"] = {
59932,
},
["Calligraphie supérieure de la hache"] = {
59934,
},
["Calligraphie supérieure de la roche"] = {
59936,
},
["Calligraphie supérieure de l'orage"] = {
59937,
},
["Calligraphie supérieure du pinacle"] = {
59941,
},
["Suite de Mages"] = {
59953,
59956,
59957,
59958,
59959,
},
["Proto-drake rouge"] = {
59961,
},
["Suite de Démons"] = {
59962,
59964,
59966,
59967,
59968,
},
["Proto-drake noir"] = {
59976,
},
["Proto-drake bleu"] = {
59996,
},
["Proto-drake perdu dans le temps"] = {
60002,
},
["Proto-drake pestiféré"] = {
60021,
},
["Proto-drake pourpre"] = {
60024,
},
["Drake albinos"] = {
60025,
},
["Rune de distorsion"] = {
60036,
},
["Médaille du courage de la Première guerre"] = {
60054,
194625,
},
["Tête dans les nuages"] = {
60060,
},
["Courant du temps"] = {
60061,
},
["L'heure est venue !"] = {
60063,
101292,
127924,
194626,
},
["Tirer avec le MSG-3"] = {
60079,
},
["Tirer avec le fusil à fléchette"] = {
60100,
},
["Épices anciennes"] = {
60106,
},
["Griffon emprunté"] = {
64749,
},
["Ours brun cuirassé"] = {
60114,
60116,
},
["Ours de guerre noir"] = {
60118,
60119,
},
["Épice de bébé"] = {
60122,
},
["Résolu"] = {
60180,
234793,
},
["Sceau du panthéon"] = {
60214,
},
["Talisman de Lavanthor"] = {
60215,
},
["Essence de tulle"] = {
60221,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Suite de Prismes"] = {
60245,
},
["Suite de Nobles"] = {
60255,
},
["Prélèvement d'un échantillon"] = {
60256,
},
["Rune de répulsion"] = {
60258,
},
["Suite du Chaos"] = {
60265,
},
["Suite de Non-mort"] = {
60276,
},
["Code du défenseur"] = {
60286,
},
["Fragment d'incisive"] = {
60299,
},
["Pierre à aiguiser météorique"] = {
60301,
},
["Combiner les essences"] = {
60304,
},
["Cœur d'un dragon"] = {
60305,
},
["Vestige d'Haldor"] = {
60306,
},
["Lancer une masse grouillante"] = {
60310,
},
["Sombre discernement"] = {
60311,
},
["Fureur des cinq vols"] = {
60313,
},
["Chevalière d'Edward l'étrange"] = {
60317,
},
["Marque de Norgannon"] = {
60319,
256827,
},
["Frappes létales"] = {
60341,
},
["Défense puissante"] = {
60343,
},
["Pensées puissantes"] = {
60347,
},
["Bécane de mekgénieur"] = {
60424,
60867,
},
["Acide volatil"] = {
60428,
},
["Le glas sinistre"] = {
60436,
},
["Ombre d'Horreb"] = {
60439,
},
["Insigne de bandit"] = {
60442,
},
["Pile ou face !"] = {
60458,
},
["Tome du phénomène arcanique"] = {
60471,
},
["Braise de forge"] = {
60473,
},
["Marque du prisonnier de guerre"] = {
60480,
},
["Pendule des courants telluriques"] = {
60482,
},
["Représentation de l’Âme des dragons"] = {
60485,
},
["Extrait de pouvoir nécromantique"] = {
60487,
},
["Étreinte de l'araignée"] = {
60490,
},
["Malédiction du mourant"] = {
60493,
},
["Protecteur d'âme"] = {
60510,
},
["Talisman de la divinité trolle"] = {
60517,
},
["Etincelle de vie"] = {
60519,
},
["Talisman ailé"] = {
60521,
},
["Figurine de dragon majestueux"] = {
60524,
},
["Cristaux de glace vivante"] = {
60526,
},
["Flot d'essence"] = {
60527,
},
["Bâtonnet de siphonnage"] = {
60528,
},
["Talisman de prévoyance"] = {
60529,
},
["Âme des morts"] = {
60537,
},
["Toute-puissance supérieure"] = {
60621,
},
["Écraseur"] = {
60668,
},
["Création de la thèse"] = {
60679,
60680,
60681,
},
["Massacre"] = {
60691,
},
["Caractéristiques puissantes"] = {
60692,
},
["Masque d'éviscérateur"] = {
60697,
},
["Protège-épaules d'éviscérateur"] = {
60702,
},
["Corselet d'éviscérateur"] = {
60703,
},
["Manchettes d'éviscérateur"] = {
60704,
},
["Gantelets d'éviscérateur"] = {
60705,
},
["Sangle d'éviscérateur"] = {
60706,
},
["Toute-puissance excellente"] = {
60707,
},
["Garde-jambes d'éviscérateur"] = {
60711,
},
["Bottines d'éviscérateur"] = {
60712,
},
["Puissance des sorts renforcée"] = {
60714,
},
["Protège-front surjeté"] = {
60715,
},
["Spallières surjetées"] = {
60716,
},
["Corselet surjeté"] = {
60718,
},
["Brassards surjetés"] = {
60720,
},
["Protège-mains surjetés"] = {
60721,
},
["Ceinture surjetée"] = {
60723,
},
["Jambières surjetées"] = {
60725,
},
["Bottes surjetées"] = {
60727,
},
["Heaume viveflèche"] = {
60728,
},
["Garde-épaules viveflèche"] = {
60729,
},
["Haubert viveflèche"] = {
60730,
},
["Brassards viveflèche"] = {
60731,
},
["Gantelets viveflèche"] = {
60732,
},
["Ceinture viveflèche"] = {
60734,
},
["Jambières viveflèche"] = {
60735,
},
["Bottes viveflèche"] = {
60737,
},
["Couronne de l'orageux"] = {
60743,
},
["Epaulières de l'orageux"] = {
60746,
},
["Haubert de l'orageux"] = {
60747,
},
["Garde-poignets de l'orageux"] = {
60748,
},
["Poignes de l'orageux"] = {
60749,
},
["Ceinture de l'orageux"] = {
60750,
},
["Garde-jambes de l'orageux"] = {
60751,
},
["Croquenots de l'orageux"] = {
60752,
},
["Garde-jambes mutilateurs de géants"] = {
60754,
},
["Brassards mutilateurs de géants"] = {
60755,
},
["Cuirasse du revenant"] = {
60756,
},
["Bottines du revenant"] = {
60757,
},
["Spallières en tisse-troll"] = {
60758,
},
["Ceinturon en tisse-troll"] = {
60759,
},
["Garde-jambes donneterre"] = {
60760,
},
["Bottes donneterre"] = {
60761,
},
["Puissance des sorts excellente"] = {
60767,
},
["Création des restes d'Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Restes d'Alumeth"] = {
60831,
},
["Gorille mécanobroyeur de poche"] = {
60832,
},
["Bolide fiable en cuivre"] = {
60838,
},
["Lance-roquettes"] = {
273417,
},
["Tapis volant"] = {
61451,
},
["Tapis volant magnifique"] = {
61309,
},
["Fusée brillante"] = {
60983,
},
["Médaillon d'héroïsme"] = {
60986,
},
["Gilet polaire"] = {
60996,
},
["Corde polaire"] = {
60997,
},
["Bottes polaires"] = {
60998,
},
["Corselet glacécaille"] = {
60999,
},
["Ceinture glacécaille"] = {
61000,
},
["Bottes glacécaille"] = {
61002,
},
["Bolide véloce en cuivre"] = {
61021,
},
["Bolide lourd en cuivre"] = {
61022,
},
["Train miniature"] = {
61031,
},
["Meule de vieux dalaran piquant"] = {
61033,
},
["Meule d'emmental de Dalaran"] = {
61035,
},
["Pain frais de Dalaran"] = {
61038,
},
["Bouteille de Dalaran rouge"] = {
61045,
},
["Bouteille de Dalaran blanc"] = {
61047,
},
["Bouteille de Dalaran rouge grand cru"] = {
61050,
},
["Fût de Dalaran blanc"] = {
61052,
},
["Fût de Dalaran rouge"] = {
61053,
},
["Fût de Dalaran rouge grand cru"] = {
61057,
},
["Bouteille de Dalaran rouge épanoui"] = {
61063,
},
["Fût de Dalaran rouge épanoui"] = {
61067,
},
["Capuche de sectateur"] = {
61131,
},
["Eteindre le feu"] = {
78369,
87250,
119443,
161761,
},
["Griffon neigeux cuirassé"] = {
61229,
},
["Coursier du vent bleu cuirassé"] = {
61230,
},
["Potion de soins en intraveineuse"] = {
61247,
},
["Dégâts d’Estropier"] = {
61252,
},
["Réduction du temps de recharge des pièges"] = {
61255,
},
["Mission terminée"] = {
203855,
},
["Balai emprunté"] = {
61289,
},
["Proto-drake vert"] = {
61294,
},
["Ecusson de mérite du Kirin Tor"] = {
61306,
},
["Ecusson de mérite du Repos du ver"] = {
61308,
},
["Ecusson de mérite de la Croisade d’argent"] = {
61311,
},
["Ecusson de mérite de la Lame d’ébène"] = {
61312,
},
["Bière frénécœur"] = {
61340,
},
["Oisillon pique-bœuf"] = {
61348,
},
["Oisillon pique-bœuf blanc"] = {
61349,
},
["Proto-drakonnet"] = {
61350,
},
["Jeune cobra"] = {
61351,
},
["Pingoui"] = {
61357,
},
["Cascade de pétales d'ébène"] = {
61415,
},
["Fonte"] = {
332413,
},
["Mammouth de voyage de la toundra"] = {
61425,
61447,
},
["Esprit infini"] = {
61426,
},
["Vitesse infinie"] = {
61427,
},
["Pouvoir infini"] = {
61428,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Familier du Kirin Tor"] = {
61472,
},
["Grand mammouth de guerre noir"] = {
61465,
61467,
},
["Lunette à réfracteur en diamant taillé"] = {
61468,
},
["Résistance au Givre augmentée : 20"] = {
61477,
},
["Bannière de la Horde"] = {
133801,
},
["Halo lumineux"] = {
61617,
},
["Tentacules"] = {
61618,
},
["Cœur qui saigne"] = {
61620,
},
["Aspect du caméléon"] = {
61648,
},
["Branche en fleurs"] = {
61717,
},
["Lapin du printemps"] = {
61725,
},
["Lapin du Jardin des nobles"] = {
227113,
},
["Création d'un éclat de rêve"] = {
61755,
},
["Dinde dodue"] = {
61773,
},
["Serres faucheuses"] = {
61778,
},
["Plumes de dinde"] = {
61781,
},
["Ruée sur les œufs !"] = {
61810,
},
["Printanisation !"] = {
61815,
},
["Manafrappé !"] = {
61819,
},
["Œuf vivement coloré"] = {
61820,
1216789,
},
["Ourson du Blizzard"] = {
61855,
},
["Laisse de familier en ruban rouge"] = {
61856,
},
["Tir de carabine à air comprimé"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Puissance accablante"] = {
266180,
329831,
},
["Praire"] = {
61898,
},
["Robe de soirée"] = {
61980,
},
["Petit faon"] = {
61991,
},
["Faucon-dragon bleu"] = {
61996,
},
["Faucon-dragon rouge"] = {
61997,
},
["Appeau à dinde"] = {
62012,
},
["Froid mordant"] = {
334678,
},
["Petite poupée de chiffon verte"] = {
62040,
},
["Tarte à la citrouille"] = {
62044,
66036,
},
["Dinde rôtie"] = {
62045,
66037,
},
["Création d'une dinde entière"] = {
62047,
},
["Faucon du destin illidari"] = {
62048,
},
["Sauce aux canneberges"] = {
62049,
66035,
},
["Farce au pain épicé"] = {
62050,
66038,
},
["Patate douce confite"] = {
62051,
66034,
},
["Monture festive"] = {
62061,
},
["Monture fêtarde de la fête des Brasseurs"] = {
62062,
},
["Invocation d'une mule loyale"] = {
62067,
},
["Mule de bât"] = {
62076,
},
["Brassards de cyclone frénétique"] = {
62081,
},
["Fourberie d'infiltrateur"] = {
62088,
},
["Création d'un paquet d'herbes bénies"] = {
62090,
},
["Paquet d'herbes bénies"] = {
62092,
},
["Sarbacane de To'kini"] = {
62105,
},
["Flot de connaissances"] = {
62114,
},
["Force des titans"] = {
62115,
},
["Astres"] = {
62134,
},
["Déverrouillage de la cage d’animaux"] = {
62143,
},
["Bottes de fend-le-vent"] = {
62176,
},
["Jambières de fend-le-vent"] = {
62177,
},
["Plaque en titane"] = {
62201,
62202,
},
["Garde de titan"] = {
62257,
},
["Etincelle de Raelorasz"] = {
62272,
},
["Tartare de worg"] = {
62350,
},
["Fragile"] = {
436578,
436582,
},
["Calligraphie supérieure du gladiateur"] = {
62384,
},
["Huile éthérienne"] = {
62408,
},
["Attiser les flammes"] = {
102522,
},
["Absorption du feu"] = {
62430,
},
["Armure de jambe terrestre"] = {
62447,
},
["Puissance runique de Chaînes de glace"] = {
62459,
},
["Vitesse augmentée"] = {
309528,
},
["Lancer une grenade"] = {
181987,
255011,
255248,
},
["Jeune pousse de Teldrassil"] = {
62491,
},
["Bouteille braisière"] = {
62506,
},
["Ourson de Dun Morogh"] = {
62508,
},
["Chauve-souricette de Tirisfal"] = {
62510,
},
["Scorpion de Durotar"] = {
62513,
},
["Alarmobot à roulettes"] = {
62514,
},
["Agneau d'Elwynn"] = {
62516,
},
["Présence d’Élune"] = {
62517,
},
["Trottineur de Mulgore"] = {
62542,
},
["Clampant des rivages"] = {
62561,
},
["Flagellin du val d'Ammen"] = {
62562,
},
["Balai enchanté"] = {
62564,
},
["Baume à lèvres anti-verrues"] = {
62574,
},
["Fureur de la nature"] = {
65455,
248083,
354161,
364931,
},
["Lance de dryade"] = {
62599,
},
["Brûler des fournitures briselances"] = {
62624,
},
["Présenter l'offrande"] = {
62629,
},
["Entrave"] = {
88797,
255898,
},
["Fouet foudroyant"] = {
78460,
},
["Mécacuicui"] = {
62674,
},
["Attraper"] = {
278104,
},
["Bannière de Hurlevent"] = {
62736,
},
["Bannière de Forgefer"] = {
62737,
},
["Bannière de Sen'jin"] = {
62738,
},
["Bannière de Darnassus"] = {
62739,
},
["Bannière de l'Exodar"] = {
62740,
},
["Bannière de Gnomeregan"] = {
62741,
},
["Bannière d'Orgrimmar"] = {
62742,
},
["Bannière de Fossoyeuse"] = {
62743,
},
["Bannière de Lune-d’Argent"] = {
62744,
},
["Bannière des Pitons-du-Tonnerre"] = {
62745,
},
["Briser la malédiction de glace"] = {
62767,
},
["Invocation de l'esprit de Gorat"] = {
62772,
},
["Invocation d'un destrier de tournoi"] = {
62774,
},
["Invocation d'un bélier de tournoi"] = {
62779,
},
["Invocation d'un mécanotrotteur de tournoi"] = {
62780,
},
["Invocation d'un elekk de tournoi"] = {
62781,
},
["Invocation d'un sabre-de-nuit de tournoi"] = {
62782,
},
["Invocation d'un loup de tournoi"] = {
62783,
},
["Invocation d'un raptor de tournoi"] = {
62784,
},
["Invocation d'un kodo de tournoi"] = {
62785,
},
["Invocation d'un faucon-pérégrin de tournoi"] = {
62786,
},
["Invocation d'un cheval de guerre de tournoi"] = {
62787,
},
["Création de Val'anyr, Marteau des anciens rois"] = {
62812,
},
["Cape de Cénarius"] = {
62817,
},
["Déverrouillage d'une cage de tortionnaire"] = {
62820,
},
["Lance équipée"] = {
62853,
},
["Tigre de bac à sable"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dérailleur à ressort"] = {
62949,
},
["EN GARDE !"] = {
62972,
},
["Attaque à l'épée en mousse"] = {
62973,
},
["Décoction non baignée"] = {
62981,
},
["Râtelier d'épées en mousse"] = {
62985,
},
["Couper l'arbre"] = {
62990,
64605,
},
["Imprégnation"] = {
329328,
329337,
417962,
},
["Observation de la tombe"] = {
63070,
},
["Stupéfier Maloric"] = {
63124,
},
["Appliquer la bride enchantée"] = {
63163,
},
["Maîtrise de la couture"] = {
63166,
},
["Ceinture des titans"] = {
63187,
},
["Bottes de seigneur de bataille en plaques"] = {
63188,
},
["Ceinturon de piété en plaques"] = {
63189,
},
["Bottines de la destinée"] = {
63190,
},
["Ceinturon indestructible en plaques"] = {
63191,
},
["Dispensateurs de mort à pointes"] = {
63192,
},
["Ceinture des dragons"] = {
63194,
},
["Bottes de l'écaille vivante"] = {
63195,
},
["Ceinture du chaos bleue"] = {
63196,
},
["Bottes pare-foudre"] = {
63197,
},
["Ceinture fièvremort"] = {
63198,
},
["Souliers de silence"] = {
63199,
},
["Ceinture de la vie arctique"] = {
63200,
},
["Bottes d'endurance hivernale"] = {
63201,
},
["Écharpe du pouvoir antique"] = {
63203,
},
["Mules de jeteur de sort"] = {
63204,
},
["Corde de l'aube blanche"] = {
63205,
},
["Mules du sauveur"] = {
63206,
},
["Palefroi de Hurlevent"] = {
63232,
},
["Invocation du fidèle destrier de Hurlevent"] = {
63234,
},
["Gloire du jouteur"] = {
63251,
},
["Bourbimus le Gladiateur"] = {
63318,
},
["Burin gobelin"] = {
63381,
},
["Siphonner le gangrefeu"] = {
63565,
},
["Rameau de Noueux"] = {
63578,
},
["Chemise violette épique pour frimer"] = {
63604,
},
["Raptor sombrelance"] = {
63635,
},
["Bélier de Forgefer"] = {
63636,
},
["Sabre-de-nuit darnassien"] = {
63637,
},
["Mécanotrotteur de Gnomeregan"] = {
63638,
},
["Elekk de l'Exodar"] = {
63639,
},
["Loup d'Orgrimmar"] = {
63640,
},
["Kodo des Pitons-du-Tonnerre"] = {
63641,
},
["Faucon-pérégrin de Lune-d’Argent"] = {
63642,
},
["Cheval de guerre des Réprouvés"] = {
63643,
},
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Combiner les esprits non corrompus"] = {
63682,
},
["Récupération du Cœur de la forêt"] = {
63697,
},
["Fétiche de Sen'jin"] = {
63712,
},
["Précision mineure"] = {
63729,
},
["Précision inférieure"] = {
63746,
},
["Beauté"] = {
63751,
},
["Tête de Mimiron"] = {
63796,
},
["Jeter le sang"] = {
63797,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Lance la poudre du signal"] = {
63829,
},
["Ecusson de mérite de Darnassus"] = {
63832,
},
["Ecusson de mérite de l’Exodar"] = {
63833,
},
["Ecusson de mérite de Gnomeregan"] = {
63834,
},
["Ecusson de mérite de Forgefer"] = {
63835,
},
["Ecusson de mérite de Hurlevent"] = {
63836,
},
["Ecusson de mérite d’Orgrimmar"] = {
63837,
},
["Ecusson de mérite de Sen’jin"] = {
63838,
},
["Ecusson de mérite de Lune-d’Argent"] = {
63839,
},
["Ecusson de mérite des Pitons-du-Tonnerre"] = {
63840,
},
["Ecusson de mérite de Fossoyeuse"] = {
63841,
},
["Hippogriffe d’Argent"] = {
63844,
},
["Déguisement"] = {
63899,
397488,
},
["Sac émeraude"] = {
63924,
},
["Bannissement écarlate"] = {
63943,
},
["Proto-drake bardé de fer"] = {
63956,
},
["Proto-drake rouillé"] = {
63963,
},
["Quest Phase 1"] = {
64000,
},
["Nouvelle lune"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituels de la nouvelle lune"] = {
64051,
},
["Lancer de minerai maudit"] = {
64074,
},
["Dans la gueule du Dieu très ancien"] = {
64184,
},
["Palourde géante des eaux sombres"] = {
64202,
},
["Quest Phase 2"] = {
64504,
},
["Appel d'un ent flétri"] = {
64306,
},
["Livre de la maîtrise des glyphes"] = {
64323,
},
["Efforts combinés"] = {
64347,
},
["Constructrobot XS-001"] = {
64351,
},
["Poisson-fantôme spectral"] = {
64366,
},
["Tournoiement"] = {
64385,
290247,
290267,
308596,
},
["Ver luisant"] = {
64401,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Noyau magnétique"] = {
64444,
},
["Garde lame"] = {
64441,
},
["Disques de bataille en platine"] = {
64524,
},
["Disques de sorcellerie en platine"] = {
64525,
},
["Disques de rapidité en platine"] = {
64527,
},
["Lancer un seau d'eau"] = {
64558,
113949,
},
["Cheval de guerre squelette bleu"] = {
64656,
},
["Kodo blanc"] = {
64657,
},
["Ravasaure peau-de-venin"] = {
64659,
},
["Coursier du vent emprunté"] = {
64762,
},
["Écaille des destinées"] = {
64707,
},
["Flamme vivante"] = {
64712,
},
["Flamme des cieux"] = {
64714,
},
["Tortue de mer"] = {
64731,
},
["Démonstration de foi"] = {
64738,
},
["Supplique de Pandore"] = {
64742,
},
["Cœur de fer"] = {
64763,
},
["Le cœur du général"] = {
64764,
},
["Queue de la comète"] = {
64786,
},
["Sang du Dieu très ancien"] = {
64792,
},
["Pierre du courroux"] = {
64800,
},
["Wyrm de givre du gladiateur fatal"] = {
64927,
},
["Cheval squelette noir"] = {
64977,
},
["Invoquer un tentacule vaincu aléatoire"] = {
64981,
282131,
},
["Inspiration météorique"] = {
64999,
},
["Tresse de cheveux orcs"] = {
65001,
},
["Souvenir de Sif"] = {
65002,
},
["Empressement des éléments"] = {
65005,
},
["Œil de la mère des couvées"] = {
65007,
},
["Réduction du coût des sorts"] = {
65010,
91171,
},
["Pierre de la fournaise"] = {
65011,
},
["Sceau royal du roi Llane"] = {
65012,
},
["Imprégnation de pyrite"] = {
65013,
},
["Pierre runique de Mjolnir"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Ratatin"] = {
65046,
},
["Don de la Terre"] = {
65115,
},
["Capture"] = {
332571,
1231088,
1280652,
},
["Invocation du jeune peau-de-venin"] = {
65183,
},
["Protection de Sombrivage"] = {
65188,
},
["Création d'huile fouettebrume"] = {
65196,
},
["Nourrir le jeune peau-de-venin"] = {
65200,
65258,
65265,
},
["Perturbation de l'artéfact"] = {
65207,
},
["Extinction des flammes"] = {
74359,
103160,
258814,
},
["Vraiment bien nourri"] = {
65247,
},
["Tunnel spatiotemporel"] = {
67833,
163830,
},
["Mixture de la rage infinie"] = {
65252,
},
["Mixture du wyrm de givre"] = {
65253,
},
["Mixture de pur mojo"] = {
65254,
},
["Mixture de sang de pierre"] = {
65255,
},
["Construction"] = {
65273,
},
["Ping for Artifact"] = {
65300,
},
["Appeler l'orphelin oracle"] = {
65352,
},
["Appeler l'orphelin varleu"] = {
65353,
},
["Chat calico"] = {
65358,
},
["Invocation du totem apaisant énergisé"] = {
65361,
},
["Têtard oracle curieux"] = {
65381,
},
["Louveteau varleu curieux"] = {
65382,
},
["Fleurs des morts"] = {
65393,
},
["En maraude"] = {
65426,
},
["Lancer l'explosif de Gluon"] = {
65433,
},
["Reconstruction de l'artéfact"] = {
65435,
},
["Wyrm de givre du gladiateur furieux"] = {
65439,
},
["Utilisation de la commande de minizep"] = {
65451,
},
["Pain des morts"] = {
65454,
},
["Bougie spirituelle"] = {
65460,
},
["Lancement d'explosif"] = {
117631,
},
["Purifier la Larme d'Elune"] = {
65514,
},
["Invocation d'une chasseresse sentinelle"] = {
65517,
},
["Simulacre de mort"] = {
65535,
},
["Filet de Grol'dom"] = {
65580,
},
["Invocation d'un tranchecrin ligoté"] = {
65595,
},
["Lunettes Synthébière"] = {
65607,
},
["Bâtonnet de Dartol"] = {
65622,
65752,
},
["Grand elekk rouge"] = {
65637,
},
["Sabre-de-lune rapide"] = {
65638,
},
["Faucon-pérégrin rouge rapide"] = {
65639,
},
["Palefroi gris rapide"] = {
65640,
},
["Grand kodo doré"] = {
65641,
},
["Turbotrotteur"] = {
65642,
},
["Bélier pourpre rapide"] = {
65643,
},
["Raptor violet rapide"] = {
65644,
},
["Cheval de guerre squelette blanc"] = {
65645,
},
["Loup bordeaux rapide"] = {
65646,
},
["Carburant de combat bleu"] = {
65673,
},
["Robo-baston"] = {
65682,
},
["Carburant de combat rouge"] = {
65683,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["Rayon de détection des Elfes de Laguigne"] = {
65739,
},
["Placer la bannière dent-rouge"] = {
65740,
},
["Sentier de Cénarius"] = {
65745,
},
["Invocation du guide de Tonga"] = {
65751,
},
["Chewing-gum rose"] = {
65780,
},
["Piñata ogre"] = {
65783,
},
["Lumière libérée"] = {
177264,
334447,
},
["Planter la bannière de la Horde"] = {
248105,
},
["Planter la culture fongique"] = {
65849,
},
["Lumière lunaire"] = {
299283,
},
["Poulet magique"] = {
65917,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Expérience"] = {
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
},
["Froid pénétrant"] = {
278541,
},
["Grognie"] = {
66030,
},
["Houblon nain frais"] = {
66050,
},
["Houblon gobelin frais"] = {
66051,
},
["Houblon frais de la fête des Brasseurs"] = {
66052,
},
["Hippogriffe du Concordat argenté"] = {
66087,
},
["Faucon-dragon saccage-soleil"] = {
66088,
},
["Palefroi quel'dorei"] = {
66090,
},
["Faucon-pérégrin saccage-soleil"] = {
66091,
},
["Wyrmelin chatoyant"] = {
66096,
},
["Poser une mine-ventouse"] = {
66165,
},
["Marionnette macabre"] = {
66175,
},
["Souffler dans le Cor de signal pirate"] = {
66204,
},
["Insigne loup-de-givre"] = {
66214,
},
["Téléportation : tournoi d'Argent"] = {
66238,
},
["Bannière de croisé d'argent"] = {
66241,
},
["Placer la bombe d'hydroglycérine"] = {
66268,
},
["Plafer le piève à raptor"] = {
66280,
},
["Costume de pèlerin"] = {
66303,
},
["Chapeau de pèlerin"] = {
66304,
},
["Œil de Zul régalien"] = {
66338,
},
["Lire les derniers sacrements"] = {
66390,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Œil de Zul stable"] = {
66428,
},
["Œil de Zul leste"] = {
66429,
},
["Œil de Zul dentelé"] = {
66431,
},
["Pierre d'effroi intemporelle"] = {
66432,
},
["Œil de Zul énergique"] = {
66434,
},
["Œil de Zul brumeux"] = {
66435,
},
["Œil de Zul foudroyant"] = {
66439,
},
["Œil de Zul radieux"] = {
66441,
},
["Œil de Zul énergisé"] = {
66442,
},
["Œil de Zul brisé"] = {
66443,
},
["Œil de Zul trouble"] = {
66445,
},
["Rubis cardinal brillant"] = {
66446,
},
["Rubis cardinal soutenu"] = {
66447,
},
["Rubis cardinal délicat"] = {
66448,
},
["Rubis cardinal précis"] = {
66450,
},
["Ambre du roi subtil"] = {
66452,
},
["Rubis cardinal miroitant"] = {
66453,
},
["Festin des Bienfaits"] = {
66476,
66486,
},
["Zircon majestueux solide"] = {
66497,
},
["Zircon majestueux étincelant"] = {
66498,
},
["Zircon majestueux orageux"] = {
66499,
},
["Zircon majestueux rigide"] = {
66501,
},
["Ambre du roi lisse"] = {
66502,
},
["Ambre du roi mystique"] = {
66505,
},
["Ambre du roi rapide"] = {
66506,
},
["Battre le tambour"] = {
66512,
},
["Tigre de jade"] = {
66520,
},
["Ouvrir la Cage noire"] = {
66531,
},
["Roquette incendiaire"] = {
246445,
273728,
},
["Confession"] = {
126123,
},
["Pierre d'effroi souveraine"] = {
66554,
},
["Pierre d'effroi purifiée"] = {
66556,
},
["Pierre d'effroi changeante"] = {
66557,
},
["Pierre d'effroi de défenseur"] = {
66560,
},
["Pierre d'effroi de gardien"] = {
66561,
},
["Pierre d'effroi mystérieuse"] = {
66562,
},
["Amétrine intaillée"] = {
66567,
},
["Amétrine mortelle"] = {
66568,
},
["Amétrine toute-puissante"] = {
66569,
},
["Pierre d'effroi voilée"] = {
66570,
},
["Amétrine obstinée"] = {
66571,
},
["Pierre d'effroi gravée"] = {
66572,
},
["Pierre d'effroi luisante"] = {
66573,
},
["Amétrine téméraire"] = {
66574,
},
["Pierre d'effroi fiable"] = {
66576,
},
["Amétrine de champion"] = {
66579,
},
["Amétrine infrangible"] = {
66581,
},
["Amétrine resplendissante"] = {
66582,
},
["Amétrine féroce"] = {
66583,
},
["Amétrine adroite"] = {
66584,
},
["Amétrine transparente"] = {
66585,
},
["Amétrine résolue"] = {
66586,
},
["Lance enflammée"] = {
66588,
},
["Invocation du mandebrume"] = {
66621,
},
["Cor de guerre kvaldir"] = {
66642,
},
["Montrer la bannière capturée"] = {
66661,
},
["Placer une énorme bombe d'hydroglycérine"] = {
66674,
},
["Bénédiction de paix"] = {
66719,
},
["Mettre l'appât dans l'eau"] = {
66741,
},
["Cheval de guerre squelette ocre"] = {
66846,
},
["Sabre-de-l'aube rayé"] = {
66847,
},
["Radiance"] = {
455393,
},
["Destrier d'Argent"] = {
66906,
},
["Cheval de guerre d'Argent"] = {
67466,
},
["Boisson pétillante"] = {
301975,
},
["Appliquer poney d'Argent"] = {
67056,
},
["Robe royale en voile lunaire"] = {
67064,
67144,
},
["Brassards royaux en voile lunaire"] = {
67065,
67147,
},
["Robe de Merlin"] = {
67066,
67146,
},
["Brassards de sorcier enchâssés"] = {
67079,
67145,
},
["Cuirasse nérubienne ensorcelée"] = {
67080,
67136,
},
["Brassards en chitine noire"] = {
67081,
67137,
},
["Cuirasse de croisé en écailles de dragon"] = {
67082,
67138,
},
["Brassards de croisé en écailles de dragon"] = {
67083,
67143,
},
["Robe de l'éclipse lunaire"] = {
67084,
67140,
},
["Garde-bras de Lunombre"] = {
67085,
67141,
},
["Carapace plaie-des-chevaliers"] = {
67086,
67142,
},
["Brassards de la mort expéditive"] = {
67087,
67139,
},
["Cuirasse du chevalier blanc"] = {
67091,
67130,
},
["Brise-épée en saronite"] = {
67092,
67131,
},
["Harnois-rasoir en titane"] = {
67093,
67132,
},
["Garde-bras à pointes en titane"] = {
67094,
67133,
},
["Cuirasse de forge-soleil"] = {
67095,
67134,
},
["Brassards de forge-soleil"] = {
67096,
67135,
},
["Rayon-soudeur gobelin"] = {
67324,
},
["Wyrm de givre du gladiateur implacable"] = {
67336,
},
["Reviandication"] = {
67362,
},
["Presser les melons"] = {
67402,
},
["Invocation d'un léger vortex"] = {
67410,
},
["Jeune raptor véloce"] = {
67413,
},
["Jeune raptor déviant"] = {
67414,
},
["Jeune raptor de Gundrak"] = {
67415,
},
["Jeune raptor sauteur"] = {
67416,
},
["Jeune raptor d'obsidienne"] = {
67417,
},
["Jeune ravasaure"] = {
67418,
},
["Jeune raptor tranchegueule"] = {
67419,
},
["Jeune raptor razzashi"] = {
67420,
},
["Casquette ingénieuse de simulacre de malabar de Hobart"] = {
67435,
},
["Invocation d'un vortex déchaîné"] = {
67501,
},
["Panthère en onyx"] = {
67527,
},
["Recharge de munitions"] = {
67538,
},
["Toque de chef"] = {
67556,
},
["Invocation d'une géomètre gobeline"] = {
67569,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Puissance insaisissable"] = {
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Bombes krak'boum"] = {
67682,
},
["Vélocité"] = {
67683,
91173,
166354,
340087,
},
["Hospitalité"] = {
67684,
},
["Tactique défensive"] = {
67694,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Puissance croissante"] = {
67726,
67740,
},
["Armure durcissante"] = {
67728,
67742,
},
["Offrir un sacrifice"] = {
67733,
},
["Puissance volatile"] = {
67736,
67744,
},
["Fureur croissante"] = {
67738,
67747,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Rituels de guerre d'Elune"] = {
67785,
},
["Invocation d'un mastiff gilnéen"] = {
67807,
},
["Jeeves"] = {
67826,
68067,
},
["Bananes au nitro-potassium"] = {
67917,
},
["Invocation d'une charge arcanique"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Parachutage d'un prêtre"] = {
68007,
},
["Loup rapide de la Horde"] = {
68056,
},
["Palefroi rapide de l'Alliance"] = {
68057,
},
["Déguisement de Naga"] = {
68167,
},
["Frappe de la foudre"] = {
68163,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Cheval de guerre blanc de croisé"] = {
68187,
},
["Cheval de guerre noir de croisé"] = {
68188,
},
["Création de la tablette de Neptulon"] = {
68201,
},
["Massacr'herbes"] = {
68211,
},
["Larme de cauchemar"] = {
68253,
},
["Clic-clac-flash de la SCK"] = {
68280,
},
["Infestation de sangsues"] = {
68290,
},
["Invocation d'une décoction de kodo"] = {
68304,
},
["Jumelles à infrarouges"] = {
69303,
77396,
78049,
},
["Porte d'énormes charges d'hydroglycérine"] = {
68377,
},
["Spongieux !"] = {
68413,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Invocation d'un seigneur de l'eau brûlante"] = {
68422,
},
["Esquive éthylique"] = {
68443,
101293,
127967,
},
["Détruire les reliques profanées"] = {
68490,
},
["Dominer le démon"] = {
68524,
},
["Insensible au parfum"] = {
68529,
},
["Insensible à l'eau de Cologne"] = {
68530,
},
["Chapeau de sorcier miteux"] = {
68531,
},
["Fusées d’appoint"] = {
68645,
},
["Appel des mastiffs d'attaque"] = {
68682,
},
["Cerf-volant rohart"] = {
68767,
},
["Petit étalon blanc"] = {
68768,
},
["Petit raptor ivoire"] = {
68769,
},
["Invocation d'un Frappe-tonnerre recouvré"] = {
68787,
},
["Bébé tigre spectral"] = {
68810,
132759,
},
["Recoudre"] = {
239197,
},
["Ames gémissantes"] = {
242609,
},
["Invocation d'un Elfe de la nuit punk"] = {
68887,
},
["Jeune dragonnet onyxien"] = {
69002,
},
["Barrage explosif"] = {
432333,
433361,
},
["Déguisement d'ambassadrice"] = {
69054,
},
["Lancer le tonneau"] = {
69094,
434376,
},
["Lentille de congélation du Cryomatic 16"] = {
69230,
},
["Déverrouillage d'une cage du Crépuscule"] = {
69217,
},
["Fusée de la Brigade gob"] = {
69310,
},
["Invocation de l'esprit de l'aigle"] = {
69340,
},
["Canot de l’amour"] = {
227150,
},
["Invocation d'un esprit du loup"] = {
69390,
},
["Drake onyxien"] = {
69395,
},
["Invocation d'un Frappe-tonnerre renforcé"] = {
69419,
},
["Cœur d'Arkkoroc"] = {
69437,
},
["Vaporisation de parfum"] = {
69445,
},
["Chiot du magma"] = {
69452,
},
["Apaiser un esprit de la Terre"] = {
69453,
},
["Échantillon de chocolat"] = {
69489,
},
["Collecteur de breloques"] = {
69510,
},
["Création d'un bracelet à breloques ravissantes"] = {
69531,
},
["Bébé griffon"] = {
69535,
},
["Bébé coursier du vent"] = {
69536,
},
["Tigre zipao"] = {
69539,
},
["Moine pandaren"] = {
69541,
},
["Vaporisation d'eau de Cologne"] = {
69563,
},
["Jeter la lance"] = {
71466,
},
["Chancre"] = {
131650,
},
["Invocation d'un prêtre volant"] = {
69624,
},
["Revendiquer la propriété du bien immobilier de la Plage"] = {
69648,
},
["Poix ardente"] = {
71030,
},
["Mini K.T."] = {
69677,
},
["GSB"] = {
69743,
},
["Générateur de champ de camouflage"] = {
69744,
},
["Ecusson de mérite des Fils de Hodir"] = {
69757,
},
["Création d'un feu d'artifice violet perpétuel"] = {
69773,
},
["Création d'une idole d'ogre sculptée"] = {
69777,
},
["Reforger Quel'Delar"] = {
69838,
},
["Soigner le montagnard blessé"] = {
69855,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Trempe de Quel'Delar"] = {
69922,
},
["Invocation d'un rochelin de basalte"] = {
69947,
},
["Ordres de Quel'Delar"] = {
70013,
},
["Souffler dans le cor du défi"] = {
70155,
},
["Analyse d'air parfumé"] = {
70192,
},
["Parfum « VICTOIRE »"] = {
70233,
},
["Parfum « Enchanteresse »"] = {
70234,
},
["Parfum « Eternel »"] = {
70235,
},
["Eau de Cologne « Bravade »"] = {
70242,
},
["Eau de Cologne « VIGUEUR »"] = {
70243,
},
["Eau de Cologne « Sorcellerie »"] = {
70244,
},
["Occultation de Tordboulon"] = {
70287,
},
["Repéré !"] = {
370823,
424061,
},
["Cage cérébrale"] = {
70313,
},
["Ruban de Bijou"] = {
72968,
},
["Graines apaisantes"] = {
70458,
},
["Rites funéraires"] = {
70476,
},
["Purification de Quel'Delar"] = {
70477,
70548,
},
["Kaja’Cola"] = {
70478,
201134,
},
["Jambières de la mort tissée"] = {
70550,
},
["Bottes du givre mortel"] = {
70551,
},
["Jambières en tisse-lumière"] = {
70552,
},
["Sandales de consécration"] = {
70553,
},
["Jambards de la nature déchaînée"] = {
70554,
},
["Bottes cénariennes bénies"] = {
70555,
},
["Jambières lame-nées"] = {
70556,
},
["Souliers de la mort imminente"] = {
70557,
},
["Jambières infusées d'éclairs"] = {
70558,
},
["Bottes d'âmeterre"] = {
70559,
},
["Garde-jambes brise-os draconiques"] = {
70560,
},
["Bottines solides comme le roc"] = {
70561,
},
["Cuissards en acier pur"] = {
70562,
},
["Protecteurs de vie"] = {
70563,
},
["Cuissards de la mort douloureuse"] = {
70565,
},
["Broyeurs d'os gelés en enfer"] = {
70566,
},
["Piliers de puissance"] = {
70567,
},
["Bottes du soulèvement majestueux"] = {
70568,
},
["Cœur en sucre"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Vengeance de la Lumière"] = {
1253867,
1253868,
1253869,
1253870,
},
["Groopy"] = {
70613,
},
["Brandir la torche"] = {
70631,
424546,
},
["Bannière de la Lame-Ardente"] = {
295037,
},
["Délivrance"] = {
441165,
441166,
},
["Carte ravissante"] = {
70771,
70774,
70777,
70779,
},
["Talisman de Belysra"] = {
70797,
},
["Démembrement"] = {
70813,
},
["Sifflet griffesang"] = {
70874,
},
["Ecole des familiers"] = {
70884,
},
["Tir crochet"] = {
70885,
87937,
},
["Corde à raptor"] = {
70927,
},
["Cor de Tal'doren"] = {
71061,
},
["Rose ravissante"] = {
71087,
},
["Besoin inassouvi"] = {
71168,
},
["Feu d'artifice télécommandé"] = {
71170,
},
["Bond féroce"] = {
374484,
},
["Orbe gelé"] = {
361372,
397646,
397710,
397712,
},
["Brise-cœur X-45"] = {
71342,
},
["Attrape une graine de flagellant"] = {
71349,
},
["Bonus à l'expérience Héritage +5%"] = {
71354,
},
["Rapière des patriotes gilnéens"] = {
71388,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Condensateur de colère"] = {
71406,
71545,
348249,
},
["Ouvrir la noix de coco"] = {
71421,
},
["+10 à la compétence de pêche"] = {
71435,
},
["Téléportation : Baie-du-Butin"] = {
71436,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Précision mortelle"] = {
71563,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgence"] = {
71568,
},
["Robustesse augmentée"] = {
71569,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Libération de la Lumière"] = {
71607,
71646,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Égide de Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Mécarequin-vapeur"] = {
71648,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Détec-fossiles 3000"] = {
71684,
},
["Pêcheur"] = {
71692,
},
["Déterrer un énorme os de dinosaure"] = {
71697,
},
["Bombe intelligente"] = {
71755,
},
["Bénédiction par la Lumière"] = {
241712,
},
["Lancer de la viande"] = {
71775,
},
["Wyrm de givre du gladiateur courroucé"] = {
71810,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Gaspi toxique"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Bannière du cartel Baille-Fonds"] = {
1218159,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Offrande funéraire"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Poney gonflable irrésistible"] = {
71914,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Racler le goudron poisseux"] = {
71969,
71978,
},
["Vapeurs abominables"] = {
71988,
},
["Placer un fétiche territorial"] = {
72070,
},
["Invincible"] = {
72286,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Infusion de vie"] = {
72424,
},
["Lancer le rhum ardent"] = {
72520,
},
["Appeler Megs"] = {
72547,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Lancer un morceau de hyène"] = {
72659,
},
["Odeur du sang"] = {
213887,
277679,
},
["Abracadavra !"] = {
72770,
},
["En cours de transformation"] = {
418584,
},
["Vainqueur couvegivre lié aux glaces"] = {
72807,
},
["Vainqueur couvegivre baigné de sang"] = {
72808,
},
["Placer les Offrandes bénies"] = {
72853,
},
["Super-bottes à fusée d'appoint"] = {
72891,
},
["Bottes-fusées imprégnées de poudre Kislapet'"] = {
72971,
},
["Tenue d'ogre rénovée"] = {
72984,
},
["Bottzooka"] = {
73066,
},
["Lancer une bouchée"] = {
73068,
},
["Déployer le Radiageigatron"] = {
73082,
},
["Laisse de Murloc"] = {
73108,
95847,
},
["Bâton de ronce"] = {
73141,
},
["Vigilance"] = {
454679,
},
["Cornaline miroitante"] = {
73224,
},
["Zéphyrite orageuse"] = {
73229,
},
["Alicite subtile"] = {
73231,
},
["Pierre de nuit de défenseur"] = {
73242,
},
["Pierre de nuit de gardien"] = {
73244,
},
["Pierre de nuit purifiée"] = {
73245,
},
["Pierre de nuit de représailles"] = {
73248,
},
["Hessonite polie"] = {
73258,
},
["Hessonite intaillée"] = {
73260,
},
["Hessonite mortelle"] = {
73262,
},
["Hessonite toute-puissante"] = {
73263,
},
["Hessonite féroce"] = {
73264,
},
["Hessonite adroite"] = {
73265,
},
["Hessonite téméraire"] = {
73266,
},
["Hessonite raffinée"] = {
73269,
},
["Hessonite effilée"] = {
73271,
},
["Jaspe régalien"] = {
73272,
},
["Jaspe leste"] = {
73273,
},
["Jaspe perforant"] = {
73275,
},
["Jaspe stable"] = {
73276,
},
["Jaspe énergique"] = {
73277,
},
["Jaspe foudroyant"] = {
73278,
},
["Jaspe zen"] = {
73280,
},
["Placer la bougie de signal"] = {
73287,
},
["Destrier de la mort cramoisi"] = {
73313,
},
["Illusion givre-née"] = {
73320,
},
["Portail : Dalaran"] = {
73324,
},
["Saut de foi"] = {
384975,
441471,
441472,
},
["Tabard du porteur de Lumière"] = {
73326,
},
["Complainte des Bien-nés"] = {
73331,
},
["Rubis du feu d'enfer soutenu"] = {
73335,
},
["Rubis du feu d'enfer délicat"] = {
73336,
},
["Rubis du feu d'enfer miroitant"] = {
73337,
},
["Rubis du feu d'enfer brillant"] = {
73338,
},
["Rubis du feu d'enfer précis"] = {
73339,
},
["Saphir océan solide"] = {
73340,
},
["Saphir océan étincelant"] = {
73341,
},
["Saphir océan orageux"] = {
73343,
},
["Saphir océan rigide"] = {
73344,
},
["Ambréine subtile"] = {
73345,
},
["Ambréine lisse"] = {
73346,
},
["Ambréine mystique"] = {
73347,
},
["Ambréine rapide"] = {
73348,
},
["Ambréine cassée"] = {
73349,
},
["Œil de démon souverain"] = {
73350,
},
["Œil de démon changeant"] = {
73351,
},
["Œil de démon de défenseur"] = {
73352,
},
["Œil de démon intemporel"] = {
73353,
},
["Œil de démon de gardien"] = {
73354,
},
["Œil de démon purifié"] = {
73355,
},
["Œil de démon gravé"] = {
73356,
},
["Œil de démon luisant"] = {
73357,
},
["Œil de démon de représailles"] = {
73358,
},
["Œil de démon voilé"] = {
73359,
},
["Œil de démon fiable"] = {
73360,
},
["Topaze de braise polie"] = {
73361,
},
["Topaze de braise résolue"] = {
73362,
},
["Topaze de braise intaillée"] = {
73364,
},
["Topaze de braise mortelle"] = {
73365,
},
["Topaze de braise toute-puissante"] = {
73366,
},
["Topaze de braise féroce"] = {
73367,
},
["Topaze de braise adroite"] = {
73368,
},
["Topaze de braise téméraire"] = {
73369,
},
["Topaze de braise habile"] = {
73370,
},
["Topaze de braise adepte"] = {
73371,
},
["Topaze de braise raffinée"] = {
73372,
},
["Topaze de braise artistique"] = {
73373,
},
["Topaze de braise effilée"] = {
73374,
},
["Emeraude de rêve régalienne"] = {
73375,
},
["Emeraude de rêve leste"] = {
73376,
},
["Emeraude de rêve dentelée"] = {
73377,
},
["Emeraude de rêve perforante"] = {
73378,
},
["Emeraude de rêve stable"] = {
73379,
},
["Emeraude de rêve énergique"] = {
73380,
},
["Emeraude de rêve foudroyante"] = {
73381,
},
["Emeraude de rêve surpuissante"] = {
73382,
},
["Emeraude de rêve zen"] = {
73383,
},
["Emeraude de rêve de sensei"] = {
73384,
},
["Jetez-les aux fers"] = {
73387,
},
["Œil de chimère soutenu"] = {
73396,
},
["Œil de chimère délicat"] = {
73397,
},
["Œil de chimère miroitant"] = {
73398,
},
["Œil de chimère brillant"] = {
73399,
},
["Œil de chimère précis"] = {
73400,
},
["Œil de chimère solide"] = {
73401,
},
["Œil de chimère étincelant"] = {
73402,
},
["Œil de chimère orageux"] = {
73403,
},
["Œil de chimère rigide"] = {
73404,
},
["Œil de chimère subtil"] = {
73405,
},
["Œil de chimère lisse"] = {
73406,
},
["Œil de chimère mystique"] = {
73407,
},
["Œil de chimère rapide"] = {
73408,
},
["Œil de chimère cassé"] = {
73409,
},
["Sacoche de grenades"] = {
73417,
},
["Tame Plagued Bruin"] = {
73462,
},
["Apprivoiser une chauve-souris de la pénombre vampirique"] = {
73461,
},
["Apprivoiser une tisse-nuit vicieuse"] = {
73463,
},
["Diamant ombresprit véloce"] = {
73464,
},
["Diamant ombresprit chaotique"] = {
73465,
},
["Diamant ombresprit tonifiant"] = {
73466,
},
["Diamant ombresprit éternel"] = {
73467,
},
["Diamant ombresprit austère"] = {
73468,
},
["Diamant ombresprit nitescent"] = {
73469,
},
["Diamant ombresprit brasillé"] = {
73470,
},
["Diamant ombresprit revitalisant"] = {
73471,
},
["Diamant ombresprit de destruction"] = {
73472,
},
["Diamant ombresprit de puissance"] = {
73473,
},
["Diamant ombresprit énigmatique"] = {
73474,
},
["Diamant ombresprit impassible"] = {
73475,
},
["Diamant ombresprit lugubre"] = {
73476,
},
["Bague des lames"] = {
73498,
},
["Palourde abyssale"] = {
73500,
},
["Anneau des éléments guerroyants"] = {
73502,
},
["Bague de Moebius en élémentium"] = {
73503,
},
["Sautoir tressé en élémentium"] = {
73504,
},
["Œil des nombreuses morts"] = {
73505,
},
["Gardien en élémentium"] = {
73506,
},
["Rayon de pierre de nuit"] = {
73507,
},
["Anneau de destructeur en élémentium"] = {
73520,
},
["Médaillon effronté en élémentium"] = {
73521,
},
["Roi des sangliers"] = {
73522,
},
["Panthère démoniaque"] = {
73549,
},
["Gardien terrestre"] = {
73550,
},
["Serpent orné de joyaux"] = {
73551,
},
["Hibou onirique"] = {
73552,
},
["Bombe spirituelle"] = {
191332,
},
["Kaja’Cola Zéro-Un"] = {
73583,
},
["Poussière d’étoile"] = {
73619,
229110,
},
["Lunettes de soleil en strass"] = {
73623,
},
["Monocle de joaillier en saphir"] = {
73624,
73626,
},
["Monocle de joaillier en rubis"] = {
73625,
},
["Monocle de joaillier en ambre"] = {
73627,
},
["Poussière d'étoile N° 2"] = {
73667,
},
["Totem d'extraction de poison"] = {
73673,
},
["Pierre d'âme de Splozombre"] = {
73702,
},
["Tempête grandissante"] = {
273409,
},
["Longue-vue de Thonk"] = {
73817,
},
["Chasse"] = {
1245050,
1245054,
1253219,
},
["Motiver"] = {
74035,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Entraînement mental"] = {
73984,
},
["Mettre une affiche"] = {
74033,
74098,
},
["Encens ardent"] = {
74075,
},
["Invocation de l'esprit de Goldrinn"] = {
74474,
},
["Assommer une recrue"] = {
74087,
},
["Maîtrise"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Invocation du rejeton de Braseros"] = {
74138,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Prononcer un discours"] = {
74148,
74222,
},
["Souffler une bulle"] = {
74151,
77825,
},
["Déploiement du robot-boucher"] = {
74175,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Essence céleste supérieure"] = {
74186,
},
["Essence céleste inférieure"] = {
74187,
},
["Création d'un éclat des cieux"] = {
74188,
},
["Vitalité terrestre"] = {
74189,
},
["Caractéristiques renforcées"] = {
74191,
},
["Puissance inférieure"] = {
74192,
},
["Force exceptionnelle"] = {
74212,
104390,
},
["Armure puissante"] = {
74214,
},
["Hâte supérieure"] = {
74220,
74239,
104407,
104416,
},
["Chant du cœur"] = {
74225,
},
["Torrent de puissance"] = {
74242,
},
["Marche-vent"] = {
74244,
},
["Coup critique supérieur"] = {
74247,
74248,
},
["Caractéristiques sans pareilles"] = {
74250,
},
["Pas de l’assassin"] = {
74252,
},
["Marche-lave"] = {
74253,
},
["Maîtrise supérieure"] = {
74255,
},
["Déguisement du Culte"] = {
74267,
},
["Sceller le portail onirique"] = {
74409,
},
["Capturer une âme de gordok"] = {
74415,
},
["Invocation de l'esprit de Lo'Gosh"] = {
74475,
},
["Messager de l'apocalypse"] = {
74491,
},
["Cuir sauvage"] = {
74493,
},
["Donner des baies à manger"] = {
74513,
},
["Crise d'identité"] = {
74589,
},
["Sauvetage"] = {
254276,
},
["Rallier un hippogriffe sauvage"] = {
74674,
},
["Rallier un feu follet sauvage"] = {
74738,
},
["Rallier un tréant sauvage"] = {
74756,
},
["Bouteille de grog"] = {
75541,
75542,
},
["Subjuguer"] = {
74763,
},
["Bombe de peinture"] = {
74797,
},
["Invocation de Verinias"] = {
74804,
},
["Surcape de Gnomeregan"] = {
74842,
},
["Hippogriffe flamboyant"] = {
74856,
},
["Statue instantanée"] = {
74890,
},
["Rhinocéros laineux blanc"] = {
74918,
},
["Givrelin algide"] = {
74932,
},
["Inspiration"] = {
227098,
},
["Ping"] = {
294447,
},
["À vos grenouilles !"] = {
74977,
},
["Placer le totem de lien terrestre modifié"] = {
74994,
},
["Soumettre un Naga"] = {
75005,
},
["Tambours de guerre de Vol’jin"] = {
75102,
},
["Placer le totem de griffes de pierre modifié"] = {
75089,
},
["Placer le totem de force de la Terre modifié"] = {
75090,
},
["Placer le totem de peau de pierre modifié"] = {
75091,
},
["Commande du Cogn’Baff de course bleu"] = {
75111,
},
["Rob-fusée mécanique bleu"] = {
75134,
},
["Petite poupée de chiffon bleue"] = {
75135,
},
["Portail éthérien"] = {
75136,
},
["Filet en braise-soie"] = {
75148,
},
["Fil ensorcelé fantomatique"] = {
75149,
},
["Fil ensorcelé fantomatique puissant"] = {
75150,
75310,
},
["Fil ensorcelé enchanté"] = {
75151,
},
["Fil ensorcelé enchanté puissant"] = {
75152,
75309,
},
["Monter sur une tortue de mer"] = {
75189,
},
["Brise-flammes"] = {
75206,
},
["Hippocampe de Vashj’ir"] = {
75207,
},
["Robe noire en braise-soie"] = {
75288,
},
["Haut-de-forme de la bonne société"] = {
75289,
},
["Ceinture des profondeurs"] = {
75298,
},
["Ceinture sans rêve"] = {
75299,
},
["Braies des cauchemars guéris"] = {
75300,
},
["Culotte léchée par les flammes"] = {
75301,
},
["Pantalon vicieux en tisse-feu"] = {
75302,
},
["Robe vicieuse en tisse-feu"] = {
75303,
},
["Capuche vicieuse en tisse-feu"] = {
75304,
},
["Robe vicieuse en braise-soie"] = {
75305,
},
["Capuche vicieuse en braise-soie"] = {
75306,
},
["Pantalon vicieux en braise-soie"] = {
75307,
},
["Sac illusoire"] = {
75308,
},
["Tsunami"] = {
89183,
},
["Epieux de chasse de Toshe"] = {
75342,
},
["Gonfler d'air le ballon"] = {
75346,
},
["Coups de poing"] = {
394019,
},
["Appât à requin"] = {
75400,
},
["Ralliement"] = {
433115,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Yeux du Crépuscule"] = {
75490,
75495,
},
["Entoilage collant"] = {
341750,
},
["Fierté de Gnomeregan"] = {
75531,
},
["Fierté des Sombrelances"] = {
75532,
},
["Larguer l'appât"] = {
75535,
},
["Ascendant des flammes"] = {
75554,
},
["Lancer d'orbe aqueux"] = {
75564,
},
["Briser la magnétite"] = {
75594,
},
["Tapis volant givré"] = {
75596,
75597,
},
["Dragon céleste"] = {
75613,
},
["Palefroi céleste"] = {
75614,
},
["Casque de plongée de la péniche de course"] = {
75651,
},
["Ping Guard"] = {
75682,
},
["Pied-de-biche de pirate"] = {
75689,
},
["Surcape sombrelance"] = {
75693,
},
["Le germe de la discorde"] = {
75724,
},
["Croissance rampante"] = {
278515,
},
["Bateau fluvial"] = {
76203,
},
["Extraction"] = {
75868,
239181,
239183,
239195,
358165,
407051,
407054,
},
["Mini XT"] = {
75906,
},
["Fusée de tourisme X-53"] = {
75973,
},
["Grand geste"] = {
184879,
},
["Appliquer les substances chimiques d'anémone"] = {
76033,
},
["Blessure brûlante"] = {
346279,
},
["Porte un ours"] = {
76119,
},
["Puissance de la terre"] = {
76142,
},
["Puissance du vent"] = {
76145,
},
["Puissance de l'eau"] = {
76148,
},
["Boucle de ceinture d’acier ébène"] = {
76168,
},
["Gantelets en obsidium trempé"] = {
76180,
},
["Ceinture en obsidium trempé"] = {
76181,
},
["Bottes en obsidium trempé"] = {
76182,
},
["Fureur du loup"] = {
76201,
97498,
97605,
},
["Invocation d'un tisseur de flammes émeraude"] = {
76212,
},
["Destruction du noyau"] = {
76241,
},
["Epaulières en obsidium trempé"] = {
76258,
},
["Garde-jambes en obsidium trempé"] = {
76259,
},
["Heaume en obsidium trempé"] = {
76260,
},
["Cuirasse en obsidium trempé"] = {
76261,
},
["Brassards en acier rouge"] = {
76262,
},
["Gantelets en acier rouge"] = {
76263,
},
["Ceinture en acier rouge"] = {
76264,
},
["Bottes en acier rouge"] = {
76265,
},
["Epaulières en acier rouge"] = {
76266,
},
["Garde-jambes en acier rouge"] = {
76267,
},
["Heaume en acier rouge"] = {
76269,
},
["Cuirasse en acier rouge"] = {
76270,
},
["Brassards de Forge-foudre"] = {
76280,
},
["Gantelets de Forge-foudre"] = {
76281,
},
["Ceinture de Forge-foudre"] = {
76283,
},
["Bottes de Forge-foudre"] = {
76285,
},
["Epaulières de Forge-foudre"] = {
76286,
},
["Garde-jambes de Forge-foudre"] = {
76287,
},
["Heaume de Forge-foudre"] = {
76288,
},
["Cuirasse de Forge-foudre"] = {
76289,
},
["Bouclier en obsidium trempé"] = {
76291,
},
["Bouclier de Forge-foudre"] = {
76293,
},
["Respirale"] = {
76350,
},
["Appâter l'épaulard"] = {
76382,
},
["Cor de Cénarius"] = {
76421,
},
["Rasoir de décapiteur"] = {
76433,
},
["Surin forgé à froid"] = {
76434,
},
["Dague gravée par le feu"] = {
76435,
},
["Marteau de force vitale"] = {
76436,
},
["Exécuteur d'obsidium"] = {
76437,
},
["Passe-partout en obsidium"] = {
76438,
94574,
},
["Boucle de ceinture d'acier ébène"] = {
76439,
},
["Pointe de bouclier en pyrium"] = {
76440,
92437,
},
["Pointe de bouclier en élémentium"] = {
76441,
92433,
},
["Dragonne en pyrium"] = {
76442,
93448,
},
["Haubert en élémentium trempé"] = {
76443,
},
["Ceinturon en élémentium trempé"] = {
76444,
},
["Armure de plates mortelles en élémentium"] = {
76445,
},
["Ceinturon de souffrance en élémentium"] = {
76446,
},
["Corselet léger en élémentium"] = {
76447,
},
["Ceinture légère en élémentium"] = {
76448,
},
["Sorcelame en élémentium"] = {
76449,
},
["Marteau en élémentium"] = {
76450,
},
["Hache d'hast en élémentium"] = {
76451,
},
["Craquossement en élémentium"] = {
76452,
},
["Surin en élémentium"] = {
76453,
},
["Garde-terre en élémentium"] = {
76454,
},
["Pare-tempête en élémentium"] = {
76455,
},
["Brassards vicieux en pyrium"] = {
76456,
},
["Gantelets vicieux en pyrium"] = {
76457,
},
["Ceinture vicieuse en pyrium"] = {
76458,
},
["Bottes vicieuses en pyrium"] = {
76459,
},
["Epaulières vicieuses en pyrium"] = {
76461,
},
["Garde-jambes vicieux en pyrium"] = {
76462,
},
["Heaume vicieux en pyrium"] = {
76463,
},
["Cuirasse vicieuse en pyrium"] = {
76464,
},
["Brassards vicieux ornés en pyrium"] = {
76465,
},
["Gantelets vicieux ornés en pyrium"] = {
76466,
},
["Ceinture vicieuse ornée en pyrium"] = {
76467,
},
["Bottes vicieuses ornées en pyrium"] = {
76468,
},
["Epaulières vicieuses ornées en pyrium"] = {
76469,
},
["Garde-jambes vicieux ornés en pyrium"] = {
76470,
},
["Heaume vicieux orné en pyrium"] = {
76471,
},
["Cuirasse vicieuse ornée en pyrium"] = {
76472,
},
["Lancelame d'obsidium"] = {
76474,
},
["Faux trésor"] = {
76488,
},
["Création d'un en-cas marin enchanté"] = {
76536,
},
["Lancer un en-cas marin"] = {
76550,
},
["Poser le crâne de drake"] = {
76559,
},
["Entrailles de crabe"] = {
76581,
},
["Déchirure du Vide"] = {
472696,
472852,
472859,
472866,
},
["Tambours du dieu tortue"] = {
76607,
},
["Assemblage du médaillon"] = {
76644,
},
["Lâcher l'appât"] = {
76694,
},
["Offrande"] = {
76724,
},
["Ouverture d'une cage de la Horde"] = {
76734,
},
["Appel de Blaithe"] = {
76759,
},
["Ouverture de la cage de la chasseresse Illiona"] = {
76762,
},
["Chaîne d'attache"] = {
76795,
},
["Bâton d'âme"] = {
76873,
},
["Dissoudre du minerai"] = {
76958,
},
["Racloir à incendicite"] = {
77020,
},
["Perturber le rituel"] = {
87026,
87142,
},
["Forcer l'armure"] = {
77231,
},
["Marteau d'étain"] = {
77275,
},
["Lame de la vierge combattante naz'jar"] = {
77292,
},
["Trousse de reproduction grossière"] = {
77295,
},
["Prison de Bien-né"] = {
77306,
},
["Réapprovisionnement en munitions"] = {
77313,
},
["Brûler le totem constricteur"] = {
77314,
},
["Marque de Sabot-Fendu"] = {
77327,
},
["Fusée de signal"] = {
77346,
},
["Examen"] = {
214263,
},
["Couteau de pierre"] = {
77380,
},
["Jet de pierre"] = {
163085,
185980,
},
["Préparer un derrick"] = {
77390,
},
["Une prière pour Aviana"] = {
77394,
},
["Poser le paquet de dynamite"] = {
77416,
},
["Collecte de granite carbonisé"] = {
77420,
},
["Lancer une caisse d'armes de l'Alliance"] = {
77526,
},
["Rituel de sang"] = {
187395,
},
["Surcharge de la pompe"] = {
77585,
},
["Sifflet à hippogriffe de Thal'darah"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Lancer une corde"] = {
77664,
398591,
},
["Tourbillon de feu"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Pierre de souffle"] = {
77671,
},
["Fumigène de sauvetage"] = {
77741,
},
["Ruée rugissante"] = {
441497,
441498,
},
["Carapace de Tortolla"] = {
77770,
},
["Donner une Rune de retour"] = {
77819,
},
["Creuser à la recherche d'artéfacts"] = {
77821,
},
["Étendard de l'Alliance"] = {
77935,
},
["Étendard de la Horde"] = {
77951,
},
["Armement de la mine"] = {
77976,
},
["Appât"] = {
78047,
81945,
},
["Pistage"] = {
474095,
},
["Renfort d'armure sauvage lourd"] = {
78166,
78437,
},
["Armure de jambe brûlée"] = {
78169,
78419,
},
["Armure de jambe crépusculaire"] = {
78170,
78420,
},
["Armure de jambe en écailles de dragon"] = {
78171,
78477,
},
["Armure de jambe calcinécaille"] = {
78172,
78478,
},
["Zéro absolu"] = {
334692,
},
["Invocation d’un œuf d’anguille explosif"] = {
78277,
78514,
},
["Dominer la créature"] = {
78287,
},
["Fouettez-les !"] = {
78315,
},
["Puissance du vaudou"] = {
78336,
},
["Souffler dans le cor de guerre kobold"] = {
78341,
},
["Bombe de gaz naturel"] = {
78348,
},
["Lance d'incendie"] = {
78363,
},
["Totem de détention d'Erunak"] = {
78365,
},
["Cape sauvage"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Brassards du tsunami"] = {
78388,
},
["Planter la bannière de Forgefer"] = {
78395,
},
["Ceinture du tsunami"] = {
78396,
},
["Brassards de la marque sombre"] = {
78398,
},
["Gants de la marque sombre"] = {
78399,
},
["Brassards liés au vent"] = {
78400,
},
["Gants liés au vent"] = {
78401,
},
["Brassards coque-rasoir"] = {
78402,
},
["Epaulières coque-rasoir"] = {
78404,
},
["Cape en écailles durcies"] = {
78405,
},
["Gants du tsunami"] = {
78406,
},
["Bottes de la marque sombre"] = {
78407,
},
["Bottes liées au vent"] = {
78408,
},
["Bottes coque-rasoir"] = {
78409,
},
["Bottes du tsunami"] = {
78410,
},
["Epaulières de la marque sombre"] = {
78411,
},
["Ceinture liée au vent"] = {
78413,
},
["Gants coque-rasoir"] = {
78414,
},
["Epaulières du tsunami"] = {
78415,
},
["Ceinture de la marque sombre"] = {
78416,
},
["Epaulières liées au vent"] = {
78417,
},
["Ceinture coque-rasoir"] = {
78418,
},
["Corselet du tsunami"] = {
78423,
},
["Heaume de la marque sombre"] = {
78424,
},
["Jambières liées au vent"] = {
78425,
},
["Heaume coque-rasoir"] = {
78426,
},
["Jambières du tsunami"] = {
78427,
},
["Corselet de la marque sombre"] = {
78428,
},
["Pansière liée au vent"] = {
78429,
},
["Jambières coque-rasoir"] = {
78430,
},
["Heaume du tsunami"] = {
78432,
},
["Jambières de la marque sombre"] = {
78433,
},
["Heaume lié au vent"] = {
78434,
},
["Pansière coque-rasoir"] = {
78435,
},
["Cuir sauvage lourd"] = {
78436,
},
["Cape des bêtes"] = {
78438,
},
["Cape de guerre"] = {
78439,
},
["Brassards vicieux en peau de wyrm"] = {
78444,
},
["Ceinture vicieuse en peau de wyrm"] = {
78445,
},
["Brassards vicieux en cuir"] = {
78446,
},
["Gants vicieux en cuir"] = {
78447,
},
["Brassards vicieux en calcinécailles"] = {
78448,
},
["Gants vicieux en calcinécailles"] = {
78449,
},
["Brassards vicieux en écailles de dragon"] = {
78450,
},
["Epaulières vicieuses en écailles de dragon"] = {
78451,
},
["Gants vicieux en peau de wyrm"] = {
78452,
},
["Bottes vicieuses en peau de wyrm"] = {
78453,
},
["Bottes vicieuses en cuir"] = {
78454,
},
["Epaulières vicieuses en cuir"] = {
78455,
},
["Bottes vicieuses en calcinécailles"] = {
78456,
},
["Ceinture vicieuse en calcinécailles"] = {
78457,
},
["Bottes vicieuses en écailles de dragon"] = {
78458,
},
["Gants vicieux en écailles de dragon"] = {
78459,
},
["Ceinture des murmures néfastes"] = {
78461,
},
["Écharpe foudrecuir"] = {
78462,
},
["Ceinture de vipère côtelée"] = {
78463,
},
["Epaulières vicieuses en peau de wyrm"] = {
78464,
},
["Plastron vicieux en peau de wyrm"] = {
78467,
},
["Ceinture vicieuse en cuir"] = {
78468,
},
["Heaume vicieux en cuir"] = {
78469,
},
["Epaulières vicieuses en calcinécailles"] = {
78470,
},
["Jambières vicieuses en calcinécailles"] = {
78471,
},
["Ceinture vicieuse en écailles de dragon"] = {
78473,
},
["Heaume vicieux en écailles de dragon"] = {
78474,
},
["Cape lame-de-rasoir"] = {
78475,
},
["Cape crépusculaire en écailles de dragon"] = {
78476,
},
["Jambières vicieuses en peau de wyrm"] = {
78479,
},
["Heaume vicieux en peau de wyrm"] = {
78480,
},
["Plastron vicieux en cuir"] = {
78481,
},
["Jambières vicieuses en cuir"] = {
78482,
},
["Plastron vicieux en calcinécailles"] = {
78483,
},
["Heaume vicieux en calcinécailles"] = {
78484,
},
["Jambières vicieuses en écailles de dragon"] = {
78485,
},
["Plastron vicieux en écailles de dragon"] = {
78486,
},
["Corselet de la fureur naturelle"] = {
78487,
},
["Pansière d'assassin"] = {
78488,
},
["Corselet crépusculaire en écailles"] = {
78489,
},
["Tunique tue-dragon"] = {
78490,
},
["Bombe de Forgefer"] = {
78499,
},
["Extraction de l'huile"] = {
78547,
},
["Jeter une torche"] = {
85600,
},
["Lasso à hippocampe"] = {
78612,
},
["Huile de pierre-profonde"] = {
78640,
},
["Arrestation"] = {
78628,
},
["Mini jouteur bleu"] = {
78683,
},
["Mini jouteur doré"] = {
78685,
},
["Potion mystérieuse"] = {
78778,
},
["Grenade de Bois-bouton"] = {
78811,
},
["Vomi projeté"] = {
78830,
},
["Flèche explosive d'Enohar"] = {
78838,
},
["Invocation d'un infirmier gobelin"] = {
78922,
},
["Bourse en peau contaminée"] = {
78978,
},
["Jambe de traquenuit écrasée"] = {
78979,
},
["Pâte de cerveau de hurleur"] = {
78980,
},
["Mixture démoniaque"] = {
78981,
78983,
},
["Réceptacle démoniaque"] = {
78982,
78984,
},
["Interrompre la transe de Marl"] = {
78985,
},
["Concentration"] = {
78993,
},
["Pierre runique de lien en phase"] = {
79045,
},
["Totem de miniaturisation de Valoren"] = {
79127,
},
["Bottes boum"] = {
79160,
},
["Grâce du marcheur des esprits"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Invocation de la maison de Lou"] = {
79262,
},
["Tambours Vengebroches"] = {
79402,
},
["Réveiller le golem des moissons"] = {
79436,
},
["Offrir du ragoût de la marche de l'Ouest"] = {
79450,
},
["Ventre plein"] = {
377087,
},
["Élixir fantôme"] = {
79468,
},
["Flacon de peau-d’acier"] = {
79469,
},
["Flacon de l’esprit draconique"] = {
79470,
},
["Flacon des vents"] = {
79471,
},
["Flacon de force titanesque"] = {
79472,
},
["Élixir du Naga"] = {
79474,
},
["Armure terrestre"] = {
79475,
},
["Puissance volcanique"] = {
79476,
},
["Élixir du cobra"] = {
79477,
},
["Élixir de la terre profonde"] = {
79480,
},
["Précision impossible"] = {
79481,
},
["Contrôle d'Akil'darah"] = {
79500,
},
["Torche à tiki"] = {
79513,
},
["Potion de dissimulation"] = {
79528,
},
["Inspection"] = {
1245439,
1246358,
},
["Lance"] = {
79572,
},
["Vision du passé"] = {
79586,
268209,
268370,
},
["Invocation du familier"] = {
126578,
},
["Venin sang-la-mort"] = {
79625,
},
["Vitesse puissante"] = {
79632,
},
["Agilité des Tol'vir"] = {
79633,
},
["Force du golem"] = {
79634,
},
["Élixir du maître"] = {
79635,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Grappin en élémentium"] = {
79688,
},
["Proclamation du Cercle terrestre"] = {
79715,
},
["Détruire un mécano-tank"] = {
79751,
},
["Factionnaire aveugle"] = {
79781,
},
["Brillant à chaussures"] = {
192930,
},
["Cible"] = {
80101,
},
["Brindille ardente"] = {
80108,
},
["Crâne gurubashi"] = {
80114,
},
["Asperger d'eau"] = {
80199,
},
["Bourse de nourriture à raptor"] = {
80210,
},
["Cor des Anciens"] = {
80230,
},
["Téléportation : Tréfonds"] = {
80256,
},
["Potion de découverte des trésors"] = {
80263,
},
["Potion d'illusion"] = {
80265,
},
["Briser la chaîne"] = {
80351,
},
["Déplacement temporel"] = {
299894,
},
["Illusion"] = {
131784,
},
["Pansement explosif"] = {
80413,
},
["Composite en cristal de jade"] = {
80462,
},
["Rituel de Shadra"] = {
80469,
},
["Potion de concentration"] = {
1246673,
},
["Élixir prismatique"] = {
134873,
},
["Potion de soins mythique"] = {
80498,
},
["Invocation de composite en cristal de jade"] = {
80524,
},
["Crève-armure"] = {
80532,
},
["Appât ver"] = {
80534,
1250232,
},
["Invocation d'un adversaire gurubashi"] = {
80598,
82594,
},
["Découper la lotte royale"] = {
80615,
},
["Cœur froid"] = {
288424,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Composants pour éboulement"] = {
80675,
},
["Contrôle d'un Ettin"] = {
80704,
},
["Tarte à la boue de la marche de l'Ouest"] = {
80760,
},
["Nourrir un bec-rasoir apprivoisé"] = {
80782,
},
["Appât œil de cerf"] = {
80868,
},
["Libération de Danforth"] = {
80887,
},
["Couteau à découper de Razgar"] = {
80948,
},
["Tuer les poissons-pierre dorés"] = {
80962,
},
["Fétiche de Chabal"] = {
80985,
},
["Trousse de soins de Veine-profonde"] = {
80987,
},
["Rallier une fée fléchetteuse"] = {
80989,
},
["Rallier un géant des montagnes sauvage"] = {
80995,
},
["Ferpoil"] = {
426512,
},
["Efflorescence"] = {
220184,
},
["Paquetage de la compagnie Bravo"] = {
82580,
82587,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Ouverture de l’enclos de Rochenoire"] = {
81515,
},
["Déverrouillage du Garde d'Ilgalar"] = {
81776,
},
["Update Interactions"] = {
81882,
107829,
161006,
},
["Lunette gnome à rayons-X"] = {
81932,
},
["Détecteur de menace R19"] = {
81933,
},
["Kit de suppression de cran de sécurité"] = {
81934,
},
["Destructeur de monde personnel"] = {
81937,
},
["Appel de Stalvan"] = {
82029,
},
["Totem de feu de Minelor"] = {
82044,
},
["Ampoule de Harris"] = {
82058,
},
["Compagnon mécanique démilitarisé"] = {
82173,
},
["Nuage d'encens apaisant"] = {
82194,
},
["Ingénieur subalterne"] = {
82204,
},
["Boulons explosifs"] = {
82207,
},
["Update Phase Shift"] = {
82238,
},
["Frapper le cristal de résonance"] = {
82260,
},
["Invocation d'Emerine"] = {
82269,
},
["Fétiche de Maywiki"] = {
82540,
},
["Découper la viande"] = {
82563,
},
["Petit dragon en élémentium"] = {
82645,
},
["Téléportation avec erreur"] = {
82674,
},
["La hache de la fracture terrestre"] = {
82747,
},
["Déguisement de plante astucieux"] = {
82788,
},
["Phéromones de Murloc puissantes"] = {
82799,
},
["Grenade"] = {
83108,
},
["Placer le baril de Dithers"] = {
83176,
},
["Freeing Slave"] = {
83522,
},
["Evocation draconique"] = {
83660,
},
["Caisse trogg"] = {
83699,
},
["Remplir un sac de croissance-miracle verlok"] = {
83792,
},
["Placer la viande de basilisque"] = {
83851,
},
["Arrêter un portail"] = {
83883,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Placer la bannière du Cercle terrestre"] = {
83934,
},
["Flammes dansantes"] = {
246654,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Appel aux armes"] = {
356684,
364858,
},
["Invocation de totem déchargé"] = {
84169,
},
["Suite de Marchands"] = {
84193,
},
["Glyphe de déviation"] = {
84212,
},
["Ingéniosité gnome"] = {
84213,
194543,
},
["Griffe rampante"] = {
84263,
},
["Baril de poudre"] = {
388319,
},
["Paquet explosif d'hydroglycérine volatile"] = {
84340,
},
["Plumerang"] = {
84342,
225762,
},
["Rayon à Relations"] = {
84343,
},
["Flammes crépitantes"] = {
219832,
},
["Encensoir sacré"] = {
84375,
},
["Bénédiction d'Uther"] = {
85752,
},
["Assassin en carton"] = {
84425,
},
["Appât rotatif chauffé"] = {
95244,
},
["Création de la hampe des étoiles"] = {
84446,
},
["Gravillon"] = {
84492,
},
["Tonneau de bière explosive"] = {
84514,
},
["Fanatisme"] = {
278615,
},
["Raptor fossilisé"] = {
84751,
},
["Jeune raptor fossilisé"] = {
84752,
},
["Maîtrise du bouclier"] = {
184927,
},
["Brise-pierre"] = {
405075,
},
["Artéfacts shu'halo"] = {
84925,
},
["Graine de Rayne"] = {
84964,
},
["Appel de la victoire"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Appel de la domination"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
339536,
},
["Appel de la conquête"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Vague de conquête"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Vague de domination"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Vague de victoire"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Déguisement de sectateur de la mort"] = {
85141,
},
["Recueillir un échantillon liquide"] = {
85144,
},
["Enterrer la lame"] = {
85252,
},
["Epreuves de la crypte"] = {
85308,
},
["Invocation de portail"] = {
389588,
},
["Surprise de la boîte-cadeau de Landro"] = {
85325,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Souffle de poisson-globe"] = {
91722,
},
["Planter la graine de rubis"] = {
85389,
},
["Fusée de Crépuscaile"] = {
85431,
},
["Marche de la mort"] = {
235556,
},
["Fusée d'artillerie"] = {
85478,
85481,
},
["Invocation de Luxuriance étouffante"] = {
85551,
},
["Invocation d'un puits de lumière d'Argent"] = {
85590,
},
["Pierre de foyer de Gidwin"] = {
85609,
},
["Tarot d'alchimiste"] = {
85621,
85857,
85858,
85859,
85860,
},
["Steak haché spécial de Yance"] = {
85624,
},
["Vue saphir"] = {
85697,
},
["Signal d'attaque"] = {
85720,
},
["Invocation de Heth'Jatar"] = {
85784,
},
["Réparations"] = {
333690,
},
["Suite de Volcans"] = {
86043,
},
["Brise apaisante"] = {
184907,
},
["Suite d'Ouragans"] = {
86217,
},
["Suite de Séisme"] = {
86229,
},
["Traque"] = {
1305858,
1306258,
1306275,
},
["Suite de Tsunamis"] = {
86241,
},
["Activation de la balise de téléportation"] = {
86264,
},
["Divination"] = {
86382,
},
["Démontage"] = {
86416,
},
["Dégommage de bouc"] = {
86425,
},
["La hache en élémentium"] = {
86466,
},
["Eau de vie"] = {
86499,
},
["Limon en origami"] = {
86644,
89211,
},
["Rocher en origami"] = {
86645,
89201,
},
["Scarabée en origami"] = {
86646,
89188,
},
["Lire la proclamation du roi"] = {
86767,
},
["Énergie sauvage"] = {
1225834,
},
["Arrestation d'un sectateur"] = {
86839,
87355,
},
["Calligraphie du quartz incassable"] = {
86847,
},
["Calligraphie supérieure du quartz incassable"] = {
86854,
},
["Collecte"] = {
218934,
262151,
301161,
1315312,
1315317,
1315318,
1315319,
},
["Commande du portail de feu"] = {
86873,
},
["Calligraphie de la magnétite chargée"] = {
86898,
},
["Calligraphie supérieure de la magnétite chargée"] = {
86899,
},
["Calligraphie de la pierre dentelée"] = {
86900,
},
["Calligraphie supérieure de la pierre dentelée"] = {
86901,
},
["Calligraphie du cristal fracassé"] = {
86909,
},
["Calligraphie supérieure du cristal fracassé"] = {
86907,
},
["Lire le journal"] = {
86939,
},
["Rituel des portails"] = {
86986,
87149,
},
["Summon Holographic Projector"] = {
87020,
},
["Triklomoteur gobelin"] = {
87090,
},
["Triklomoteur turbo gobelin"] = {
87091,
},
["Lire la proclamation du chef de guerre"] = {
87140,
},
["Bannière de l’Alliance"] = {
133808,
},
["Has Water Bucket"] = {
87268,
},
["Marqué pour être récupéré"] = {
87293,
87296,
},
["Cor de Ramkahen"] = {
87298,
},
["Mini Aile de mort"] = {
87344,
},
["Brouilleur de commandes mécaniques"] = {
87368,
},
["Création d'un mécanisme d'activation des titans"] = {
87585,
},
["Activer le gardien"] = {
87623,
},
["Gâteau de la chance"] = {
88019,
},
["Festin de dragon grillé"] = {
87643,
88011,
},
["Magnifique festin de fruits de mer"] = {
87644,
88036,
},
["Appât à plumes"] = {
87646,
88017,
},
["Espresso brûlétoile"] = {
87648,
88045,
},
["Satisfait"] = {
87649,
},
["Manger l'œuf"] = {
87863,
},
["Festin de barbecue gobelin"] = {
87915,
},
["Utiliser le C.A.P.B."] = {
87996,
},
["Pain de sébaste"] = {
88003,
},
["Foie frais de basilic"] = {
88004,
},
["Crocilisque à la bière"] = {
88005,
},
["Aqua-vite claquargent"] = {
88026,
},
["Truite de montagne grillée"] = {
88012,
},
["Cookie au chocolat"] = {
88013,
},
["Crocilisque en gratin"] = {
88014,
},
["Queue de sagerelle délicieuse"] = {
88016,
},
["Friture de poisson"] = {
88018,
},
["Dragon grillé"] = {
88020,
},
["Soupe de fruits de mer copieuse"] = {
88021,
},
["Eau-de-vie des Hautes-terres"] = {
88022,
},
["Filet d'écaille-de-lave"] = {
88024,
},
["Minestrone d'écaille-de-lave"] = {
88025,
},
["Rôdeur légèrement grillé"] = {
88028,
},
["Plat de rôdeur"] = {
88030,
},
["Eperlan sauce champignons"] = {
88031,
},
["Guppy mariné"] = {
88033,
},
["Sushi de ventre-noir"] = {
88034,
},
["Œil salé"] = {
88035,
},
["Crabe assaisonné"] = {
88037,
},
["Tête de sagerelle coupée"] = {
88039,
},
["Brochette d'anguille"] = {
88042,
},
["Thé glacé du grand Sud"] = {
88044,
},
["Tortue braisée tendre"] = {
88046,
},
["Gumbo crête-blanche"] = {
88047,
},
["Uniforme de troupier rénové"] = {
88236,
},
["Voler du miel"] = {
88254,
},
["Création de tripetricine du Crépuscule"] = {
88259,
},
["Sac à diablotin enchanté"] = {
88354,
},
["Drake de pierre volcanique"] = {
88331,
},
["Drake du vent d'Est"] = {
88335,
},
["Téléportation : Tol Barad"] = {
89597,
89598,
},
["Remplir le flacon de la Fournaise"] = {
88418,
},
["Des abeilles ! DES ABEILLES !"] = {
173102,
},
["Détecteur de métaux aimanté"] = {
88434,
},
["Dans un autre plan"] = {
88438,
},
["Appâter"] = {
88449,
123799,
377850,
},
["Cryo-canon Gel-glace"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Moisson"] = {
474631,
},
["Tripetricine consacrée"] = {
88547,
},
["Déverrouillage du coffre de la caravane du Crépuscule"] = {
88553,
},
["Brûler le foin"] = {
88646,
},
["Entaille de Tichondrius"] = {
88697,
},
["Herbouflage"] = {
88728,
},
["Drake de pierre phosphorescent"] = {
88718,
},
["Drake du vent d'Ouest"] = {
88741,
},
["Drake du vent du Nord"] = {
88742,
},
["Drake du vent du Sud"] = {
88744,
},
["Drake de pierre vitrifiée"] = {
88746,
},
["Champignon sauvage"] = {
361724,
},
["Dromadaire brun"] = {
88748,
},
["Dromadaire fauve"] = {
88749,
},
["Dromadaire gris"] = {
88750,
},
["Déguisement de la barricade"] = {
88796,
},
["Venin drainant"] = {
88882,
},
["Crochets de chasseur de wyrm"] = {
88914,
},
["Annulateur élémentaire"] = {
88928,
},
["Monde des esprits"] = {
155161,
188023,
},
["Lumière purificatrice"] = {
88983,
},
["Phénix sombre"] = {
88990,
},
["Flamme de la mère"] = {
89008,
},
["Jeune phénix sombre"] = {
89039,
},
["Larme d'Alexstrasza"] = {
89040,
},
["Projecteur de Tol Barad"] = {
89054,
},
["Potion de soins de Baradin"] = {
89078,
},
["Potion de mana de Baradin"] = {
89083,
},
["Volcan"] = {
89088,
},
["Pelle"] = {
89089,
},
["7e onglet de la banque de guilde"] = {
89145,
},
["8e onglet de la banque de guilde"] = {
89146,
},
["Bandeau de Hante-stupre"] = {
89151,
},
["Puissant tremblement de terre"] = {
89181,
},
["Déguisement de Rochenoire"] = {
89261,
},
["Montrer le marqueur d'oreille"] = {
89297,
},
["Orbe des étoiles"] = {
89314,
},
["Restaurer un vélin"] = {
89375,
},
["Remplir la fiole"] = {
89402,
385010,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Verser de l'eau de puits de lune"] = {
89406,
},
["Maillet !"] = {
89431,
},
["Barbillon de scorpide acéré"] = {
89447,
},
["Mouette de Rouillemont"] = {
89472,
},
["Cor des implorateurs"] = {
89477,
},
["Etendard de bataille de guilde"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Perce-drake d'épaule"] = {
89557,
},
["Casse-tête de discipline rochenoire"] = {
89562,
},
["Bandage de Tol Barad"] = {
89595,
},
["Invocation d'arc-en-ciel"] = {
89622,
},
["Boum papa"] = {
89637,
},
["Bébé tatou"] = {
89670,
},
["Collecte de spécimens"] = {
89752,
},
["Scie-worg"] = {
89776,
},
["Brûler le livre du Crépuscule"] = {
89777,
},
["Éclat de météore"] = {
245729,
265353,
},
["Méga-fusée"] = {
89809,
},
["Bâtonnet d'Helcular"] = {
89821,
},
["Attraper un ballon de naphte"] = {
89822,
},
["Huiler un déchiqueteur"] = {
89828,
},
["Recommandation des Gardiens de Baradin"] = {
89835,
},
["Recommandation du Poing de Hurlenfer"] = {
89836,
},
["Lancer une bombe"] = {
89892,
},
["Souffle de Cénarius"] = {
89914,
},
["Indomptable"] = {
108007,
109785,
109786,
},
["Appel du Vol draconique rouge"] = {
90079,
},
["Capturer un feu follet"] = {
90114,
90156,
},
["Voile des Faiseurs"] = {
90139,
},
["Floraison"] = {
126605,
176160,
},
["Send Event 27246"] = {
90283,
},
["Libérer le garde du feu"] = {
90292,
},
["Détruire l'arme"] = {
90332,
},
["Empoisonner les réserves de grain"] = {
90417,
},
["Marées déferlantes"] = {
278713,
},
["Gnome mécanique"] = {
90523,
},
["Roi doré"] = {
90621,
},
["Renardeau"] = {
90637,
},
["Bénédiction de Brunaurore"] = {
90679,
},
["Etendard de bataille des Gardiens de Baradin"] = {
90687,
},
["Etendard de bataille du Poing de Hurlenfer"] = {
90688,
},
["Fléchier de l'esprit"] = {
90842,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Appel d’une banshee"] = {
90976,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Sablier ensorcelant"] = {
90888,
},
["Fureur des Terrestres"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Baiser de la mort"] = {
336133,
},
["Vrilles de ténèbres"] = {
90899,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Vents morts"] = {
90986,
},
["Arrivée des Naaru"] = {
91752,
},
["Crescendo de souffrance"] = {
91003,
},
["Chant de chagrin"] = {
90998,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Puissance de l'âme"] = {
91019,
},
["Révélation"] = {
331998,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Jugement du cœur"] = {
91041,
92328,
},
["Invocation de Mau'ari"] = {
91073,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Placer un destructeur de poche gobelin"] = {
91085,
},
["Léviathan"] = {
91135,
179830,
},
["Sagesse du léviathan"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Larmes purificatrices"] = {
91140,
},
["Chantepluie"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Ame expansive"] = {
91155,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["La fille de l'aubergiste"] = {
94719,
},
["Ecusson de vaillance de Ramkahen"] = {
91290,
},
["Coquille d'œuf"] = {
91296,
91308,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Tache aveugle"] = {
91322,
92331,
},
["Force athlétique"] = {
91336,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Bénédiction du chasse-marée"] = {
91340,
},
["Minuscule araignée de schiste"] = {
91343,
},
["Bataille !"] = {
91344,
},
["Favori"] = {
91345,
},
["Polarisation"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Item - Proc Strength"] = {
91361,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Encouragé"] = {
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Prouesses au combat"] = {
91374,
91376,
},
["Servir de l'eau"] = {
91400,
},
["Surcharge de totem"] = {
91647,
},
["Fontaine de la connaissance"] = {
91743,
},
["Carillon à vent"] = {
91749,
},
["Recevoir la Bénédiction du Dieu très ancien"] = {
91754,
},
["Murmure"] = {
91756,
},
["Subir la transformation"] = {
91760,
},
["Forme de feu follet"] = {
91771,
},
["Placer les explosifs de Flintlocke"] = {
91787,
},
["Frisson de la victoire"] = {
91828,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Fureur forgée"] = {
91836,
},
["Ping Signal Flare"] = {
91957,
},
["Placer les explosifs de Tocant"] = {
91976,
},
["Cancel Trap Aura"] = {
92028,
},
["Puissance de focalisation"] = {
92045,
},
["Clé finale"] = {
92093,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
},
["Agile"] = {
92071,
107947,
109714,
109715,
},
["Grâce"] = {
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Grâce du héraut"] = {
92088,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Vitesse de la pensée"] = {
92098,
92099,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Enigme"] = {
92123,
},
["Balafre ardente"] = {
1249338,
},
["Tempête de scarabées"] = {
92146,
},
["Char d'assaut qiraji bleu marine"] = {
92155,
},
["Préparé mentalement"] = {
92162,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Carapace durcie"] = {
129787,
},
["Grande robustesse"] = {
92172,
},
["Adaptation carcinisée"] = {
92175,
},
["Plaque en plomb"] = {
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Robustesse fabuleuse"] = {
92186,
92187,
1256126,
},
["Maître des lames"] = {
92199,
92200,
},
["Duelliste"] = {
92207,
},
["Item - Proc Dodge"] = {
92209,
},
["Souvenir d'invincibilité"] = {
92213,
92357,
},
["Image d'immortalité"] = {
92222,
},
["Palefroi spectral"] = {
92231,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Bande d'explosion"] = {
92245,
},
["Item - Collecting Mana"] = {
92272,
},
["Poney gonflable d'urgence"] = {
92317,
},
["Invocation d'un fantassin mort"] = {
92336,
},
["Invocation d'un grunt mort"] = {
92337,
},
["Page de guilde"] = {
92395,
92396,
},
["Héraut de guilde"] = {
92397,
92398,
},
["Faire détoner le mana"] = {
92601,
},
["Chaudron de bataille"] = {
92643,
92649,
},
["Grand chaudron de bataille"] = {
92688,
92712,
},
["Flacon de combat"] = {
92679,
},
["Placer une Toquante de Ricket"] = {
92786,
},
["Beau chapeau de Burgy Cœur-noir"] = {
93095,
},
["Étreinte de la Lumière"] = {
95216,
},
["Joute contre les moulins à vent"] = {
93225,
},
["Dernier souffle"] = {
93229,
},
["Cor du traître"] = {
93248,
},
["Drake de grès"] = {
93326,
},
["Fiole des sables"] = {
93328,
},
["Champion de Ramkahen"] = {
93337,
},
["Champion du Cercle terrestre"] = {
93339,
},
["Champion des Gardiens d'Hyjal"] = {
93341,
},
["Champion de Therazane"] = {
93347,
},
["Champion du clan Marteau-Hardi"] = {
93368,
},
["Fermer l'octachore"] = {
93392,
},
["Update Zone Auras"] = {
93425,
344479,
},
["Retour auprès de Haleh"] = {
93445,
},
["Mini XT de Landro"] = {
93624,
},
["Sursis à l'exécution"] = {
96988,
97145,
},
["Sables du temps"] = {
225124,
246822,
246874,
},
["Drake tacheté"] = {
93623,
},
["Feu de camp sinistre"] = {
93636,
},
["Annihilateur kor'kron"] = {
93644,
},
["M. Boustifs"] = {
93739,
},
["Compliments de Benêt"] = {
93749,
},
["Enclos à pygmée de Sullah"] = {
93753,
},
["Appât à hyène"] = {
93770,
},
["Egalisation du point de vue"] = {
93773,
},
["Oreiller"] = {
93791,
},
["Champion de Hurlevent"] = {
93795,
},
["Champion de Forgefer"] = {
93805,
},
["Champion de Darnassus"] = {
93806,
},
["Champion de l'Exodar"] = {
93811,
},
["Petite flamouche"] = {
93813,
},
["Bubulle"] = {
93815,
122748,
412389,
437600,
},
["Champion de Gilnéas"] = {
93816,
},
["Vroum l'escargot"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Champion de Gnomeregan"] = {
93821,
},
["Tournesol chantant"] = {
93823,
},
["Champion d'Orgrimmar"] = {
93825,
},
["Champion des Sombrelances"] = {
93827,
},
["Champion de Lune-d’Argent"] = {
93828,
},
["Champion de Baille-Fonds"] = {
93830,
},
["Lanterne enchantée"] = {
93836,
93841,
},
["Lampe magique"] = {
93837,
93843,
},
["Géode en élémentium"] = {
93838,
},
["Update Zone Auras and Phase Shift"] = {
105815,
},
["Dummy Self"] = {
294870,
},
["Tour"] = {
353661,
},
["Mortibus"] = {
94070,
},
["Champion du clan Gueule-de-dragon"] = {
94158,
},
["Flacon de l’eau courante"] = {
94160,
},
["Place Swoop Egg"] = {
94215,
},
["Entraver un dromadaire"] = {
94428,
},
["Champion de Fossoyeuse"] = {
94462,
},
["Champion des Pitons-du-Tonnerre"] = {
94463,
},
["Condensateur électrostatique"] = {
94559,
},
["Danse des épées"] = {
94690,
},
["Tranche-gorge en élémentium"] = {
94718,
},
["Écrase-cervelle en élémentium forgé"] = {
94732,
},
["Breuvage de seigneur du Feu"] = {
94826,
},
["Déguisement d'œuf"] = {
95035,
},
["Vision par-delà la vision"] = {
95061,
},
["Petit de Rhea"] = {
95185,
},
["Réducteur de Torsaclef"] = {
95227,
},
["+3 en minage"] = {
95521,
},
["Seuil d'interruption de peur augmenté"] = {
95677,
},
["Au plus profond de la nuit"] = {
95678,
127890,
},
["Topaze de braise obstinée"] = {
95754,
},
["Topaze de braise transparente"] = {
95755,
},
["Topaze de braise resplendissante"] = {
95756,
},
["Bébé sélénien"] = {
95786,
95909,
247429,
},
["Mini Ragnaros"] = {
95787,
},
["Nettoyeur de bonbons"] = {
95853,
},
["Ouverture du coffre de la Horde englouti"] = {
95864,
},
["Foudre en bouteille"] = {
95870,
},
["Aimant à météores"] = {
95871,
},
["Flammes immortelles"] = {
95872,
},
["Mots incendiaires"] = {
95874,
235007,
},
["Etincelle au cœur"] = {
95875,
},
["Chanson de La-La"] = {
95877,
},
["Estomac du dévoreur"] = {
95879,
},
["Montre d'émissaire"] = {
95880,
},
["Cadeau d'Omarion"] = {
95881,
},
["Mandibule du seigneur-du-dessous"] = {
95882,
},
["Cancel See Invis"] = {
99648,
},
["Agent extincteur"] = {
95964,
96022,
},
["Nourrir le bébé sabre-d'hiver"] = {
95968,
95994,
},
["Invocation du bébé de Berceau-de-l’Hiver"] = {
95971,
},
["+12 à la compétence de pêche"] = {
96043,
},
["Assembler le jouet sabre-d’hiver"] = {
96048,
},
["Lancer le jouet sabre-d’hiver"] = {
96059,
},
["Nourri"] = {
96087,
123803,
},
["Siphonner le naphte"] = {
96107,
},
["Déploiement de la bouée"] = {
96125,
},
["Murgouilla brûlant"] = {
96133,
},
["Augmentation de la portée de Sarments"] = {
96148,
},
["Coquille d'œuf corrompu"] = {
96173,
},
["Emeraude de rêve vive"] = {
96226,
},
["Calligraphie supérieure d'intelligence vicieuse"] = {
96249,
},
["Calligraphie supérieure de force vicieuse"] = {
96250,
},
["Calligraphie supérieure d'agilité vicieuse"] = {
96251,
},
["Diamant ombresprit agile"] = {
96255,
},
["Diamant ombresprit réverbérant"] = {
96256,
},
["Diamant ombresprit ardent"] = {
96257,
},
["+1 à la compétence de pêche"] = {
96285,
},
["Ligne de pêche renforcée"] = {
96286,
},
["Médaillon hanté de Kalytha"] = {
96312,
},
["Pierre de foyer de héros"] = {
96333,
},
["Pierre de foyer de vétéran"] = {
96334,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Rênes ignifugés"] = {
96354,
},
["Raptor razzashi cuirassé"] = {
96491,
},
["Panthère zulienne rapide"] = {
96499,
},
["Faucon-dragon amani"] = {
96503,
},
["Yeux de serpent"] = {
275846,
},
["Bébé panthère"] = {
96571,
},
["Recherche"] = {
381410,
},
["Lancer de poison"] = {
196039,
},
["Lichette de Landro"] = {
96817,
},
["Bébé sabre-de-nuit"] = {
96819,
},
["Utiliser le lot de deux cerfs-volants dragons"] = {
96864,
97584,
},
["Feu focalisé"] = {
278531,
},
["Poids d'une plume"] = {
96879,
97117,
},
["Vider la balance"] = {
96880,
},
["Condensateur de foudre à pulsation variable"] = {
96887,
97119,
},
["Affameur"] = {
96910,
97126,
},
["Carapace de Tooga"] = {
96919,
},
["Appareil de Khaz'goroth"] = {
96924,
},
["Bénédiction de Khaz'goroth"] = {
96934,
97127,
},
["Rouet du destin"] = {
96947,
97130,
},
["Focalisation nécromantique"] = {
96963,
97132,
},
["Œil de la puissance flamboyante"] = {
96967,
97137,
},
["Restabilisateur de matrice"] = {
96976,
97138,
},
["Calice d’accélération"] = {
96981,
97143,
},
["Marque du seigneur de Feu"] = {
97007,
97146,
},
["Quintessence embrasée"] = {
97008,
97176,
},
["Graine ancienne pétrifiée"] = {
97009,
97177,
},
["Essence de la flamme éternelle"] = {
97010,
97179,
},
["Bâton du gardien"] = {
97012,
},
["Manger un cône de froid"] = {
97020,
97602,
},
["Masque d'elfe de sang (F)"] = {
97026,
},
["Masque d'elfe de sang (H)"] = {
97030,
},
["Masque de Draeneï (F)"] = {
97033,
},
["Masque de Draeneï (H)"] = {
97034,
},
["Masque de Naine"] = {
97035,
},
["Masque de Nain"] = {
97054,
},
["Masque de Gnome (F)"] = {
97055,
},
["Masque de Gnome (H)"] = {
97056,
},
["Masque de gobeline"] = {
97057,
},
["Masque de gobelin"] = {
97058,
},
["Masque d'Humaine"] = {
97059,
},
["Masque d'Humain"] = {
97061,
},
["Masque d’Elfe de la nuit (F)"] = {
97062,
},
["Masque d’Elfe de la nuit (H)"] = {
97063,
},
["Masque d'Orque"] = {
97096,
},
["Masque d'orc"] = {
97097,
},
["Masque de Taurène"] = {
97107,
},
["Masque de Tauren"] = {
97108,
},
["Masque de Trollesse"] = {
97109,
},
["Masque de Troll"] = {
97111,
},
["Masque de morte-vivante"] = {
97112,
},
["Masque de Mort-vivant"] = {
97113,
},
["Masque de worgen (F)"] = {
97115,
},
["Masque de worgen (H)"] = {
97116,
},
["Masque de Murloc (F)"] = {
97150,
},
["Masque de Murloc (H)"] = {
97159,
},
["Masque de Naga (F)"] = {
97162,
},
["Masque de Naga (H)"] = {
97163,
},
["Masque d'ogresse"] = {
97165,
},
["Masque d'ogre"] = {
97166,
},
["Masque de Vrykule"] = {
97167,
},
["Masque de Vrykul"] = {
97169,
},
["Plume de la reine oiseau"] = {
97241,
97324,
},
["Champion de guilde"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Hippogriffe gardeflamme"] = {
97359,
},
["Barre d'attache de la compagnie"] = {
97394,
},
["Faucon de feu sang-pur"] = {
97493,
},
["Faucon de gangrefeu"] = {
97501,
},
["Bénédiction d'Aessina"] = {
97517,
},
["Pyrite"] = {
97555,
},
["Faucon de feu corrompu"] = {
97560,
},
["Raptor sauvage"] = {
97581,
},
["Bébé de Berceau-de-l’Hiver"] = {
97638,
},
["Baume enchanté"] = {
97670,
},
["Œil intemporel"] = {
97708,
},
["Jeune flagellant"] = {
97779,
},
["Lance-fusée"] = {
230007,
230342,
268951,
},
["Touché par le Vide"] = {
1264426,
},
["[DND] Ring Master"] = {
97866,
},
["Gambettes"] = {
98079,
},
["Lancer le rat"] = {
98181,
},
["Ours de bataille amani"] = {
98204,
},
["A un rat"] = {
98208,
},
["La Pilule amère"] = {
98261,
},
["Faim ardente"] = {
364454,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Tête d’azurette coupée"] = {
98414,
},
["Corne à boire vrykule"] = {
98444,
},
["Emprisonné dans l’ambre"] = {
98445,
},
["Tambour de guerre hanté"] = {
98447,
},
["Thermomètre de Tholo"] = {
98511,
},
["Jeune pterreurdactyle"] = {
98571,
},
["Figurine vaudou"] = {
98587,
},
["Recueillir de l’essence de l’Aile-du-Néant"] = {
98592,
},
["Aiguillon à zoziau"] = {
98628,
},
["Œuf de faucon de feu"] = {
98638,
},
["Boîte gazouilleuse"] = {
98681,
},
["Hippocampe assujetti"] = {
98718,
},
["Gardien ailé"] = {
98727,
},
["Bébé gardien"] = {
98736,
},
["Flotteur en verre"] = {
98849,
},
["Bague de punisseur"] = {
98921,
},
["Cœur de feu"] = {
126260,
},
["Invocation d’un ballon vert"] = {
99104,
},
["Flamme de cautérisation"] = {
405068,
405098,
},
["Invocation d'un ballon jaune"] = {
99159,
},
["Météore en fusion"] = {
333167,
},
["Druide des flammes"] = {
99245,
99246,
},
["Rocher en fusion"] = {
402380,
402436,
402442,
402449,
},
["Nourrir le ver à soie"] = {
99294,
},
["Fracasser la porte"] = {
313978,
},
["Proposer des côtelettes"] = {
99307,
},
["Cuisiner des côtes"] = {
99309,
},
["Appât ver de cadavre"] = {
99315,
},
["Découper le poisson-chat géant"] = {
99334,
},
["Restauration crépusculaire"] = {
339547,
},
["Exposer le jeune gueule-de-fer"] = {
99429,
},
["Nourrir Glapie"] = {
99431,
},
["Ardeur épuisante"] = {
220280,
},
["Appât de Grimnur"] = {
99435,
},
["Découper le tétra cavernicole aveugle"] = {
99438,
},
["Garde-mains en élémentium éternels"] = {
99440,
},
["Gantelets de la flamme sacrée"] = {
99441,
},
["Gants de feu draconique"] = {
99443,
},
["Gants de la flamme impitoyable"] = {
99445,
},
["Étreintes du mal"] = {
99446,
},
["Gants célestes de la Lune"] = {
99447,
},
["Poignes de réalité altérée"] = {
99448,
},
["Mitaines infernales de don Tayo"] = {
99449,
},
["Bottes de guerre de seigneurs puissants"] = {
99452,
},
["Bottes miroitantes"] = {
99453,
},
["Bottes de forge-braise en élémentium"] = {
99454,
},
["Solerets terrestres en écailles"] = {
99455,
},
["Bottillons du feu éteint"] = {
99456,
},
["Bottines de l’art"] = {
99457,
},
["Grolles éthériennes"] = {
99458,
},
["Brodequins de rêves infinis"] = {
99459,
},
["Bottes de la flamme noire"] = {
99460,
},
["Mue"] = {
1303586,
},
["Création d’un Appât-matic gnome"] = {
99474,
},
["Proposer des rations"] = {
99479,
},
["Scintillement"] = {
127569,
},
["Ouverture d’une pomme de pin de Mulgore"] = {
99500,
},
["Lancer une grenouille"] = {
99508,
},
["Simuler la présence de l’Alliance"] = {
99511,
},
["Cuire du pain de Mulgore épicé"] = {
99512,
},
["Jeune hippogriffe cénarien"] = {
99578,
},
["Ronge-bois de Flintlocke"] = {
99623,
100587,
},
["Brise-cervelle"] = {
99652,
},
["Sorcelame en élémentium ouvragé"] = {
99653,
},
["Marteau en élémentium de Sancteforge"] = {
99654,
},
["Scalpeur à tranchant d’élémentium"] = {
99655,
},
["Sorcegarde en pyrium"] = {
99656,
},
["Gardien incassable"] = {
99657,
},
["Lame-de-mort en élémentium ouvragé"] = {
99658,
},
["Chaise champignon"] = {
99659,
},
["Moissonneur du chasseur de sorcières"] = {
99660,
},
["Ourson d’Hyjal"] = {
99663,
},
["Flagellant cramoisi"] = {
99668,
},
["Appel de Mylune"] = {
99732,
},
["Petit homme d’osier"] = {
99767,
},
["Lancer de tronc"] = {
99915,
193346,
203689,
400788,
},
["Costume de sprotchelin"] = {
99976,
},
["Trampoline"] = {
99985,
},
["Aura de Gonflé à bloc"] = {
100309,
},
["Palefroi de guerre vicieux"] = {
100332,
},
["Loup de guerre vicieux"] = {
100333,
},
["Chanson festive"] = {
100343,
},
["Nourriture des Bienfaits"] = {
100365,
100374,
100376,
100379,
},
["Invocation d’un puits de lune"] = {
100612,
},
["Focalisateur en pyrocoque déchargé"] = {
100463,
},
["Focalisateur en rhyolite déchargé"] = {
100464,
},
["Focalisateur chitineux déchargé"] = {
100465,
},
["Focalisateur en pierrebraise déchargé"] = {
100466,
},
["Placer le focalisateur en rhyolite déchargé"] = {
100475,
},
["Placer le focalisateur en pierrebraise déchargé"] = {
100488,
},
["Placer le focalisateur chitineux déchargé"] = {
100489,
},
["Placer le focalisateur en pyrocoque déchargé"] = {
100491,
},
["Ouverture du portail de feu"] = {
100528,
101067,
101068,
101069,
},
["Mini Tarecgosa"] = {
100576,
},
["Sacoche de scribe royal"] = {
100583,
},
["Sac de gemmes en soie luxueuse"] = {
100585,
},
["Sac de mineur à triple renfort"] = {
100586,
},
["Caisse flippante"] = {
100684,
},
["Perforeuse à impact extrême"] = {
100687,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Commission de recommandation de Gilnéas"] = {
100764,
},
["Commission de recommandation de Baille-Fonds"] = {
100765,
},
["Collectionneur de trophées"] = {
100775,
},
["Master Whisper Aura"] = {
100785,
},
["Master Whisper Aura II"] = {
100873,
},
["8e anniversaire de WoW"] = {
100951,
},
["Poney de bât"] = {
100959,
},
["Noisette"] = {
100970,
},
["Colère de Tarecgosa"] = {
101056,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Médaillon de Leyara"] = {
101184,
},
["Drake du Crépuscule du gladiateur vicieux"] = {
101282,
},
["Kaliri brillant"] = {
101424,
},
["Invocation d'eaux jaillissantes"] = {
101492,
},
["Poisson-globe violet"] = {
101493,
},
["Étoile de mer de lancer"] = {
101498,
},
["Création d’étoile de mer de lancer"] = {
101500,
},
["Coups chargés"] = {
101515,
},
["Serres-de-Flammes d'Alysrazor"] = {
101542,
},
["Coup du serpent volant"] = {
373231,
397680,
397683,
397686,
},
["Trotteur du rivage rapide"] = {
101573,
},
["Enjoying A Cold One"] = {
101582,
},
["Trampoline MII"] = {
101586,
},
["Armure de jambe en peau de drake"] = {
101598,
101599,
},
["Diablourbie"] = {
101606,
},
["Cogne-Gnoll !"] = {
101612,
},
["Visage de Tarecgosa"] = {
101641,
407555,
},
["Lancer d’anneaux"] = {
102058,
179880,
},
["Singe de Sombrelune"] = {
101733,
},
["Cordiérite du Tréfonds rigide"] = {
101735,
},
["Cordiérite du Tréfonds orageuse"] = {
101740,
},
["Cordiérite du Tréfonds étincelante"] = {
101741,
},
["Cordiérite du Tréfonds solide"] = {
101742,
},
["Olivine elfique brumeuse"] = {
101743,
},
["Olivine elfique perforante"] = {
101744,
},
["Olivine elfique foudroyante"] = {
101745,
},
["Olivine elfique de sensei"] = {
101746,
},
["Olivine elfique infusée"] = {
101747,
},
["Olivine elfique zen"] = {
101748,
},
["Olivine elfique équilibrée"] = {
101749,
},
["Olivine elfique vive"] = {
101750,
},
["Olivine elfique trouble"] = {
101751,
},
["Olivine elfique radieuse"] = {
101752,
},
["Olivine elfique brisée"] = {
101753,
},
["Olivine elfique énergisée"] = {
101754,
},
["Olivine elfique dentelée"] = {
101755,
},
["Olivine elfique régalienne"] = {
101756,
},
["Olivine elfique énergique"] = {
101757,
},
["Olivine elfique leste"] = {
101758,
},
["Olivine elfique surpuissante"] = {
101759,
},
["Olivine elfique stable"] = {
101760,
},
["Corail de lave mortel"] = {
101761,
},
["Corail de lave intelligent"] = {
101762,
},
["Corail de lave tout-puissant"] = {
101763,
},
["Corail de lave intaillé"] = {
101764,
},
["Corail de lave poli"] = {
101765,
},
["Corail de lave résolu"] = {
101766,
},
["Corail de lave infrangible"] = {
101767,
},
["Corail de lave de champion"] = {
101768,
},
["Corail de lave adroit"] = {
101769,
},
["Corail de lave pernicieux"] = {
101770,
},
["Corail de lave téméraire"] = {
101771,
},
["Corail de lave féroce"] = {
101772,
},
["Corail de lave adepte"] = {
101773,
},
["Corail de lave effilé"] = {
101774,
},
["Corail de lave artistique"] = {
101775,
},
["Corail de lave raffiné"] = {
101776,
},
["Corail de lave habile"] = {
101777,
},
["Corail de lave transparent"] = {
101778,
},
["Corail de lave fragile"] = {
101779,
},
["Corail de lave obstiné"] = {
101780,
},
["Corail de lave splendide"] = {
101781,
},
["Corail de lave resplendissant"] = {
101782,
},
["Spinelle ombreux luisant"] = {
101783,
},
["Spinelle ombreux fiable"] = {
101784,
},
["Spinelle ombreux voilé"] = {
101785,
},
["Spinelle ombreux de représailles"] = {
101786,
},
["Spinelle ombreux gravé"] = {
101787,
},
["Spinelle ombreux mystérieux"] = {
101788,
},
["Spinelle ombreux purifié"] = {
101789,
},
["Spinelle ombreux changeant"] = {
101790,
},
["Spinelle ombreux de gardien"] = {
101791,
},
["Spinelle ombreux intemporel"] = {
101792,
},
["Spinelle ombreux de défenseur"] = {
101793,
},
["Spinelle ombreux souverain"] = {
101794,
},
["Grenat de la reine délicat"] = {
101795,
},
["Grenat de la reine précis"] = {
101796,
},
["Grenat de la reine brillant"] = {
101797,
},
["Grenat de la reine miroitant"] = {
101798,
},
["Grenat de la reine soutenu"] = {
101799,
},
["Pierre de lumière lisse"] = {
101800,
},
["Pierre de lumière subtile"] = {
101801,
},
["Pierre de lumière rapide"] = {
101802,
},
["Pierre de lumière cassée"] = {
101803,
},
["Pierre de lumière mystique"] = {
101804,
},
["Tome de découverte"] = {
101805,
},
["Drake du Crépuscule du gladiateur sans pitié"] = {
101821,
},
["Réparer la chariotte endommagée"] = {
101838,
},
["Créer un fer à cheval"] = {
101845,
},
["Ferrer Loupiot"] = {
101847,
},
["Moudre les herbes exotiques"] = {
101863,
},
["Calligraphier la prédiction de Sayge"] = {
101868,
},
["Fabriquer un prix de Sombrelune"] = {
101874,
},
["Soigner le forain blessé"] = {
101883,
},
["Pantalon de soignemonde"] = {
101920,
},
["Jambards de tremblement de lave"] = {
101921,
},
["Protège-rêves de la Lumière"] = {
101922,
},
["Brassards de puissance insoumise"] = {
101923,
},
["Cuissards de mal purifié en pyrium"] = {
101924,
},
["Cuissards de destructeur irrésistible"] = {
101925,
},
["Les bases du courage"] = {
101928,
},
["Brassards de rédempteur d’âme"] = {
101929,
},
["Brassards de force destructrice"] = {
101931,
},
["Plates de poignets de garde des titans"] = {
101932,
},
["Jambières de champion de la Nature"] = {
101933,
},
["Jambières en mortécailles"] = {
101934,
},
["Jambières ombrelames"] = {
101935,
},
["Jambières de la terre déchirée"] = {
101936,
},
["Brassards de sérénité fluide"] = {
101937,
},
["Garde-poignets en mortécailles de tonnerre"] = {
101939,
},
["Garde-poignets ombrelames"] = {
101940,
},
["Brassards du chasseur-tueur"] = {
101941,
},
["Ballon de l’Alliance"] = {
101986,
},
["Secouer le soda de baie lunaire"] = {
101988,
},
["Ballon de la Horde"] = {
101989,
},
["Dresser la bannière de Sombrelune"] = {
101992,
},
["Fabriquer une bannière de Sombrelune"] = {
101993,
},
["Grenouilles panées"] = {
102050,
},
["Cuisiner une grenouille croustillante"] = {
102053,
},
["Invocation d’un Air vivant"] = {
106299,
},
["Fabriquer une « gemme » étincelante"] = {
102221,
},
["Électrochoc"] = {
450902,
},
["Grell grégaire"] = {
102317,
},
["Marqué !"] = {
264919,
},
["Trotteur des forêts rapide"] = {
102346,
},
["Trotteur printanier rapide"] = {
102349,
},
["Inséparable rapide"] = {
102350,
},
["Scarabée des sables"] = {
102353,
},
["Costume d’ogre-mage rouge"] = {
102362,
},
["Faux sarcophage"] = {
102365,
},
["Cuir embrumé"] = {
102366,
},
["Crachat de cidre"] = {
102375,
},
["Dromadaire blanc"] = {
102488,
},
["Hippogriffe corrompu"] = {
102514,
},
["Flèche du Temps"] = {
102658,
},
["Rosaire de Lumière"] = {
102661,
110008,
203691,
},
["Don souillé"] = {
102663,
109908,
},
["Broche de Varo’then"] = {
102665,
},
["Tissu de mensonges"] = {
102666,
},
["Force du courage"] = {
102775,
},
["Evitement du serpent"] = {
102778,
},
["Maîtrise agile"] = {
102776,
},
["Agilité du tigre"] = {
102743,
},
["Hâte de la mangouste"] = {
102745,
102777,
},
["Esprit de sagesse"] = {
102780,
},
["Intelligence du sage"] = {
102779,
},
["Corruption d’Aile de mort"] = {
102797,
},
["Dans le Tohu-Bohu"] = {
102953,
},
["Tortue de Sombrelune"] = {
103074,
},
["Ballon de Sombrelune"] = {
103076,
140218,
},
["Ours dansant de Sombrelune"] = {
103081,
},
["Amadouer l’esprit de l’eau"] = {
103116,
},
["Grumeau"] = {
103125,
},
["Remplissage du tonneau"] = {
103126,
},
["Cheval des montagnes"] = {
103195,
},
["Cheval des montagnes rapide"] = {
103196,
},
["Invocation de dynamite de fortune"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Activer le distributeur de drones"] = {
103366,
},
["Chariotte de Sombrelune"] = {
103544,
},
["Zeppelin de Sombrelune"] = {
103549,
},
["Jeune hippocampe"] = {
103588,
},
["Purifié"] = {
310362,
},
["Magifrappe"] = {
109888,
},
["Feu d’artifice de Sombrelune"] = {
103740,
},
["Crépuscule"] = {
213782,
243499,
},
["Création d'un éclat éthérien"] = {
103850,
},
["Plaque de cuisson crânienne"] = {
103977,
},
["Lanterne lunaire"] = {
104047,
},
["Lanterne de fête"] = {
104049,
},
["Lancer le poison de Kiryn"] = {
104238,
},
["Sobering Herb Effect"] = {
104244,
},
["Steak de tigre grillé au feu de bois"] = {
104298,
},
["Poisson de l’Éternel printemps"] = {
104299,
},
["Côtelettes au poivre noir et aux crevettes"] = {
104300,
},
["Carottes sautées"] = {
104301,
},
["Sauté de la vallée"] = {
104302,
},
["Nouilles de riz à la brume de mer"] = {
104303,
},
["Soupe de brumes tourbillonnantes"] = {
104304,
},
["Tortue braisée"] = {
104305,
},
["Ragoût de poisson mogu"] = {
104306,
},
["Raviolis aux crevettes"] = {
104307,
},
["Saumon de l’esprit du feu"] = {
104308,
},
["Surprise de crabe à la vapeur"] = {
104309,
},
["Rôti de sauvagine"] = {
104310,
},
["Plat de poissons jumeaux"] = {
104311,
},
["Rouleaux de printemps de Chun Tian"] = {
104312,
},
["Esquive majeure"] = {
104385,
},
["Intelligence formidable"] = {
104389,
},
["Armure formidable"] = {
104392,
},
["Caractéristiques glorieuses"] = {
104395,
},
["Protection supérieure"] = {
104401,
},
["Coup critique excellent"] = {
104404,
},
["Précision supérieure"] = {
104408,
},
["Flou de la vitesse"] = {
104409,
},
["Pas du pandaren"] = {
104414,
},
["Hâte excellente"] = {
104417,
},
["Force formidable"] = {
104419,
},
["Maîtrise excellente"] = {
104420,
},
["Chant-du-Vent"] = {
104425,
},
["Esprit de jade"] = {
104427,
},
["Force élémentaire"] = {
104430,
},
["Danse d’acier"] = {
104434,
},
["Colosse"] = {
104440,
},
["Mélodie de la rivière"] = {
104442,
},
["Décryptage"] = {
104581,
},
["Appel du sagesprit"] = {
104596,
},
["Lancer un flacon à esprit"] = {
104737,
},
["Bière abominable"] = {
104895,
},
["Drain d’essence"] = {
444401,
1224458,
},
["Banquet pandaren"] = {
104958,
105190,
},
["Méditer"] = {
104973,
},
["Lasso à panda roux"] = {
104962,
},
["Invocation d’un élémentaire"] = {
267535,
},
["Haine vengeresse"] = {
444410,
},
["Lionceau de Sombrelune"] = {
105122,
},
["Miroir de vérivision"] = {
105147,
},
["Grand banquet pandaren"] = {
105193,
105194,
},
["Imbibé"] = {
105222,
},
["Ballon vert"] = {
105228,
},
["Ballon jaune"] = {
105229,
},
["Tempête gelée"] = {
278487,
},
["Longe de rancher"] = {
105355,
},
["Conduit de foudre"] = {
275388,
},
["Purification du verger"] = {
105383,
},
["Huile électrifiée"] = {
105406,
},
["Poser le piège"] = {
105447,
189038,
},
["Ouvrir la boîte"] = {
105518,
},
["Livraison des graines de lotus"] = {
105553,
},
["Pierre d’alchimiste zen"] = {
105574,
},
["Flacon de l’alchimiste"] = {
105617,
},
["Fétiche chaman"] = {
105633,
},
["Élixir de mantide"] = {
105681,
},
["Élixir du hozen fou"] = {
105682,
},
["Élixir d’armement"] = {
105683,
},
["Élixir des rapides"] = {
105684,
},
["Élixir de paix"] = {
105685,
},
["Élixir de perfection"] = {
105686,
},
["Élixir des miroirs"] = {
105687,
},
["Élixir du moine"] = {
105688,
},
["Flacon des fleurs du printemps"] = {
105689,
},
["Flacon de la chaleur du soleil"] = {
105691,
},
["Flacon des feuilles mortes"] = {
105693,
},
["Flacon de la terre"] = {
105694,
},
["Flacon de la morsure de l’hiver"] = {
105696,
},
["Morsure de virmen"] = {
105697,
},
["Potion des montagnes"] = {
105698,
},
["Potion de focalisation"] = {
105701,
},
["Potion du Serpent de jade"] = {
105702,
},
["Régénération de l’alchimiste"] = {
105704,
},
["Potion de puissance des mogu"] = {
105706,
},
["Potion des eaux sombres"] = {
105707,
},
["Couper les ailes"] = {
105759,
},
["Temps volé"] = {
246834,
247006,
247007,
},
["Signal Flare Initialize"] = {
105960,
},
["Lancer un pêcheur gobelin"] = {
105999,
},
["Grog de Nazgrim"] = {
106243,
},
["Lancer un navet peint en orange"] = {
106263,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
},
["Collecte d’eau boueuse"] = {
106318,
},
["Ténèbres menaçantes"] = {
1253327,
},
["Étreinte du Destructeur"] = {
107082,
},
["Destrier de Tyraël"] = {
107203,
},
["Siphon d’énergie"] = {
406981,
},
["Roulade"] = {
361138,
427026,
436457,
439082,
},
["Griffon spectral"] = {
107516,
},
["Coursier du vent spectral"] = {
107517,
},
["Diamant primordial agile"] = {
107753,
},
["Diamant primordial austère"] = {
107754,
},
["Diamant primordial ardent"] = {
107756,
},
["Diamant primordial destructeur"] = {
107757,
},
["Diamant primordial nitescent"] = {
107758,
},
["Diamant primordial de braise"] = {
107759,
},
["Diamant primordial énigmatique"] = {
107760,
},
["Diamant primordial éternel"] = {
107762,
},
["Diamant primordial véloce"] = {
107763,
},
["Diamant primordial lugubre"] = {
107764,
},
["Diamant primordial impassible"] = {
107765,
},
["Diamant primordial de puissance"] = {
107766,
},
["Diamant primordial réverbérant"] = {
107767,
},
["Diamant primordial revitalisant"] = {
107768,
},
["Tir de feu d’artifice"] = {
336211,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Drake flamboyant"] = {
107842,
},
["Émissaire du Crépuscule"] = {
107844,
},
["Suivante de la Lieuse-de-Vie"] = {
107845,
},
["Bougon"] = {
186299,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Puissance ultime"] = {
107948,
109791,
109792,
},
["Force titanesque"] = {
107949,
109746,
109747,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["Prestesse"] = {
126599,
},
["Gueule tourbillonnante"] = {
107998,
109753,
109755,
},
["Juste à temps"] = {
108002,
109823,
109826,
428803,
},
["Salve de traits d’ombre"] = {
108006,
109799,
109801,
},
["Harpon"] = {
377081,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Arrosage des plantes"] = {
108129,
},
["Emprise de Fielsang"] = {
374050,
397268,
397269,
397270,
},
["Sombre pacte"] = {
441744,
441745,
},
["Libérer le combattant de phalènes"] = {
108811,
},
["Lancer de mantra"] = {
108863,
},
["Altérer le temps"] = {
361147,
397315,
397316,
397317,
},
["Petit dragon pandaren"] = {
109078,
},
["Lunette funeste du duc de Boumcogne"] = {
109086,
},
["Lunette miroir"] = {
109093,
},
["Baril de poudre de serrurier"] = {
109094,
},
["Requin terrestre G91"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Masque du doute"] = {
109705,
148365,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Eau-de-feu de Sombrelune"] = {
109933,
185562,
},
["Géode cristalline"] = {
109946,
},
["Géode recouverte d’élémentium"] = {
109947,
},
["Géode parfaite"] = {
109948,
},
["Révélez les ténèbres"] = {
109954,
},
["Maître combattant de la fosse"] = {
109996,
},
["Combattant de la fosse"] = {
109995,
},
["Flamme du guet de Zhu"] = {
110027,
},
["Âme des Aspects"] = {
110029,
},
["Expérience 12-B"] = {
110039,
},
["Cœur des Aspects"] = {
110051,
},
["Mettre le masque"] = {
110169,
110697,
115092,
},
["Corde en soie"] = {
110171,
},
["Lames lestées"] = {
110211,
},
["Mysterious Seed (DND)"] = {
110366,
},
["Création d’une brosse en pennes de balbuzard"] = {
110434,
},
["Respiration de loup de mer"] = {
110450,
},
["Nourrir le jeune serpent"] = {
110455,
},
["Création de viande de dos-salé"] = {
110456,
},
["Masque de crâne fantaisiste"] = {
110648,
},
["Planter des choux verts"] = {
111102,
},
["Arrosoir rouillé"] = {
111108,
251780,
},
["Mur de glace"] = {
352278,
397239,
397240,
397241,
},
["Ranimer un envoyé de Chasse-Pierre"] = {
111446,
},
["Ténébreux"] = {
316646,
},
["Porte des démons"] = {
113902,
},
["Nourriture rafraîchissante"] = {
111842,
},
["Suite de Tigres"] = {
111860,
},
["Suite de Buffles"] = {
111868,
},
["Suite de Grues"] = {
111876,
},
["Suite de Serpents"] = {
111884,
},
["Feu d’artifice de la récolte de pommes"] = {
111915,
},
["Cieux"] = {
112660,
},
["Festin des faucons"] = {
112792,
},
["Colère brûlante"] = {
112793,
},
["Œil de la Légion"] = {
112994,
},
["Lancer un seau de pâtée pour chien riche en viande"] = {
113029,
},
["Calligraphie secrète de perle de serpent"] = {
113044,
},
["Calligraphie secrète d’aile de grue"] = {
113045,
},
["Calligraphie secrète de griffe de tigre"] = {
113046,
},
["Calligraphie secrète de croc de tigre"] = {
113047,
},
["Calligraphie secrète de corne de buffle"] = {
113048,
},
["Apparence de chasseur de démons"] = {
113095,
},
["Gangredrake"] = {
113120,
},
["Serpent-nuage de jade"] = {
113199,
},
["Assemblage des lambeaux"] = {
113282,
},
["Baume du tigre"] = {
113285,
},
["Bang éclair"] = {
219679,
},
["Installer les feux d’artifice"] = {
113897,
},
["Statuette de quilen"] = {
130486,
},
["Mannequin anatomique"] = {
130505,
},
["Masque de Qu Mo"] = {
114033,
},
["Gommelle"] = {
114060,
},
["Lapin de Sombrelune"] = {
114090,
},
["Placer l'héritage"] = {
114245,
},
["Siffler le chien"] = {
124927,
},
["Forme de tréant"] = {
114282,
},
["Énergie pure"] = {
114297,
},
["Planter les spores"] = {
114430,
},
["Guérir le mal de ventre"] = {
114450,
},
["La bénédiction de la Toile de jute"] = {
128081,
},
["La flamme du maître"] = {
114610,
},
["Encens de jasmin"] = {
114612,
},
["Encens de sauge-argent"] = {
114619,
127771,
},
["Remède de la forêt"] = {
114648,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Huile désacralisée"] = {
127563,
},
["Œuf de grue en parfait état"] = {
115027,
},
["Ponction de naphte"] = {
115029,
},
["Forme de monture"] = {
210053,
},
["Voyage mystique aux plantes de Ling Ting"] = {
115037,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Courage ardent"] = {
115079,
},
["Garde"] = {
385212,
},
["Planter des choux verts Do-P"] = {
115347,
},
["Malice"] = {
225761,
},
["Harponner le poisson"] = {
115369,
},
["Poser les explosifs"] = {
115437,
},
["Vaporisateur à insectes de collection"] = {
115481,
},
["Baril d'explosifs"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Déverrouillage de robinet à bière"] = {
115732,
},
["Sagesse des Quatre vents"] = {
115913,
},
["Dynamite gobeline pour la pêche"] = {
116111,
},
["Semer des graines de chou vert"] = {
116356,
},
["Charrue de maître"] = {
116357,
},
["Médaillon de criquet chantant"] = {
117652,
},
["Médaillon de vipère du bosquet"] = {
117653,
},
["Médaillon de vipère corail"] = {
117654,
},
["Médaillon de Blonde de Feu"] = {
117655,
},
["Idole d’ambraile"] = {
117656,
},
["Emblème perlesoie"] = {
117657,
},
["Emblème de trotteur du miroir"] = {
117658,
},
["Pousses de vie"] = {
117660,
},
["Idole de jade brumeux"] = {
117661,
},
["La banane d’or"] = {
116484,
},
["Déranger un piège rivelame"] = {
116500,
},
["Push Daisy Aura"] = {
116684,
},
["Médaillon du charognard"] = {
116763,
},
["Emblème du charognard"] = {
116764,
},
["Médaille du charognard"] = {
116765,
},
["Insigne du charognard"] = {
116766,
},
["Ecusson du charognard"] = {
116767,
},
["Flambée"] = {
288755,
398872,
432445,
433356,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Coup de fouet du kafa"] = {
117164,
},
["Casque de scaphandrier amélioré"] = {
117053,
},
["Jet d’eau"] = {
297891,
},
["Dojani Eel Zap"] = {
117434,
},
["Breuvage de soins pandaren"] = {
117472,
},
["Idole de Patte Verte"] = {
117659,
},
["Manger"] = {
213306,
213392,
276030,
},
["Bastion de puissance"] = {
287377,
},
["Trotteur aquatique azur"] = {
118089,
},
["Mettre le feu"] = {
118103,
},
["Encens de lys des neiges"] = {
127772,
},
["Creuser"] = {
259523,
370349,
},
["Activation"] = {
302513,
302624,
309460,
312743,
335664,
351760,
386198,
390961,
},
["Lancer de perle"] = {
118222,
},
["Grandy"] = {
118276,
},
["Poser un totem d'harmonie"] = {
118330,
118527,
},
["Frappe rapide"] = {
429373,
436463,
},
["Porc-épique"] = {
118414,
},
["Vents givrants"] = {
327364,
},
["Lancer une pièce"] = {
138170,
173930,
},
["Mauvais œil"] = {
161940,
},
["Déchaînement"] = {
335282,
},
["Statufication"] = {
127249,
},
["Médaillon d’incarnation de la brume"] = {
118616,
},
["Médaillon pointe-bleue"] = {
118617,
},
["Médaillon de blaireau"] = {
118618,
},
["Médaillon de marteleur"] = {
118619,
},
["Médaillon de chanteuse de la clairière"] = {
118620,
},
["Gravure de rejeton de soie"] = {
118621,
},
["Emblème d’archiviste"] = {
118622,
},
["Plume de chasseur de carpes"] = {
118623,
},
["Plume de pinceur de la clairière"] = {
118624,
},
["Idole de chasseresse de la jungle"] = {
118625,
},
["Cerf-volant pandaren"] = {
118737,
130985,
},
["Médaillon de la forêt flétrie"] = {
118762,
},
["Emblème de la forêt flétrie"] = {
118763,
},
["Médaille de la forêt flétrie"] = {
118764,
},
["Insigne de la forêt flétrie"] = {
118765,
},
["Ecusson de la forêt flétrie"] = {
118766,
},
["Patte de queubriole porte-bonheur"] = {
118876,
},
["Feuille de maïs"] = {
118877,
},
["Queue de renard de l’ombre"] = {
118878,
},
["Corne de mushan"] = {
118879,
},
["Dent de long-croc"] = {
118880,
},
["Aile de rejeton de soie"] = {
118881,
},
["Plume de faucon des plaines"] = {
118882,
},
["Patte de « lapin » porte-bonheur"] = {
118883,
},
["Carapace de pincétau"] = {
118884,
},
["Ramure de robe-fauve"] = {
118885,
},
["Totem condensateur"] = {
362919,
397230,
397231,
397232,
},
["Spiritisme"] = {
118927,
},
["Piège de rage aveuglante"] = {
118938,
},
["Fût de poudre à canon"] = {
119033,
},
["Météore gangrené"] = {
214054,
214057,
},
["Torche de compétiteur"] = {
119303,
},
["Fusée pandashan"] = {
119431,
123193,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Pot de feu"] = {
119743,
},
["Lait de yack"] = {
119892,
},
["Commandement démoniaque"] = {
214038,
},
["Bassin de vie"] = {
119920,
119921,
},
["Invocation de Ruthers"] = {
120108,
},
["Panthère d'onyx ornée de joyaux"] = {
120043,
120045,
},
["Lasso à yack"] = {
120084,
},
["Ancienne téléportation : Dalaran"] = {
120145,
},
["Ancien portail : Dalaran"] = {
120146,
},
["Pièce de bénédiction"] = {
120181,
},
["Pièce de heureux hasard"] = {
120182,
},
["Pièce de chance"] = {
120183,
},
["Pièce de bonne fortune"] = {
120184,
},
["Pièce grigri"] = {
120185,
},
["Marque de chroniqueur"] = {
120186,
},
["Emblème de chroniqueur"] = {
120187,
},
["Cachet de chroniqueur"] = {
120188,
},
["Médaillon de chroniqueur"] = {
120189,
},
["Insigne de chroniqueur"] = {
120190,
},
["Marque d’ascensionniste"] = {
120259,
},
["Médaille d’ascensionniste"] = {
120260,
},
["Emblème d’ascensionniste"] = {
120261,
},
["Insigne d’ascensionniste"] = {
120262,
},
["Ecusson d’ascensionniste"] = {
120263,
},
["Tortue-dragon verte"] = {
120395,
},
["Jeune tigre de saphir"] = {
120507,
131898,
},
["Bandage infusé de citron"] = {
120573,
},
["Bronze"] = {
1254431,
},
["Fusil-dragon pandashan"] = {
120754,
129115,
},
["Amplification"] = {
146051,
},
["Implacable"] = {
336128,
},
["Grande tortue-dragon rouge"] = {
120822,
},
["Sha"] = {
148071,
},
["Contemplation"] = {
121183,
},
["Calligraphie supérieure de croc de tigre"] = {
121192,
},
["Calligraphie supérieure de griffe de tigre"] = {
121193,
},
["Calligraphie supérieure de corne de buffle"] = {
121194,
},
["Calligraphie supérieure d’aile de grue"] = {
121195,
},
["Bénédiction de l’eauracle"] = {
216528,
},
["Diapason klaxxi"] = {
121527,
122779,
126372,
},
["Chaussette"] = {
121717,
},
["Aile-de-nuit obsidienne"] = {
121820,
},
["Placer le cristal de résonance klaxxi"] = {
121833,
},
["Panthère de saphir"] = {
121836,
121842,
},
["Panthère de jade"] = {
121837,
121844,
},
["Panthère de rubis"] = {
121838,
121841,
},
["Panthère en héliolithe"] = {
121839,
121843,
},
["Prison d’ambre"] = {
127266,
},
["Chope collectée"] = {
121906,
},
["Bombe de plage"] = {
122080,
},
["Coup du bambou"] = {
122099,
},
["Fusée de canon"] = {
122101,
},
["Vivacité"] = {
454857,
455391,
463611,
},
["Renforts de Rikkitun"] = {
122153,
},
["Pince d’acier"] = {
122157,
},
["Fourre-bière pandaren"] = {
122159,
},
["Remède hozen ancestral"] = {
122190,
},
["Relique du désert"] = {
122273,
},
["Cachet du désert"] = {
122274,
},
["Emblème du désert"] = {
122275,
},
["Insigne du désert"] = {
122276,
},
["Ecusson du désert"] = {
122277,
},
["Marque des catacombes"] = {
122319,
},
["Cachet des catacombes"] = {
122320,
},
["Emblème des catacombes"] = {
122321,
},
["Médaillon des catacombes"] = {
122322,
},
["Symbole des catacombes"] = {
122323,
},
["Cachet de compassion"] = {
122324,
},
["Cachet de fidélité"] = {
122325,
},
["Cachet de grâce"] = {
122326,
},
["Cachet de patience"] = {
122327,
},
["Cachet de dévotion"] = {
122328,
},
["Armure de jambe écaille-de-fer"] = {
122386,
124128,
},
["Armure de jambe en ombrecuir"] = {
122387,
124129,
},
["Armure de jambe couvrehargne"] = {
122388,
124127,
},
["Fil ensorcelé céruléen supérieur"] = {
122392,
125555,
},
["Fil ensorcelé perlescent supérieur"] = {
122393,
125554,
},
["Jeté"] = {
359951,
},
["Brûler un cadavre de mantide"] = {
122523,
},
["Heaume de garde-esprit ouvragé"] = {
122592,
},
["Epaulières de garde-esprit ouvragées"] = {
122593,
},
["Cuirasse de garde-esprit ouvragée"] = {
122594,
},
["Gantelets de garde-esprit ouvragés"] = {
122595,
},
["Cuissards de garde-esprit ouvragés"] = {
122596,
},
["Brassards de garde-esprit ouvragés"] = {
122597,
},
["Bottes de garde-esprit ouvragées"] = {
122598,
},
["Ceinture de garde-esprit ouvragée"] = {
122599,
},
["Heaume de revenant de belligérant"] = {
122616,
},
["Epaulières de revenant de belligérant"] = {
122617,
},
["Cuirasse de revenant de belligérant"] = {
122618,
},
["Gantelets de revenant de belligérant"] = {
122619,
},
["Cuissards de revenant de belligérant"] = {
122620,
},
["Brassards de revenant de belligérant"] = {
122621,
},
["Bottes de revenant de belligérant"] = {
122622,
},
["Ceinture de revenant de belligérant"] = {
122623,
},
["Heaume spirituel de belligérant"] = {
122624,
},
["Epaulières spirituelles de belligérant"] = {
122625,
},
["Cuirasse spirituelle de belligérant"] = {
122626,
},
["Gantelets spirituels de belligérant"] = {
122627,
},
["Cuissards spirituels de belligérant"] = {
122628,
},
["Brassards spirituels de belligérant"] = {
122629,
},
["Bottes spirituelles de belligérant"] = {
122630,
},
["Ceinture spirituelle de belligérant"] = {
122631,
},
["Boucle de ceinture en acier vivant"] = {
122632,
131467,
},
["Passe-partout fantomatique"] = {
130100,
},
["Bouclier ouvragé en sanctacier"] = {
122642,
},
["Bouclier de garde-esprit ouvragé"] = {
122643,
},
["Hache en fil de forge ouvragée"] = {
122644,
},
["Lame ouvragée forgée par les fantômes"] = {
122645,
},
["Marteau fantasmatique ouvragé"] = {
122646,
},
["Décimateur lamesprit ouvragé"] = {
122647,
},
["Éclat fantôme ouvragé"] = {
122648,
},
["Cuirasse de saccageur fantôme"] = {
122649,
},
["Gantelets de saccageur fantôme"] = {
122650,
},
["Cuirasse en acier vivant"] = {
122651,
},
["Gantelets en acier vivant"] = {
122652,
},
["Cuirasse d’acier antique"] = {
122653,
},
["Gantelets d’acier antique"] = {
122654,
},
["Relique de ver-de-peur"] = {
122696,
},
["Charme des Dix mélodies"] = {
122697,
},
["Tresse des Dix mélodies"] = {
122698,
},
["Nœud des Dix mélodies"] = {
122699,
},
["Ecusson de ver-de-peur"] = {
122700,
},
["Relique de Kypari Zar"] = {
122701,
},
["Cachet de Kypari Zar"] = {
122702,
},
["Emblème de Kypari Zar"] = {
122703,
},
["Insigne de Kypari Zar"] = {
122704,
},
["Ecusson de Kypari Zar"] = {
122705,
},
["Yack de la grande expédition"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Bandage pandashan"] = {
122829,
},
["Relique du Grouillement"] = {
122901,
},
["Cachet du Grouillement"] = {
122902,
},
["Emblème du Grouillement"] = {
122903,
},
["Insigne du Grouillement"] = {
122904,
},
["Ecusson du Grouillement"] = {
122905,
},
["Relique du rêve doré"] = {
122922,
},
["Cachet du rêve doré"] = {
122923,
},
["Emblème du rêve doré"] = {
122924,
},
["Insigne du rêve doré"] = {
122925,
},
["Ecusson du rêve doré"] = {
122926,
},
["Linguiste arcanique"] = {
210086,
},
["Brasseffroi"] = {
123145,
},
["Grue de monte cramoisie"] = {
123160,
},
["Yack de Kafa"] = {
123182,
},
["Lancer de baril explosif"] = {
123199,
},
["Hymne de combat"] = {
298717,
},
["Fourche de ruine"] = {
123226,
},
["Proie"] = {
1235030,
},
["Brûler une bannière shao-tien"] = {
123301,
},
["Sortir la mascotte de sa cage"] = {
123302,
},
["Cancel Aura"] = {
272922,
},
["Planter des carottes croquejuteuses"] = {
123361,
},
["Semer des graines de carotte croquejuteuse"] = {
123362,
},
["Planter des échalotes"] = {
123388,
},
["Semer des graines d'échalote"] = {
123389,
},
["Test"] = {
210215,
},
["Planter des citrouilles mogu"] = {
123485,
},
["Semer des graines de citrouille mogu"] = {
123486,
},
["Ambre vivant"] = {
123498,
291556,
},
["Bourrasque de vent"] = {
214812,
},
["Planter des poireaux à fleurs rouges"] = {
123535,
},
["Semer des graines de poireau à fleur rouge"] = {
123537,
},
["Planter des navets roses"] = {
123565,
},
["Semer des graines de navet rose"] = {
123566,
},
["Semer des graines de navet blanc"] = {
123567,
},
["Planter des navets blancs"] = {
123568,
},
["Tempête déchaînée"] = {
215293,
215296,
},
["Reconstitution"] = {
260384,
},
["Résonance"] = {
351340,
},
["Planter une graine de serpencine"] = {
123773,
},
["Planter une graine énigmatique"] = {
123774,
},
["Planter une graine de bulbemage"] = {
123775,
},
["Planter une graine inquiétante"] = {
123777,
},
["Navet navrant"] = {
123778,
},
["Traînée ardente"] = {
123780,
},
["Planter un arbre à floraison automnale"] = {
123782,
},
["Criquet rouge"] = {
123784,
},
["Brûler les cocons de cendrétoiles"] = {
123873,
},
["Scorpion d’ambre"] = {
123886,
},
["Planter un arbre à floraison printanière"] = {
123890,
},
["Planter un arbre à floraison hivernale"] = {
123891,
},
["Planter un arbrisseau à floraison automnale"] = {
123892,
},
["Planter un arbrisseau à floraison printanière"] = {
123894,
130170,
},
["Serpent piégé mange-gueule"] = {
123913,
},
["Piège à émanations paresseuses"] = {
123917,
},
["Serpent-nuage azur"] = {
123992,
},
["Serpent-nuage doré"] = {
123993,
},
["Éclair du Tigre crépitant"] = {
125932,
},
["Minuscule poisson rouge"] = {
124000,
},
["Soupe de pincétau"] = {
124029,
},
["Beignets de Krasarang"] = {
124032,
},
["+8 à la compétence de pêche"] = {
124034,
},
["Radeau de pêche des Hameçonneurs"] = {
124036,
},
["Renfort d'armure sha"] = {
124091,
},
["Armure de jambe raffermie"] = {
124116,
},
["Armure de jambe touchée par les sha"] = {
124118,
},
["Armure de jambe de brutalité"] = {
124119,
},
["Virmelin farouche"] = {
124152,
},
["Brûler une tente shao-tien"] = {
124174,
},
["Déverrouillage de la cage shao-tien"] = {
124178,
},
["+4 en dépeçage"] = {
124181,
},
["Garder la transformation en mémoire"] = {
124281,
},
["Boire la fiole"] = {
124282,
124298,
124299,
},
["Poser la bombe de gaz"] = {
124301,
},
["Collecte d’œil"] = {
124323,
},
["+4 à la compétence en minage"] = {
124349,
},
["+4 Herboristerie"] = {
124353,
},
["Serpent-nuage de jade fulminant"] = {
124408,
},
["Eteindre le feu de brasero"] = {
124528,
124907,
},
["Drake du Crépuscule du gladiateur cataclysmique"] = {
124550,
},
["Heaume de belligérant en peau de wyrm"] = {
124587,
},
["Epaulières de belligérant en peau de wyrm"] = {
124588,
},
["Corselet de belligérant en peau de wyrm"] = {
124589,
},
["Gants de belligérant en peau de wyrm"] = {
124590,
},
["Jambières de belligérant en peau de wyrm"] = {
124591,
},
["Brassards de belligérant en peau de wyrm"] = {
124592,
},
["Bottes de belligérant en peau de wyrm"] = {
124593,
},
["Ceinture de belligérant en peau de wyrm"] = {
124594,
},
["Heaume de belligérant en écailles"] = {
124595,
},
["Epaulières de belligérant en écailles"] = {
124596,
},
["Corselet de belligérant en écailles"] = {
124597,
},
["Gants de belligérant en écailles"] = {
124598,
},
["Jambières de belligérant en écailles"] = {
124599,
},
["Brassards de belligérant en écailles"] = {
124600,
},
["Bottes de belligérant en écailles"] = {
124601,
},
["Ceinture de belligérant en écailles"] = {
124602,
},
["Heaume de belligérant en cuir"] = {
124603,
},
["Epaulières de belligérant en cuir"] = {
124604,
},
["Corselet de belligérant en cuir"] = {
124605,
},
["Gants de belligérant en cuir"] = {
124606,
},
["Jambières de belligérant en cuir"] = {
124607,
},
["Brassards de belligérant en cuir"] = {
124608,
},
["Bottes de belligérant en cuir"] = {
124609,
},
["Ceinture de belligérant en cuir"] = {
124610,
},
["Heaume de belligérant en écailles de dragon"] = {
124611,
},
["Epaulières de belligérant en écailles de dragon"] = {
124612,
},
["Corselet de belligérant en écailles de dragon"] = {
124613,
},
["Gants de belligérant en écailles de dragon"] = {
124614,
},
["Jambières de belligérant en écailles de dragon"] = {
124615,
},
["Brassards de belligérant en écailles de dragon"] = {
124616,
},
["Bottes de belligérant en écailles de dragon"] = {
124617,
},
["Ceinture de belligérant en écailles de dragon"] = {
124618,
},
["Corselet de l’ombre grise"] = {
124619,
},
["Gants de l’ombre grise"] = {
124620,
},
["Gilet sang-sauvage"] = {
124621,
},
["Gants sang-sauvage"] = {
124622,
},
["Robe du gardien de la vie"] = {
124623,
},
["Gants du gardien de la vie"] = {
124624,
},
["Corselet d’harmonie terrestre"] = {
124625,
},
["Gants d’harmonie terrestre"] = {
124626,
},
["Corselet de Némésis"] = {
124638,
},
["Gants de meurtrier"] = {
124639,
},
["Robe flambenuit"] = {
124640,
},
["Gants en cuir gravés de runes de vie"] = {
124641,
},
["Corselet de Brise-tempête"] = {
124642,
},
["Poings de foudre"] = {
124643,
},
["Grande tenue de sang et d’os"] = {
124644,
},
["Gants du seigneur corbeau"] = {
124645,
},
["Potion de souffle de Mazu"] = {
124657,
},
["Quilen impérial"] = {
124659,
},
["Bébé quilen porte-bonheur"] = {
124660,
},
["Extrait d’ambre"] = {
124679,
},
["Émission sonore"] = {
124729,
},
["Tonneau de feux d’artifice"] = {
443465,
},
["Bière pandarène"] = {
124950,
131798,
},
["Bouée de sauvetage du Fend-la-Brume"] = {
124960,
},
["Va chercher"] = {
125050,
},
["Arracher des dents de batteur"] = {
125055,
},
["Lance-filet"] = {
172775,
},
["Saumon épicé"] = {
125120,
},
["Chips de légumes épicés"] = {
125123,
},
["Banquet de grillades"] = {
125141,
126492,
},
["Grand banquet de grillades"] = {
125142,
126494,
},
["Coup de pied du tigre bondissant"] = {
125152,
},
["Ancien charme de pêche pandaren"] = {
125167,
},
["Accélération de kafa"] = {
125282,
450669,
1289374,
},
["Récupérer"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["Ranimer les mascottes"] = {
133994,
},
["Capuche de belligérant en soie"] = {
125531,
},
["Amict de belligérant en soie"] = {
125532,
},
["Grande tenue de belligérant en soie"] = {
125533,
},
["Protège-mains de belligérant en soie"] = {
125534,
},
["Pantalon de belligérant en soie"] = {
125535,
},
["Crispins de belligérant en soie"] = {
125536,
},
["Bottillons de belligérant en soie"] = {
125537,
},
["Ceinture de belligérant en soie"] = {
125538,
},
["Capuche de belligérant en satin"] = {
125539,
},
["Amict de belligérant en satin"] = {
125540,
},
["Grande tenue de belligérant en satin"] = {
125541,
},
["Protège-mains de belligérant en satin"] = {
125542,
},
["Pantalon de belligérant en satin"] = {
125543,
},
["Crispins de belligérant en satin"] = {
125544,
},
["Bottillons de belligérant en satin"] = {
125545,
},
["Ceinture de belligérant en satin"] = {
125546,
},
["Grande robe de dérègle-sort"] = {
125547,
},
["Gants de dérègle-sort"] = {
125548,
},
["Robe de création"] = {
125549,
},
["Gants de création"] = {
125550,
},
["Fil ensorcelé perlescent"] = {
131863,
},
["Fil ensorcelé céruléen"] = {
131862,
},
["Sacoche royale"] = {
125556,
},
["Robe du règne éternel"] = {
125558,
},
["Gants en soie impériale"] = {
125559,
},
["Héritage de l’empereur"] = {
125560,
},
["Toucher de la Lumière"] = {
125561,
},
["Banquet de spécialités au wok"] = {
125594,
126495,
},
["Grand banquet de spécialités au wok"] = {
125595,
126496,
},
["Banquet de plats mijotés"] = {
125596,
126497,
},
["Grand banquet de plats mijotés"] = {
125597,
126498,
},
["Banquet d’assortiments vapeur"] = {
125598,
126499,
},
["Grand banquet d’assortiments vapeur"] = {
125599,
126500,
},
["Banquet de plats au four"] = {
125600,
126501,
},
["Grand banquet de plats au four"] = {
125601,
126502,
},
["Banquet du brasseur"] = {
125602,
126503,
},
["Grand banquet du brasseur"] = {
125603,
126504,
},
["Appeler Nomi"] = {
125634,
},
["Invocation de Kovok"] = {
125989,
},
["Rhum infusé à la banane"] = {
125686,
126655,
},
["Feux d’artifice de Cho"] = {
125700,
125923,
},
["Fait le mort"] = {
279843,
1222737,
},
["Honneur"] = {
125739,
},
["Déguisement de mouton"] = {
125748,
},
["test"] = {
127469,
},
["Pose de combat"] = {
125874,
},
["Pain frais"] = {
125879,
},
["Envol zen"] = {
125883,
},
["Livre de cuisine d’apprenti"] = {
125889,
},
["Courroux du manipulateur"] = {
128853,
},
["Filet délicieux"] = {
126058,
},
["Pièce de diversion"] = {
126109,
},
["Fléchette de léthargie"] = {
126118,
},
["Bière des quatre sens"] = {
126144,
126654,
},
["Fusion d’éclat céleste"] = {
126180,
},
["Annuler les protections"] = {
126182,
},
["Marteau des Cent tonnerres"] = {
126207,
},
["Lame infusée de jade"] = {
126208,
},
["Feu yaungol"] = {
126212,
},
["Sautillon"] = {
126247,
},
["Trotteur d’eau"] = {
126249,
},
["Broyeur"] = {
126251,
},
["Fiole de sang ichoreux"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Fusil-dragon gobelin, mod. II"] = {
126294,
},
["Coup de cor"] = {
126318,
197828,
},
["Maître fourrageur"] = {
126342,
},
["Planeur gobelin"] = {
126389,
},
["Champion des Tushui"] = {
126434,
},
["Champion des Huojin"] = {
126436,
},
["Souffle du prince noir"] = {
126448,
},
["Perce-brume"] = {
126457,
},
["Bling-o-tron 4000"] = {
126459,
},
["Enclume thermique"] = {
126462,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Prédation"] = {
126473,
},
["Gel éclair"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Éclat d’acier"] = {
126484,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Fusée au kyparium appauvri"] = {
126507,
},
["File-monde géosynchrone"] = {
126508,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Leçons du Sombre Maître"] = {
126519,
250047,
},
["Restes perpétuels"] = {
126547,
},
["Carillon à vent yaungol"] = {
126555,
},
["Invocation d’un familier arcanique"] = {
126589,
},
["Invocation d’un familier embrasé"] = {
126587,
},
["Invocation d’un familier glacé"] = {
126586,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Heals Proc Int"] = {
126590,
146315,
148912,
},
["Figurine de seigneur de guerre en jade"] = {
126597,
},
["Parchemin d’ancêtres révérés"] = {
126606,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Intouchable"] = {
295277,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Les Val’kyrs"] = {
126695,
},
["Tunnel spatiotemporel : Pandarie"] = {
126755,
},
["Lames de l'oint"] = {
126787,
126843,
},
["Amis de l’ombre"] = {
126797,
},
["Chant"] = {
257795,
},
["Champ d’atténuation"] = {
407428,
},
["Perturbation sonore"] = {
126825,
},
["Collecte de sève de Shek'zeer"] = {
126845,
},
["Plaques de sang inflexibles"] = {
126850,
},
["Gantelets d’ordre de combat"] = {
126851,
},
["Harnois de bataille du maître ornée"] = {
126852,
},
["Poings de guerre de forge-sang"] = {
126853,
},
["Pansière de foi sans limite"] = {
126854,
},
["Gantelets de dévotion déliée"] = {
126855,
},
["Petit dragon mécanique pandaren"] = {
126885,
},
["Enseignements ancestraux du monastère"] = {
337172,
},
["Mettre dans une caisse l’artéfact restauré"] = {
126935,
196451,
196452,
},
["Magnétite de chroniqueur"] = {
126956,
},
["Carte de chroniqueur"] = {
126957,
},
["Bière d'Ella"] = {
126987,
127141,
},
["Grue en origami"] = {
130918,
},
["Grenouille en origami"] = {
130957,
},
["Cerf-volant Yu’lon"] = {
127006,
},
["Cerf-volant Chi Ji"] = {
127008,
},
["Calligraphie de corne de buffle"] = {
127012,
},
["Calligraphie d’aile de grue"] = {
127013,
},
["Calligraphie de griffe de tigre"] = {
127014,
},
["Calligraphie de croc de tigre"] = {
127015,
},
["Empaqueter les vivres"] = {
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
127042,
127043,
127044,
127045,
127046,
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
127062,
},
["Tonneau de maître brasseur honoraire"] = {
127145,
},
["Serpent-nuage onyx"] = {
127154,
},
["Serpent-nuage cramoisi"] = {
127156,
},
["Serpent-nuage céleste onyx"] = {
127158,
},
["Serpent-nuage céleste cramoisi"] = {
127161,
},
["Serpent-nuage céleste doré"] = {
127164,
},
["Yu'lei, fille du jade"] = {
127165,
},
["Serpent-nuage céleste azur"] = {
127169,
},
["Serpent-nuage astral"] = {
127170,
},
["Déverrouillage de cache antique de Guo-Lai"] = {
127173,
},
["Grue de monte azur"] = {
127174,
},
["Grue de monte dorée"] = {
127176,
},
["Grue de monte régalienne"] = {
127177,
},
["Grue de monte de la jungle"] = {
127178,
},
["Grue de monte albinos"] = {
127180,
},
["Souvenir de M. Châtiment"] = {
127207,
},
["Yack de monte noir"] = {
127209,
},
["Yack de l’expédition intermédiaire"] = {
127213,
},
["Yack de monte gris"] = {
127216,
},
["Yack de monte blond"] = {
127220,
},
["Visions d'insanité"] = {
127230,
},
["Relâcher les chiots"] = {
127233,
234639,
},
["Invocation d’un guerrier en terre cuite"] = {
127247,
},
["Lié à la pierre"] = {
127261,
},
["Rituel antique"] = {
129861,
},
["Invocation d’un tourbillon de lames"] = {
127265,
},
["Frénésie éternelle"] = {
127269,
},
["Trotteur aquatique cramoisi"] = {
127271,
},
["Trotteur aquatique orange"] = {
127272,
},
["Trotteur aquatique de jade"] = {
127274,
},
["Trotteur aquatique doré"] = {
127278,
},
["Tornade déchaînée"] = {
127282,
},
["Eau chatoyante"] = {
127285,
},
["Tortue-dragon noire"] = {
127286,
},
["Tortue-dragon bleue"] = {
127287,
},
["Tortue-dragon brune"] = {
127288,
},
["Tortue-dragon violette"] = {
127289,
},
["Tortue-dragon rouge"] = {
127290,
},
["Vision de l'eau"] = {
127292,
},
["Grande tortue-dragon verte"] = {
127293,
},
["Grande tortue-dragon noire"] = {
127295,
},
["Grande tortue-dragon bleue"] = {
127302,
},
["Grande tortue-dragon brune"] = {
127308,
},
["Grande tortue-dragon violette"] = {
127310,
},
["Image de Moire ciel"] = {
129803,
},
["Petite brise"] = {
127318,
},
["Banane magique"] = {
127320,
},
["Offrande de paix"] = {
127322,
},
["Ballon de plage"] = {
127323,
},
["Invocation de Wikky le Serviable"] = {
127325,
},
["Invocation de jeunes mandibrûles"] = {
127326,
},
["Pierre du trotteur aquatique"] = {
127354,
},
["Sérum instable"] = {
170336,
},
["Explosifs artisanaux"] = {
264955,
468988,
},
["Invocation de Martar"] = {
127464,
},
["Encre incarnadine"] = {
127475,
},
["Grenade expérimentale de Korven"] = {
127506,
},
["Munificence"] = {
127549,
},
["Murmure des esprits"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfection"] = {
127575,
},
["Dernier mot"] = {
127577,
},
["Bombe pastèque"] = {
127721,
128520,
},
["Charmer une créature des forêts"] = {
127757,
},
["Entoilé"] = {
127763,
},
["Accélération du kafa de Fada"] = {
127770,
},
["Gâteau grumelot"] = {
127843,
},
["Fût d’été de Blonde de Feu"] = {
127789,
},
["Fût spécial de Courroux de Bière"] = {
127793,
},
["Sac de frappe de navets"] = {
127800,
},
["Fusil à peinture pour navets"] = {
127803,
},
["Jeune serpent fulminant"] = {
127813,
},
["Criquet chantant"] = {
127815,
},
["Gruon de jade"] = {
127816,
},
["Navet peint"] = {
127819,
128522,
},
["Marmotte dégageable"] = {
127829,
},
["Aura de thaumaturge"] = {
127850,
},
["Baril explosif"] = {
127858,
},
["Tonneau tirable"] = {
127864,
},
["Crachoir de Chouchen"] = {
127874,
},
["Délicieuse tortillarde"] = {
127882,
},
["Regard brûlant du grand Douk"] = {
128018,
},
["Feux d’artifice"] = {
127933,
},
["Puant"] = {
331462,
},
["Casse-terre"] = {
389113,
},
["Modifications chirurgicales"] = {
129023,
},
["Carapace de Gokk'lok"] = {
128150,
},
["Totem d'harmonie"] = {
128180,
},
["Décharge du fusil de Nurong"] = {
128191,
},
["Lancer l’orbe volatil"] = {
128225,
},
["Feu d'artifice du Cœur du serpent"] = {
128227,
128262,
},
["Feu d’artifice de la grande célébration"] = {
128228,
},
["Feu d’artifice céleste"] = {
128229,
1246888,
},
["Feu d'artifice céleste"] = {
128260,
},
["Feu d'artifice de la grande célébration"] = {
128261,
},
["Tonneau d'explosifs"] = {
128274,
},
["Incinération du corps"] = {
128275,
},
["Dragonne en acier vivant"] = {
128286,
131929,
},
["Pique-nique pandaren"] = {
128321,
},
["Méchant lokdu"] = {
128290,
},
["Bière à triple distillation"] = {
128295,
},
["Bière de Jin Chaud Tonneau"] = {
128320,
},
["Breuvage bouillonnant"] = {
128307,
},
["Eau pétillante"] = {
128308,
381381,
},
["Lancer des spiritueux de Panse de Fer"] = {
128327,
},
["Masque de Ken-Ken"] = {
128328,
},
["Invocation de lance de pêche rohart"] = {
128329,
},
["Tasse de kafa"] = {
128337,
},
["Énergie du Vide"] = {
1225836,
},
["Loup empaillé"] = {
128363,
},
["Renard empaillé"] = {
128364,
},
["Bombe de Ban"] = {
128365,
},
["Journal de pêche de Nat"] = {
128366,
},
["Gâteaux de Chao"] = {
128367,
},
["Poison mantide"] = {
128387,
},
["Légumotron 4000"] = {
128507,
},
["Jour ensoleillé"] = {
128396,
},
["Crache-feu"] = {
373272,
397625,
397626,
397627,
},
["Relique de Xuen"] = {
128445,
128989,
},
["Afflux de sucre"] = {
306453,
},
["Filière de Mothallus"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Achievement Credit"] = {
171631,
},
["Fournitures pillées"] = {
438517,
},
["Renversez-la"] = {
129339,
},
["Invocation d’un héligoupil"] = {
128797,
},
["Vitesse du gardien de l’essaim"] = {
128887,
},
["Fureur du Sanguinaire"] = {
128896,
},
["Ouverture d’un caveau ancien"] = {
128908,
},
["Teinture de sang de tigre"] = {
128940,
},
["Porteur de flamme"] = {
419127,
},
["Protection des Astres"] = {
128988,
},
["Relique de Yu’lon"] = {
128990,
},
["Relique de Chi Ji"] = {
128991,
},
["Bière délicieuse"] = {
167982,
},
["Mesure de niveau de sha"] = {
129089,
},
["Saut dans le cerceau"] = {
129312,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["Placer le miel"] = {
129350,
},
["Création d’un esprit d’harmonie"] = {
129352,
},
["Placer un explosif wu kao"] = {
129362,
},
["Laisse en chaîne pour mascotte"] = {
129417,
},
["Ambre revitalisant"] = {
129498,
},
["Phénix pandaren cramoisi"] = {
129552,
},
["Rune mogu de paralysie"] = {
129554,
},
["Planter une graine de cactus des Cisailles"] = {
129623,
},
["Bannière de Theramore"] = {
129624,
},
["Planter une graine de feuillociraptor"] = {
129628,
},
["Mini bombe de mana"] = {
129635,
},
["Lanceur de feux d’artifice"] = {
129694,
},
["Effet de Toison dorée"] = {
129737,
},
["Faim"] = {
129812,
},
["Mélodie à la flûte de Pan"] = {
129836,
},
["Planter une graine de carillonnette"] = {
129863,
},
["Distraction salyin"] = {
129864,
},
["Planches de bois cassables"] = {
129892,
},
["Planches en bambou cassables"] = {
129893,
},
["Pile de blocs de pierre pouvant être cassés"] = {
129894,
},
["Serpent-nuage vénérable fulminant"] = {
129918,
},
["Tigre de monte pandashan vert"] = {
129932,
},
["Tigre de monte pandashan bleu"] = {
129934,
},
["Tigre de monte pandashan rouge"] = {
129935,
},
["Planter des sorcielles"] = {
129974,
},
["Planter une courge de jade"] = {
129976,
},
["Planter un melon à rayures"] = {
129978,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Chèvre de monte brune"] = {
130086,
},
["Nuage volant rouge"] = {
130092,
},
["Martar Despawn Aura"] = {
130108,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Pièce porte-bonheur de Scotty"] = {
130121,
},
["Chèvre de monte blanche"] = {
130137,
},
["Chèvre de monte noire"] = {
130138,
},
["+10 en cuisine de Pandarie"] = {
130145,
130147,
},
["Invocation d’une pousse paisible"] = {
130146,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Peindre la cible"] = {
170526,
466882,
},
["Pioche"] = {
370545,
},
["Lance-fusée de Nazgrim"] = {
130415,
130871,
},
["Lance-fusées de Sully"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Esprit de vie"] = {
130649,
},
["Esprit de l’eau"] = {
130650,
},
["Béhémoth indiscipliné"] = {
130678,
},
["Tentacule de jade"] = {
130726,
},
["Chèvre excitée par le kafa"] = {
130730,
},
["Tentative de s’équiper du sac"] = {
130747,
},
["Force exceptionnelle (proportionnel)"] = {
130749,
},
["Parade supérieure"] = {
130758,
},
["Vénus"] = {
130759,
},
["Chapeau stylé"] = {
381716,
},
["Yack déchaîné"] = {
130895,
},
["Immobilisation"] = {
428854,
443957,
},
["Fils de Galion"] = {
130965,
},
["Vrilles du Vide"] = {
189421,
},
["Tient un vaporisateur à insectes de collection"] = {
131063,
},
["Tient un arrosoir"] = {
131064,
},
["Tient une charrue"] = {
131065,
},
["Semer des graines de sorcielle"] = {
131093,
},
["Semer des graines de courge de jade"] = {
131094,
},
["Semer des graines de melon à rayures"] = {
131095,
},
["Marque du guépard"] = {
131151,
},
["Epouvantail pandaren"] = {
131171,
},
["Retirer la culture"] = {
131187,
},
["Tient une pelle"] = {
131188,
},
["Feu d'artifice de fleurs de jade"] = {
131200,
131258,
},
["Feu d'artifice de fleurs d’automne"] = {
131210,
131256,
},
["Collecter l’eau millénaire"] = {
131230,
},
["Dans les ombres"] = {
183666,
184918,
},
["Mini-friandise magique"] = {
131307,
},
["Feu d’artifice de l’Alliance"] = {
131317,
171072,
},
["Feu d’artifice de la Horde"] = {
131318,
171073,
},
["Pointe de bouclier en ectofer"] = {
131464,
131928,
},
["M.A.P.V."] = {
131493,
},
["Bannissement incontrôlé"] = {
131510,
},
["Tape et coupe"] = {
131585,
},
["Bague de coquillage"] = {
131582,
},
["Invocation du seigneur des pinces"] = {
131583,
},
["Esprit de l’eau pandaren"] = {
131590,
},
["Œil de serpent"] = {
131776,
},
["Bière-heaume"] = {
131785,
},
["Poussé par le vent"] = {
235019,
288391,
},
["Serpent-nuage de rubis fulminant"] = {
132036,
},
["Phénix pandaren cendré"] = {
132117,
},
["Phénix pandaren émeraude"] = {
132118,
},
["Phénix pandaren pourpre"] = {
132119,
},
["Relique de Guo-Lai"] = {
132278,
},
["Relique du roi-tonnerre"] = {
132279,
},
["Chanson du luth solaire"] = {
132452,
},
["Lancer le ballon ovale"] = {
132480,
},
["Coup de pied à la balle"] = {
132563,
1221338,
},
["Souffler dans le sifflet de Sombrelune"] = {
132568,
},
["Phalène impérial"] = {
132574,
},
["Ver à soie impérial"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Ombrefiel sha"] = {
132602,
},
["Invocation d’arc-en-ciel"] = {
132610,
},
["Fruit pourri"] = {
132690,
},
["9e anniversaire de WoW"] = {
132700,
},
["Trottineur de Sombrelune"] = {
132762,
},
["Lames affûtées"] = {
272911,
},
["Luisant de Sombrelune"] = {
132785,
},
["Invocation d’Ogudei"] = {
132826,
},
["Bombe collante"] = {
168655,
220931,
},
["Cerf-volant pandaren de jade"] = {
133023,
},
["Tubercule de célératte"] = {
133024,
},
["Planter un éclat de portail instable"] = {
133036,
},
["Enfouissement"] = {
463196,
},
["Éclat de portail pour Orgrimmar"] = {
136259,
},
["Éclat de portail pour Hurlevent"] = {
136258,
},
["Éclat de portail pour les Pitons-du-Tonnerre"] = {
136257,
},
["Éclat de portail pour Fossoyeuse"] = {
136256,
},
["Éclat de portail pour Lune-d’Argent"] = {
136253,
},
["Éclat de portail pour Forgefer"] = {
136255,
},
["Éclat de portail pour Darnassus"] = {
136254,
},
["Éclat de portail pour l’Exodar"] = {
136252,
},
["Invocation d’un cerf empilable"] = {
133371,
},
["Bien approvisionné"] = {
134104,
},
["Brûler les fournitures"] = {
133406,
},
["Suprématie de la Horde"] = {
134956,
},
["Suprématie de l’Alliance"] = {
134946,
},
["Excavatron piraté"] = {
133476,
},
["Cocktail molotov de Baille-Fonds"] = {
133505,
},
["Placer un factionnaire"] = {
344266,
464277,
},
["Recruter un mage"] = {
133574,
133781,
},
["Recruter un paladin"] = {
133575,
133782,
},
["Recruter un prêtre"] = {
133577,
133783,
},
["Recruter un druide"] = {
133579,
133784,
},
["Recruter un guerrier"] = {
133580,
133785,
},
["Recruter un voleur"] = {
133581,
133786,
},
["Recruter un chaman"] = {
133582,
133787,
},
["Alimentation du portail : Avant-poste de Grilletorpille"] = {
133584,
},
["Alimentation du portail : Orgrimmar"] = {
133585,
},
["Alimentation du portail : Sanctuaire des Deux-Lunes"] = {
133586,
},
["Banquet de la halte de la Domination"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Travail manuel"] = {
133632,
},
["Recruter des gardes"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Banquet du territoire du Lion"] = {
133791,
},
["Invocation de portail : Brûleciel"] = {
133788,
},
["Invocation de portail : Sanctuaire des Sept-Étoiles"] = {
133789,
},
["Invocation de portail : Hurlevent"] = {
133790,
},
["Déverrouiller le tome"] = {
133806,
},
["« Nouvelles » jumelles à infrarouges « améliorées »"] = {
133937,
},
["Télécommande universelle détonante"] = {
133955,
},
["Souvenir d’Ombrelune"] = {
134013,
140217,
},
["Souvenir des Tranchantes"] = {
134023,
140216,
},
["Pierre de foyer de Vol’jin"] = {
134026,
},
["Regard"] = {
195503,
},
["Souvenir de Raz-de-Néant"] = {
134039,
140215,
},
["Bannières de la Horde"] = {
134141,
},
["Caisse de rongeurs"] = {
134142,
134148,
},
["Obélisque de tromperie"] = {
134143,
134149,
},
["Autel de vision télépathique"] = {
134144,
134150,
},
["Excavatrons piratés"] = {
134146,
134151,
},
["Bannières de l’Alliance"] = {
134147,
},
["Chargé pour résister"] = {
134155,
},
["Golem céleste"] = {
134359,
139192,
},
["Ponte d’un œuf"] = {
340188,
},
["Courant descendant"] = {
214340,
},
["Plumes"] = {
286474,
},
["Pierre de combat élémentaire sans défaut"] = {
134448,
},
["Pierre de combat bestiale sans défaut"] = {
134482,
},
["Pierre de combat de bestiole sans défaut"] = {
134484,
},
["Pierre de combat aérienne sans défaut"] = {
134486,
},
["Pierre de combat magique sans défaut"] = {
134487,
},
["Pierre de combat aquatique sans défaut"] = {
134488,
},
["Pierre de combat mécanique sans défaut"] = {
134489,
},
["Pierre de combat morte-vivante sans défaut"] = {
134490,
},
["Pierre de combat humanoïde sans défaut"] = {
134491,
},
["Pierre de combat draconique sans défaut"] = {
134492,
},
["Pierre de combat élémentaire polie"] = {
134494,
},
["Pierre de combat bestiale polie"] = {
134495,
},
["Pierre de combat polie"] = {
134496,
},
["Pierre de combat aérienne polie"] = {
134497,
},
["Pierre de combat magique polie"] = {
134498,
},
["Pierre de combat aquatique polie"] = {
134499,
},
["Pierre de combat mécanique polie"] = {
134501,
},
["Pierre de combat morte-vivante polie"] = {
134502,
},
["Pierre de combat humanoïde polie"] = {
134503,
},
["Pierre de combat draconique polie"] = {
134504,
},
["Chaton de braise"] = {
134538,
},
["Palefroi des vents"] = {
134573,
},
["Remplissage de tonneau"] = {
134641,
},
["Pierre de combat sans défaut"] = {
134644,
},
["Chaudron de ravitaillement"] = {
134673,
134684,
134923,
},
["Traite"] = {
268830,
},
["Création de déguisement de Kor’kron"] = {
134731,
},
["Déguisement de Kor’kron"] = {
134734,
141886,
},
["Pierre de combat de bestiole polie"] = {
134761,
},
["Drain"] = {
322065,
352909,
365614,
},
["Poignée de fer"] = {
134832,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Déguisement de grumelot"] = {
134886,
},
["Esprit du feu pandaren"] = {
134892,
},
["Esprit de l’air pandaren"] = {
134894,
},
["Esprit de la terre pandaren"] = {
134895,
},
["Résolution du fantassin"] = {
134944,
},
["Formation du SI:7"] = {
134945,
},
["Ténacité du grunt"] = {
134953,
},
["Elite kor’kron"] = {
134954,
},
["Mouchard savamment déguisé"] = {
134970,
},
["Potion de puissance de bastonneur"] = {
134986,
},
["Potion de ruse de bastonneur"] = {
134987,
},
["Potion d’adresse de bastonneur"] = {
134989,
},
["Décodage"] = {
134993,
167981,
303556,
},
["Potion de soins de bastonneur"] = {
134998,
},
["Initiateur d’incomplétude corporelle"] = {
135002,
},
["Soluté de kafa chimique accélérateur d’Hélix"] = {
135011,
},
["Lancer de fruits pourris"] = {
135014,
},
["Dragon du manège"] = {
135022,
},
["Griffon du manège"] = {
135023,
},
["Murloc du manège"] = {
135025,
},
["Fusée du manège"] = {
135026,
},
["Wyverne du manège"] = {
135027,
},
["Jaillissement d’eau"] = {
213385,
},
["Potion de soins archi-puissante de bastonneur"] = {
135081,
},
["Faveur d’encouragement"] = {
135082,
},
["Générateur algorithmique de prédiction d’attaque"] = {
135088,
},
["Moteur thermique externe"] = {
135149,
},
["Mécagnon"] = {
135156,
},
["Champ de camouflage"] = {
156136,
},
["Désinsecteur à prise en main intuitive"] = {
135224,
},
["Araignée des ossements géante"] = {
135254,
},
["Abomination fongique"] = {
135255,
},
["M. Bigglesworth"] = {
135256,
},
["Chiot raccommodé"] = {
135257,
},
["Messager de la Flamme"] = {
135258,
},
["Diablotin du magma"] = {
135259,
},
["Noyau de cinérite"] = {
135261,
},
["Jeune dragon sauvage"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Garde dragonnet Griffemort"] = {
135265,
},
["Globule de Viscidus"] = {
135266,
},
["Idole d’Anubisath"] = {
135267,
},
["Mini tueur d’esprit"] = {
135268,
},
["Larme des Sin’dorei"] = {
135330,
},
["Mis en bouteille"] = {
135376,
},
["Poussière de sommeil enchantée"] = {
135388,
},
["Agitation"] = {
281735,
},
["Grand griffon cuirassé"] = {
135416,
},
["Grande wyverne cuirassée"] = {
135418,
},
["Décharge de la télécommande reprogrammée"] = {
135422,
},
["Lancer une pomme pourrie"] = {
135445,
},
["Lancer une pastèque pourrie"] = {
135446,
},
["Lancer une banane pourrie"] = {
135447,
},
["Lancer des explosifs instables"] = {
135458,
},
["Bombe de foudre"] = {
257531,
},
["Marmiton"] = {
138824,
139196,
},
["Grande recommandation des Hameçonneurs"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Grande recommandation de l’opération Bouclier"] = {
135710,
},
["Grande recommandation de l’offensive Domination"] = {
135711,
},
["Grande recommandation des Chroniqueurs"] = {
135712,
},
["Grande recommandation de l’ordre du Serpent-nuage"] = {
135713,
},
["Grande recommandation des Laboureurs"] = {
135714,
},
["Grande recommandation des Pandashan"] = {
135715,
},
["Grande recommandation des Astres vénérables"] = {
135716,
},
["Grande recommandation du Lotus doré"] = {
135717,
},
["Grande recommandation des Klaxxi"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Emote de boss d’eau touché par les esprits"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Invocation de Fennie"] = {
135912,
},
["Friandises pour bestioles d’Ella"] = {
135935,
},
["Aiguille et fil"] = {
136083,
},
["Détection des faiblesses"] = {
136084,
},
["Etau de brume"] = {
136085,
},
["Grâce de l’archer"] = {
136086,
},
["Consolateur"] = {
136087,
},
["Fin tireur"] = {
136088,
175633,
},
["Vision arcanique"] = {
136089,
},
["Charme de soigneur"] = {
136090,
},
["Vaillance chevaleresque"] = {
136091,
},
["Durabilité excellente"] = {
136092,
},
["Analyse"] = {
370874,
1288474,
},
["Invitation maculée de sang"] = {
136149,
},
["Grand griffon"] = {
136163,
},
["Grande wyverne"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Hurleciel cuirassé"] = {
136400,
},
["Métamorphose : chèvre"] = {
136426,
},
["Rejeton d’Horridon"] = {
136471,
},
["Appeler la bête"] = {
136483,
},
["Grimoire venteux"] = {
136484,
},
["Destrier ignoble"] = {
136505,
},
["Porte des ténèbres"] = {
136508,
},
["Haut-de-forme de Sombrelune"] = {
136583,
},
["Coiffe de pêche de Sombrelune"] = {
136600,
},
["Elargissement arcanique"] = {
136798,
},
["Incantation de Gura"] = {
136909,
},
["Capture d’âme"] = {
290219,
},
["Jeter la rampante"] = {
136950,
},
["Siphon de résonance"] = {
136970,
},
["Éclair focalisé"] = {
215630,
},
["Moganite chargée"] = {
137257,
},
["Panda roux"] = {
137568,
},
["Sablon vivant"] = {
137977,
},
["Carte du ciel"] = {
177938,
},
["Exécuter le rituel"] = {
423935,
423936,
423937,
},
["Siphon de cristal"] = {
138072,
},
["Micro-factionnaire saccage-soleil"] = {
138082,
},
["Mordilleur zandalari"] = {
138087,
},
["Incantation de Haqin"] = {
138110,
},
["Coup brutal"] = {
214168,
},
["Fils d’Animus"] = {
138161,
},
["Sac de survivant"] = {
138215,
},
["Purificateur"] = {
300990,
},
["Porc-épique spectral"] = {
138285,
},
["Navrecorne chétif"] = {
138287,
},
["Alter Item Test"] = {
138369,
},
["Panda crin-de-soleil"] = {
138380,
},
["Panda neigeux"] = {
138381,
},
["Panda des montagnes"] = {
138382,
},
["Insigne des Pandashan volé"] = {
138417,
},
["Insigne des Klaxxi volé"] = {
138418,
},
["Insigne des Astres vénérables volé"] = {
138419,
},
["Insigne du Lotus doré volé"] = {
138420,
},
["Navrecorne primordial cobalt"] = {
138423,
},
["Navrecorne primordial d’ambre"] = {
138424,
},
["Navrecorne primordial ardoise"] = {
138425,
},
["Navrecorne primordial jade"] = {
138426,
},
["Savoir zandalari ancien"] = {
138430,
},
["Tapecul"] = {
144399,
},
["Incantation de Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Raptor primordial ivoirin"] = {
138640,
},
["Raptor primordial rouge"] = {
138641,
},
["Raptor primordial noir"] = {
138642,
},
["Raptor primordial vert"] = {
138643,
},
["Siphon d’anima"] = {
315393,
},
["Lingot de foudracier"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Déguisement de navrecorne"] = {
138686,
},
["Accélérateur"] = {
214120,
},
["Sang-de-vie"] = {
138724,
295078,
295165,
},
["Changement de tactique"] = {
138728,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Navrecorne pygmée"] = {
138825,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Réédition du Tranchant planaire"] = {
138876,
},
["Réédition du Croissant lunaire"] = {
138877,
},
["Réédition du Marteau poing-de-drake"] = {
138882,
},
["Réédition de Tonnerre"] = {
138883,
},
["Réédition de la Garde du feu"] = {
138888,
},
["Réédition de la Lame Cœur-de-lion"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Rejeton de G’nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Sauvegarde zandalari"] = {
138925,
},
["Essence ardente"] = {
138927,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Barrière d’âme"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Oisillon de Ji Kun"] = {
139148,
},
["Navrecorne frêle"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Source d’énergie personnelle de Jard"] = {
139176,
143743,
},
["Bannissement éternel"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Unité réfrigérante améliorée"] = {
139197,
},
["Orbe du gardien de la porte"] = {
139274,
},
["Minuscule carpe rouge"] = {
139361,
},
["Minuscule carpe bleue"] = {
139362,
},
["Minuscule carpe verte"] = {
139363,
},
["Minuscule carpe blanche"] = {
139365,
},
["Serpent-nuage du gladiateur malveillant"] = {
139407,
},
["Téléportation : arène de Castagn’ar"] = {
139432,
},
["Téléportation : Bar-Tabasse de Bizmo"] = {
139437,
},
["Serpent-nuage de cobalt fulminant"] = {
139442,
},
["Tempête de météores"] = {
432402,
433358,
},
["Couvée de Ji Kun"] = {
139448,
},
["Propulseur arcanique"] = {
139459,
},
["Poussière soporifique"] = {
139488,
},
["Déverrouillage de la porte ancienne"] = {
139489,
},
["Piège de rune de givre"] = {
139490,
},
["Potion de pieds lestes"] = {
139492,
},
["Un banal caillou"] = {
139495,
},
["Pêche à la lance crasselame"] = {
139505,
},
["Aile-de-sang cuirassée"] = {
139595,
},
["Détruire le collecteur de mana des Saccage-Soleil"] = {
139603,
},
["Enchantement d’arme (Tyrannie glorieuse)"] = {
139631,
},
["Incantation de Vu"] = {
139657,
},
["Détruire le focalisateur de mana du Kirin Tor"] = {
139736,
},
["Ouverture d’un coffre orageux"] = {
139770,
},
["Mordille-chevilles zandalari"] = {
139932,
},
["Écrase-pieds zandalari"] = {
139933,
},
["Ronge-orteils zandalari"] = {
139934,
},
["Semer des graines de carillonnette"] = {
139975,
},
["Semer des graines de serpencine"] = {
139977,
},
["Semer des graines énigmatiques"] = {
139978,
},
["Semer des graines de bulbemage"] = {
139981,
},
["Semer des graines de cactus des Cisailles"] = {
139983,
},
["Semer des graines de feuillociraptor"] = {
139986,
},
["Splendeur du cuir"] = {
140040,
},
["Splendeur des écailles"] = {
140041,
},
["Cœur du serpent"] = {
140050,
},
["Diamant primordial"] = {
140060,
},
["Insigne de l’assaut des Saccage-Soleil"] = {
140143,
},
["Insigne supérieur de l’offensive des Saccage-Soleil"] = {
140144,
},
["Insigne de l’offensive du Kirin Tor"] = {
140145,
},
["Insigne supérieur de l’offensive du Kirin Tor"] = {
140147,
},
["Insigne de l’assaut des Pandashan"] = {
140152,
},
["Déverrouillage du trésor funéraire de Lei Shen"] = {
140156,
},
["Summon Image of Wrathion"] = {
140195,
},
["Grande recommandation de l’offensive du Kirin Tor"] = {
140226,
},
["Grande recommandation de l’assaut des Saccage-Soleil"] = {
140228,
},
["Grande recommandation de l’assaut des Pandashan"] = {
140235,
},
["Navrecorne primordial doré"] = {
140249,
},
["Navrecorne primordial cramoisi"] = {
140250,
},
["Balise du Kirin Tor"] = {
140295,
},
["Balise des Saccage-Soleil"] = {
140300,
},
["Tonneau de bière"] = {
422465,
},
["Bannière de l’offensive du Kirin Tor"] = {
140365,
},
["Bannière de l’assaut des Saccage-Soleil"] = {
140370,
},
["Piétinement de diablosaure"] = {
224059,
},
["Création de minerai d’ectofer"] = {
141363,
},
["Création de kyparite"] = {
141406,
},
["P’tit méchant loup"] = {
141433,
},
["Gardien de ménagerie"] = {
141434,
},
["Abyssal du Néantespace"] = {
141435,
},
["Capitaine des flots"] = {
141436,
},
["Ondulin souillé"] = {
141437,
},
["Traqueur de Glissecroc"] = {
141446,
},
["Saccageur de poche"] = {
141447,
},
["Implorateur du vide inférieur"] = {
141448,
},
["Jeune faucon-phénix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diablotin diabolique"] = {
141451,
},
["Arme"] = {
423956,
423957,
423958,
423959,
423960,
},
["Création de feuille de thé vert"] = {
141656,
},
["Création de pavot de pluie"] = {
141657,
},
["Création d’herbe à soie"] = {
141658,
},
["Création de lys des neiges"] = {
141659,
},
["Création de berluette"] = {
141660,
},
["Création d’herbe désacralisée"] = {
141661,
},
["Rage primordiale"] = {
289520,
},
["Gahz’rooki"] = {
141789,
},
["Imprégnation d’armure - Ceinture"] = {
141843,
},
["Savant fou"] = {
433079,
},
["Imprégnation d’armure - Cuirasse"] = {
141861,
},
["Imprégnation d’armure - Bottes"] = {
141863,
},
["Imprégnation d’armure - Gants"] = {
141864,
},
["Imprégnation d’armure - Heaume"] = {
141865,
},
["Imprégnation d’armure - Jambières"] = {
141866,
},
["Imprégnation d’armure - Epaules"] = {
141867,
},
["Réducteur de corps complets"] = {
141917,
},
["La vie en couleur"] = {
141930,
},
["Tambours spirituels de Sen’jin"] = {
141970,
},
["Fluide vivant"] = {
142028,
},
["Horreur visqueuse"] = {
142029,
},
["Crassouillet"] = {
142030,
},
["Deckstrier ailé"] = {
142073,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Friandise pour familier inférieure"] = {
142204,
},
["Champion de la castagne"] = {
143625,
},
["Val’kyr en herbe"] = {
1294046,
},
["Faucon-dragon rouge cuirassé"] = {
142266,
},
["Ballonnement de Trés’or"] = {
142278,
},
["Fusil à eau pandashan"] = {
142325,
},
["Contrôle d’Edgar"] = {
142372,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Enchantement d’arme (Danse d’acier sanglante)"] = {
142468,
},
["Enchantement d’arme (Esprit conquérant)"] = {
142469,
},
["Faucon-dragon bleu cuirassé"] = {
142478,
},
["Caravane errante de garde-foyer"] = {
142515,
},
["Mushan mastoc de bastonneur"] = {
142641,
},
["Impulsion"] = {
215264,
},
["Nova"] = {
1272755,
},
["Dragon-faë enchanté"] = {
142878,
},
["Ancien en fleurs"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Barre d’attache en fer"] = {
142905,
},
["Destrier spectral bardé de fer"] = {
142910,
},
["Etendard de bataille sombrelance"] = {
142915,
},
["Flûte de Xan’tish"] = {
142917,
},
["Bâton de pluie"] = {
142920,
},
["Placer la caisse de fournitures"] = {
142933,
},
["Claquement"] = {
345669,
},
["Prêt à exploser"] = {
275892,
},
["Planter une Bannière loup-de-givre"] = {
143414,
151088,
},
["Étoffe des Astres et ses nombreux usages"] = {
143626,
},
["Invocation de Zeradar"] = {
143637,
},
["Peau magnifique durcie et ses nombreux usages"] = {
143644,
},
["Lingot de trillium équilibré et ses nombreux usages"] = {
143646,
},
["Lancer la torche aux flammes féroces"] = {
143654,
},
["Rob-les-Bons-Tuyaux"] = {
143703,
143714,
},
["Finaud"] = {
143732,
334160,
},
["Bûcher funéraire"] = {
447565,
447567,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Orgueil"] = {
166361,
},
["Marque d’arrogance"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Défense téméraire"] = {
335582,
},
["Loulou"] = {
144761,
261981,
},
["Voile de Croc-de-Lune"] = {
144787,
},
["Soupe de nouilles"] = {
149026,
},
["Soupe de nouilles de luxe"] = {
144959,
},
["Soupe de nouilles « Les Trésors de la Pandarie »"] = {
144960,
},
["Kit de stand de nouilles"] = {
145038,
},
["Kit de stand de nouilles de luxe"] = {
145061,
},
["Kit de stand de nouilles « Les Trésors de la Pandarie »"] = {
145062,
},
["Stand de nouilles"] = {
145166,
},
["Stand de nouilles de luxe"] = {
145169,
},
["Stand de nouilles « Les Trésors de la Pandarie »"] = {
145196,
},
["Croc-de-Lune"] = {
145133,
},
["Reconnaissance"] = {
303522,
},
["Kit de grand stand de nouilles"] = {
145167,
},
["Kit de grand stand de nouilles de luxe"] = {
145170,
},
["Kit de grand stand de nouilles « Les Trésors de la Pandarie »"] = {
145197,
},
["Aspect de Croc-de-Lune"] = {
145255,
},
["Tempête de vent"] = {
433256,
433263,
433264,
433265,
},
["Tranches de pommette assaisonnées"] = {
145305,
},
["Soupe de fleurs épicée"] = {
145307,
},
["Glace à la mangue"] = {
145308,
},
["Délice du fermier"] = {
145309,
},
["Champibons farcis"] = {
145310,
},
["Omelette mousseuse de plumesoie"] = {
145311,
},
["Récupérateur de bière"] = {
145333,
},
["Appel des brumes"] = {
145430,
},
["Xu Fu, petit de Xuen"] = {
145696,
},
["Chi Chi, gruon de Chi Ji"] = {
145697,
},
["Yu’la, dragonnet de Yu’lon"] = {
145698,
},
["Zao, bufflon de Niuzao"] = {
145699,
},
["Glyphe des anges"] = {
148275,
},
["Parchemin de résurrection"] = {
442201,
},
["Arrogance"] = {
234113,
313216,
},
["Promptitude"] = {
145955,
146019,
146025,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Endurance de Niuzao"] = {
146193,
},
["Rafale de Xuen"] = {
146195,
},
["Essence de Yu’lon"] = {
146197,
440836,
},
["Esprit de Chi Ji"] = {
146199,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Création de ceinture"] = {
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
},
["Création de bottes"] = {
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
469460,
},
["Création de plastron"] = {
146238,
146261,
146270,
400668,
421761,
},
["Création de gants"] = {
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
},
["Création de heaume"] = {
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
400665,
},
["Création de jambières"] = {
146241,
146265,
146273,
146281,
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
400671,
421764,
469457,
},
["Création d’épaulières"] = {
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
469456,
},
["Création de brassards"] = {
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
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
},
["Création d’un anneau"] = {
146244,
168103,
185217,
187907,
},
["Création de cape"] = {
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
},
["Création de robe"] = {
146278,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Contemplation intérieure"] = {
146323,
},
["Manœuvres défensives"] = {
146344,
},
["Attraper du grain"] = {
146349,
},
["Tacticien"] = {
146395,
},
["Commencer à travailler"] = {
460922,
1224372,
},
["Essence d’Irion"] = {
146428,
},
["Tambours de rage"] = {
146555,
146613,
},
["Passe-partout"] = {
146589,
1237238,
},
["Déflagration en arc de cercle"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sabre de guerre kaldorei vicieux"] = {
146615,
},
["Cheval de guerre squelette vicieux"] = {
146622,
},
["Médaillon de ténacité artisanal du gladiateur malveillant"] = {
146638,
},
["Glyphe du squelette"] = {
148266,
},
["Glyphe d’évaporation"] = {
148271,
},
["Totem du Vide"] = {
176274,
},
["Fouet du Vide"] = {
317290,
},
["Bouclier du Vide"] = {
177268,
},
["Piège à âmes de Gul’dan"] = {
146915,
147002,
},
["Élixir de sagesse durable"] = {
146939,
},
["Glyphe de pilier de lumière"] = {
148274,
},
["Glyphe du maître d’armes"] = {
148292,
},
["Glyphe de l’élémentaire délié"] = {
148270,
},
["Cristal chantant"] = {
147055,
},
["Glyphe des hymnes inspirés"] = {
148278,
},
["P’tit Bling-Bling"] = {
147124,
},
["Livre des Ages"] = {
147226,
},
["Sagesse des âges"] = {
243877,
},
["Gardien d’esprit"] = {
1294330,
},
["Robustesse de Niuzao"] = {
440838,
},
["Lancer un défi"] = {
147286,
},
["Plume des vents"] = {
148521,
},
["Fardeau de l’éternité"] = {
147343,
},
["Maître d’armes"] = {
148114,
},
["Élixir des esprits vagabonds"] = {
147412,
},
["Union avec la Nature"] = {
147420,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Rosée du matin éternel"] = {
147476,
},
["Corbeau des tempêtes"] = {
147595,
},
["Déverrouillage de cache d’armure"] = {
147597,
148099,
148103,
148104,
},
["Bourse de pièces du Temps figé"] = {
147598,
},
["Déverrouillage du trésor englouti"] = {
147604,
},
["Casque de mousse maudit"] = {
147643,
},
["Pluie de grenouilles"] = {
147709,
},
["Chute de flammes"] = {
148537,
},
["Tête coupée d’écaille-cramoisie"] = {
147728,
},
["Glyphe des sha"] = {
148276,
},
["Glyphe d’esprits du raptor"] = {
148281,
},
["Glyphe d’ancêtres rémanents"] = {
148282,
},
["Squelette"] = {
147963,
},
["Élémentaire délié"] = {
147970,
},
["Évaporation"] = {
147971,
},
["Pilier de lumière"] = {
147974,
},
["Curieuse montre en bronze"] = {
147985,
147988,
},
["Invocation du bateau de l’effroi Vazuvius"] = {
148026,
},
["Petit lutin feuille-d’orne"] = {
148046,
},
["Gruon azur"] = {
148047,
},
["Bombinette Boîte-Noire"] = {
148049,
},
["Gouttelette rubis"] = {
148050,
},
["Jonquille boute-en-train"] = {
148051,
},
["Jeune aspic mortel"] = {
148052,
},
["Gouttelette d’Y’Shaarj"] = {
148058,
},
["Sha-ton gluant"] = {
148059,
},
["Danseur brumejade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Flamme inquiétante"] = {
148062,
},
["Elémenbière puant"] = {
148063,
},
["Crabe pincépine"] = {
148066,
},
["Jeune grenouille gobeuse"] = {
148067,
},
["Hymnes inspirés"] = {
148074,
},
["Esprits du raptor"] = {
148079,
},
["Ancêtres rémanents"] = {
148080,
},
["Invocation d’un familier élémentaire"] = {
148118,
},
["« Gentilhomme »"] = {
148206,
},
["Consommer la gastro-nomie ogre"] = {
148238,
},
["« Petite princesse »"] = {
148244,
},
["« Pirate effrayant »"] = {
148245,
},
["Gros nœud rose"] = {
148246,
},
["Masque de la colère"] = {
148361,
},
["Masque de la peur"] = {
148366,
},
["Masque de la haine"] = {
148367,
},
["Masque de la violence"] = {
148368,
},
["Défenseur céleste"] = {
149228,
},
["Foldingue"] = {
148373,
},
["Encensoir d’éternelle agonie"] = {
148385,
},
["Cendre noire"] = {
148386,
},
["Cendre blanche"] = {
148388,
},
["Rejeton de Galakras"] = {
148392,
},
["Loup de guerre kor’kron"] = {
148396,
},
["Mastodonte kor’kron"] = {
148417,
},
["Porc-épique vengeur"] = {
148427,
},
["Mushan cendrepeau"] = {
148428,
},
["Serment du guetteur de feu"] = {
148429,
},
["Vents temporels"] = {
148446,
},
["Serpent-nuage d’onyx fulminant"] = {
148476,
},
["Brume de jade"] = {
148523,
},
["Herbe faiblement luisante"] = {
148525,
},
["Soie gluante"] = {
148526,
},
["Couvelin de Gu’chi"] = {
148527,
},
["Conque de carapateur"] = {
148528,
},
["Complainte du marin au temps figé"] = {
148529,
},
["Porc-épique harmonieux"] = {
148530,
},
["Parole de feu d’Ordos"] = {
148533,
},
["Carillon de la mort d’Ordos"] = {
148534,
},
["Dagues de la flamme noire"] = {
148538,
},
["Pierre à pluie"] = {
148547,
},
["Pierre de blizzard"] = {
148548,
},
["Pierre de cendres"] = {
148549,
},
["Pierre du couchant"] = {
148550,
},
["Esprit jadefeu"] = {
148552,
},
["Four éternel"] = {
148553,
},
["Spores étranges"] = {
148554,
},
["Mousse dorée"] = {
148558,
},
["Grog spectral"] = {
148565,
},
["Petit assistant infect"] = {
148567,
},
["Utilisation de la commande de Cogn’Baff volant"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Invocation de l’équipage du Bigorneau"] = {
148597,
},
["Serpent-nuage du gladiateur tyrannique"] = {
148618,
},
["Serpent-nuage du gladiateur dramatique"] = {
148619,
},
["Serpent-nuage du gladiateur orgueilleux"] = {
148620,
},
["Noyau de cautérisation"] = {
148623,
},
["Mushan cendrepeau furieux"] = {
148626,
},
["Panneau d’avertissement"] = {
148627,
},
["Lanterne céleste"] = {
148684,
},
["Invocation d’un maître brasseur spectral"] = {
148732,
},
["Invocation d’un marche-vent spectral"] = {
148733,
},
["Invocation d’un tisse-brume spectral"] = {
148734,
},
["Création de lavallière"] = {
148740,
},
["L’union fait la force"] = {
271546,
280625,
},
["Création de bibelot"] = {
148746,
},
["Planeur doré"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Etincelles"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Courage"] = {
345743,
},
["Boire de la bière du singe espiègle"] = {
305441,
},
["Danger Detector Jump"] = {
149013,
},
["Fuite du danger"] = {
149018,
},
["E.I.P. de dragon"] = {
149023,
},
["Invocation du cœur de Fernus"] = {
149073,
},
["Création d’un cristal sha"] = {
149087,
},
["Bourse de sagesse durable"] = {
149222,
},
["Bourse surdimensionnée de sagesse durable"] = {
149223,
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
["Poudre d’explosion rochenoire"] = {
149511,
},
["Saboter le canon"] = {
149517,
},
["Chiot porte-tonnelet d’Alterac"] = {
149787,
},
["Fusée de D’kaan"] = {
149791,
},
["Kaamurlott"] = {
149792,
},
["Hache de Garloc"] = {
149797,
},
["Hippogriffe émeraude"] = {
149801,
},
["Gobelin au trésor"] = {
149810,
},
["Jog"] = {
149821,
},
["Ailes aquatiques"] = {
149855,
},
["Lame de Kroga"] = {
149882,
},
["Marteau de Rakish"] = {
149926,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Grappin sire-tonnerre"] = {
150258,
},
["Cachet de Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Esprit fureur-de-feu"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Prison du Vide"] = {
181098,
},
["Vaporisateur pour sangliers enragés"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Rayon de cristal de mellosite"] = {
151050,
151536,
151724,
},
["10e anniversaire de WoW"] = {
150986,
},
["Talismans de lien"] = {
151085,
},
["Amputation"] = {
162618,
},
["Œuf vide"] = {
456505,
},
["Lien élémentaire"] = {
399242,
400128,
},
["Âmes liées"] = {
288802,
},
["Téléportation : mine de la Masse-Sanglante"] = {
151895,
},
["Clarté d’esprit"] = {
336067,
},
["Couinement"] = {
1266305,
},
["Adaptation"] = {
274072,
336135,
},
["Saboter la machine de guerre"] = {
152324,
},
["Bloc de glace branlant de Bipsi"] = {
152421,
},
["Armes de la Horde de Fer"] = {
152666,
152675,
},
["Affres de l’agonie"] = {
278659,
},
["Send Event"] = {
228544,
234832,
},
["Faucher le gronn de Fer"] = {
152823,
},
["Solution de Gazleu"] = {
152958,
},
["Derniers sacrements"] = {
304129,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Pic mortel"] = {
354731,
364926,
},
["Invocation d’ancêtres"] = {
1264356,
},
["Aura"] = {
425472,
},
["Saccage-ciel de Fer"] = {
153489,
},
["Tremper l’armure"] = {
153674,
},
["Création de minerai de fer draenique"] = {
153702,
},
["Création de minerai d’argent"] = {
153811,
},
["Création de minerai d’étain"] = {
153812,
},
["Création de minerai d’or"] = {
153813,
},
["Création de minerai de fer"] = {
153814,
},
["Création de minerai de thorium"] = {
153815,
},
["Création de minerai de vrai-argent"] = {
153816,
},
["Création de minerai de mithril"] = {
153817,
},
["Création de minerai de gangrefer"] = {
153818,
},
["Création de minerai d’adamantite"] = {
153819,
},
["Création de minerai d’éternium"] = {
153820,
},
["Création de minerai de khorium"] = {
153821,
},
["Création de minerai de cobalt"] = {
153822,
},
["Création de minerai de saronite"] = {
153823,
},
["Création de minerai d’obsidium"] = {
153824,
},
["Création de minerai d’élémentium"] = {
153825,
},
["Création de minerai de pyrite"] = {
153826,
},
["Création d’une langue de serpent"] = {
153838,
},
["Création d’un lichen ancien"] = {
153839,
},
["Création d’un voile d’Azshara"] = {
153841,
},
["Création d’une aveuglette"] = {
153842,
},
["Création d’une églantine"] = {
153843,
},
["Création d’une doulourante"] = {
153844,
},
["Création d’une cendrelle"] = {
153845,
},
["Création d’une ortie blanche"] = {
153846,
},
["Création de dents de dragon"] = {
153847,
},
["Création d’une feuillerêve"] = {
153848,
},
["Création d’un glaurier"] = {
153849,
},
["Création d’une terrestrine"] = {
153850,
},
["Création d’une pâlerette"] = {
153851,
},
["Création d’une gangrelette"] = {
153852,
},
["Création d’une feuille de feu"] = {
153853,
},
["Création d’une fleur de feu"] = {
153854,
},
["Création d’un champignon fantôme"] = {
153855,
},
["Création d’un trèfle doré"] = {
153856,
},
["Création d’un sansam doré"] = {
153857,
},
["Création d’une dorépine"] = {
153858,
},
["Création d’une tombeline"] = {
153859,
},
["Création d’un gromsang"] = {
153860,
},
["Création d’un pétale de cœur"] = {
153861,
},
["Création d’un chapeglace"] = {
153862,
},
["Création d’une glacépine"] = {
153863,
},
["Création d’une moustache de Khadgar"] = {
153864,
},
["Création d’un sang-royal"] = {
153865,
},
["Création d’une fleur-de-liche"] = {
153866,
},
["Création d’une vietérule"] = {
153867,
},
["Création de mage royal"] = {
153868,
},
["Création d’un chardon de mana"] = {
153869,
},
["Création d’une sauge-argent des montagnes"] = {
153870,
},
["Création d’une néantine"] = {
153871,
},
["Création d’une cauchemardelle"] = {
153872,
},
["Création d’un lotus pourpre"] = {
153873,
},
["Création d’un voile-misère"] = {
153874,
},
["Création d’une chagrinelle"] = {
153875,
},
["Création d’une vignétincelle"] = {
153876,
},
["Création d’une étouffante"] = {
153877,
},
["Création d’une soleillette"] = {
153878,
},
["Création d’un chardonnier"] = {
153879,
},
["Création d’une rose de Talandra"] = {
153880,
},
["Création d’un terocône"] = {
153881,
},
["Création d’un lys tigré"] = {
153882,
},
["Création d’un jasmin crépusculaire"] = {
153883,
},
["Création d’une fouettine"] = {
153884,
},
["Création d’une aciérite sauvage"] = {
153885,
},
["Création de minerai de titane"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Haut-trotteur mécanique"] = {
153982,
},
["Appel de Thaelin Sombrenclume"] = {
154042,
},
["Création d’un lingot d’acier draenique"] = {
154161,
},
["Apprendre la spécialisation de fief : Portail de rappel"] = {
154471,
},
["Donner une arme"] = {
267594,
326069,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Sujet : fabricante d’armes Na’shra"] = {
154672,
},
["Cogn’Baff compresseur"] = {
154694,
},
["Cogn’Baff excavatueur"] = {
154696,
},
["Cogn’Baff à canon"] = {
154697,
},
["Cogn’Baff mortier"] = {
154698,
},
["Cogn’Baff lance-flammes"] = {
154699,
},
["Création d’une chariotte-inferno"] = {
154701,
},
["Sel de Fonderoc"] = {
154807,
},
["Administrer l’antidote"] = {
154883,
269938,
},
["Invocation d’une Porte des ténèbres miniature"] = {
154919,
},
["Déverrouillage de coffre"] = {
155038,
168128,
170675,
411436,
},
["Cor de guerre du maître de l’arène"] = {
155042,
},
["Libération"] = {
254830,
340096,
},
["Hologramme personnel"] = {
155111,
162214,
},
["Chargement"] = {
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Confinement"] = {
406069,
},
["Corps en feu"] = {
194067,
},
["Raffiner une météorite"] = {
155445,
},
["Défense d’elekk cuirassé"] = {
155447,
},
["Champignon du destin"] = {
155449,
},
["Ecureuil bouilli par le Vide"] = {
155485,
},
["Sérum de récupération"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Corbeau de l’effroi"] = {
155741,
},
["Bébé corbeau de l’effroi"] = {
155748,
},
["Petite étoile de Fer"] = {
155838,
},
["Casque de plongée en peau de grenouille"] = {
155853,
},
["Mine de proximité de la Horde de Fer"] = {
155918,
},
["Faire flamber"] = {
432442,
433362,
},
["Appel des ombres"] = {
331993,
},
["Fragmenteur de projectile d’Orguignard"] = {
156050,
162202,
},
["Filament de mégawatt"] = {
156061,
162203,
},
["Flacon d’Agilité supérieure draenique"] = {
156064,
156569,
},
["Flacon de polyvalence de Draenor"] = {
156067,
156072,
},
["Flacon de hâte de Draenor"] = {
156069,
},
["Flacon d’Intelligence draenique"] = {
156070,
156563,
},
["Flacon de Force draenique"] = {
156071,
156564,
},
["Flacon d’Agilité draenique"] = {
156073,
156561,
},
["Flacon d’armure de Draenor"] = {
156074,
156567,
},
["Solution éclair de Thaelin"] = {
156075,
},
["Flacon d’Endurance draenique"] = {
156077,
156568,
},
["Flacon de hâte supérieure de Draenor"] = {
156078,
},
["Flacon d’Intelligence supérieure draenique"] = {
156079,
156571,
},
["Flacon de Force supérieure draenique"] = {
156080,
156572,
},
["Flacon de polyvalence supérieure de Draenor"] = {
156081,
},
["Flacon d’Esprit supérieur de Draenor"] = {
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
},
["Flacon d’Endurance draenique supérieure"] = {
156084,
156576,
},
["Explosion de bombe de goudron"] = {
156101,
},
["Ombres convulsives"] = {
176874,
},
["Réducteur de monde"] = {
156132,
162206,
},
["Nettoyage"] = {
303509,
355046,
},
["Horion de lave"] = {
273448,
},
["Potion d’Agilité draenique"] = {
156423,
156577,
},
["Potion d’Intelligence draenique"] = {
156426,
156578,
},
["Potion de Force draenique"] = {
156428,
156579,
},
["Potion de polyvalence draenique"] = {
156430,
156580,
},
["Potion de mana canalisé draenique"] = {
156432,
156581,
},
["Potion de mana draenique"] = {
156436,
156582,
},
["Tonique de soins"] = {
156438,
172540,
},
["Potion de régénération draenique"] = {
156445,
156584,
},
["Étoile noire"] = {
369774,
397632,
397634,
397636,
},
["Pierre philosophale draenique"] = {
156560,
157136,
},
["Huile de croissant-sabre"] = {
156585,
},
["Chaudron d’alchimiste"] = {
160434,
},
["Catalyseur alchimique"] = {
156587,
},
["Catalyseur alchimique (ignescente)"] = {
156588,
},
["Catalyseur alchimique (dionée)"] = {
156589,
},
["Catalyseur alchimique (bourrache)"] = {
156590,
},
["Alchimie primordiale"] = {
156591,
},
["Catalyseur alchimique (orchidée)"] = {
156592,
},
["Catalyseur alchimique (lotus)"] = {
156593,
},
["Traité sur l’alchimie en Draenor"] = {
156614,
},
["Sérum de mutation"] = {
156624,
},
["Souvenir du vétéran loup-de-givre"] = {
156654,
},
["LIV-REUR"] = {
156756,
},
["Museleur neural"] = {
156779,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Briser le sceau"] = {
356221,
},
["template"] = {
157016,
},
["Tige de givrelette brisée"] = {
157022,
},
["Tige d’ignescente brisée"] = {
157023,
},
["Ichor de dionée de Gorgrond"] = {
157024,
},
["Pétale de bourrache"] = {
157025,
},
["Pétale de sagittaire de Nagrand"] = {
157027,
},
["Pétale d’orchidée de Talador"] = {
157028,
},
["Verdict final"] = {
337247,
},
["Walter"] = {
157066,
},
["Hydroglycérine rochenoire"] = {
157067,
},
["Téléportation de tunnel spatiotemporel"] = {
250796,
299083,
299084,
324031,
},
["Fragment de rochenoire"] = {
157516,
},
["Pépite de vérifer"] = {
157517,
},
["Chapeau de fruits hypnotisant"] = {
157737,
},
["Invocation : Infernal"] = {
182831,
},
["Appât à rats"] = {
157933,
},
["Broyeur-d’âmes"] = {
176602,
},
["Appât à furtifs agnathes"] = {
158031,
},
["Prise de température"] = {
158033,
},
["Appât à dormeurs tachetés"] = {
158034,
},
["Appât à esturgeons jaunes aveugles"] = {
158035,
},
["Appât à ammonites de feu"] = {
158036,
},
["Appât à scorpions de mer"] = {
158037,
},
["Appât à grangousier des abysses"] = {
158038,
},
["Appât à hokis des flots noirs"] = {
158039,
},
["Célébration forcée"] = {
158483,
},
["Minignominie"] = {
158261,
},
["Purifier l’âme"] = {
158278,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Chapeau de safari extrême"] = {
158474,
},
["Patate chaude gobeline"] = {
158484,
},
["Chapeau de safari"] = {
158486,
},
["Compétition de culturisme gobelin"] = {
158490,
},
["Ballon de plage en cuir"] = {
158515,
},
["Ours polaire surprise"] = {
158526,
},
["Libellule d’embuscade"] = {
158533,
},
["Manipulateur d’esprit"] = {
158581,
},
["Dissipation arcanique"] = {
158647,
},
["Libérer les flammes"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Phéromones de poisson"] = {
158693,
},
["Souffle de coup critique"] = {
158877,
158880,
158892,
158907,
},
["Souffle de hâte"] = {
158878,
158893,
158895,
158908,
},
["Souffle de maîtrise"] = {
158879,
158894,
158909,
},
["Souffle de polyvalence"] = {
158881,
158896,
158911,
},
["Don de coup critique"] = {
158884,
158887,
158899,
158914,
},
["Don de hâte"] = {
158885,
158900,
158902,
158915,
},
["Don de maîtrise"] = {
158886,
158901,
158916,
},
["Don de polyvalence"] = {
158889,
158903,
158918,
},
["Souffle de Maîtrise"] = {
158910,
},
["Don de Maîtrise"] = {
158917,
},
["Lanières de peau de bête brute"] = {
159069,
},
["Marque des Sire-Tonnerre"] = {
159235,
},
["Marque de la Main-Brisée"] = {
159236,
},
["Mini Restes"] = {
159296,
},
["Chevauchée du vent"] = {
390783,
},
["Carotte frappée"] = {
159581,
},
["Marque de Chanteguerre"] = {
159671,
},
["Marque des Loups-de-Givre"] = {
159672,
},
["Marque d’Ombrelune"] = {
159673,
},
["Marque de Rochenoire"] = {
159674,
},
["Rafale givrante"] = {
159904,
},
["Carte au trésor : crête de Givrefeu"] = {
159960,
},
["Fleurs mystérieuses"] = {
160093,
},
["Sujet : Lokra"] = {
160096,
},
["Invocation de déchiqueteur"] = {
265293,
},
["Invocation d’unité de mortiers nains"] = {
160178,
},
["Traité sur le minage en Draenor"] = {
160315,
},
["Compendium sur les herbes de Draenor"] = {
160319,
},
["Guide du dépeçage sur Draenor"] = {
160321,
},
["Guide de pêche en Draenor"] = {
160326,
},
["Introduction à la cuisine de Draenor"] = {
160360,
},
["Murmures démentiels"] = {
222046,
},
["Hache-bec mécanique"] = {
160403,
162209,
},
["Flammes instables"] = {
279899,
},
["Bottes fumantes"] = {
160688,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Festin de sang"] = {
160740,
173978,
},
["Alcool exceptionnel"] = {
160748,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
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
["Festin des flots"] = {
160914,
173979,
},
["Steak d’elekk consistant"] = {
160958,
},
["Jambon de Rochenoire"] = {
160962,
},
["Talbuk caramélisé à la poêle"] = {
160966,
},
["Potamodonte braisé"] = {
160968,
},
["Crêpes de rylak"] = {
160969,
},
["Saucisses de sabot-fourchu"] = {
160971,
},
["Scorpion à la vapeur"] = {
160973,
},
["Gobeuse grillée"] = {
160978,
},
["Daube d’esturgeon"] = {
160979,
},
["Croquettes de dormeur tacheté"] = {
160981,
},
["Calamars à la diable"] = {
160982,
},
["Chaudrée de furtifs"] = {
160983,
},
["Terre et mer de Talador"] = {
160984,
},
["Barbecue rochenoire"] = {
160986,
},
["Ragoût givré"] = {
160987,
},
["Surprise de dormeur"] = {
160989,
},
["Crêpes de calamar"] = {
160999,
},
["Chaudrée de Gorgrond"] = {
161000,
},
["Petit croissant-sabre"] = {
161131,
},
["Élixir de clarté"] = {
161135,
},
["Croissant-sabre"] = {
161225,
},
["Croissant-sabre énorme"] = {
161226,
},
["Petit furtif agnathe"] = {
161230,
},
["Petit esturgeon jaune aveugle"] = {
161231,
},
["Petit dormeur tacheté"] = {
161232,
},
["Petite ammonite de feu"] = {
161234,
},
["Petit scorpion de mer"] = {
161237,
},
["Petit grangousier des abysses"] = {
161241,
},
["Petit hoki des flots noirs"] = {
161261,
},
["Hoki des flots noirs"] = {
161266,
},
["Grangousier des abysses"] = {
161267,
},
["Scorpion de mer"] = {
161269,
},
["Ammonite de feu"] = {
161270,
},
["Esturgeon jaune aveugle"] = {
161272,
},
["Dormeur tacheté"] = {
161273,
},
["Furtif agnathe"] = {
161274,
},
["Hoki des flots noirs énorme"] = {
161275,
},
["Enorme grangousier des abysses"] = {
161276,
},
["Scorpion de mer énorme"] = {
161277,
},
["Ammonite de feu énorme"] = {
161279,
},
["Esturgeon jaune aveugle énorme"] = {
161281,
},
["Dormeur tacheté énorme"] = {
161283,
},
["Furtif agnathe énorme"] = {
161284,
},
["Fusil S.N.U.R.F."] = {
161398,
},
["On échange !"] = {
161399,
},
["Bling-o-tron 5000"] = {
161414,
162218,
},
["Tubercule de racine étoilée"] = {
161495,
},
["Paonneau royal"] = {
161643,
},
["Extracteur de gaz de goren"] = {
161775,
},
["Traité sur la calligraphie en Draenor"] = {
161789,
},
["Fournitures d’ingénieur"] = {
161836,
},
["Weapon Visual"] = {
377318,
},
["Guide : Désengagement"] = {
162116,
},
["Méca-sanglier de givre réaliste"] = {
162135,
162210,
},
["Méca-solaires cyber-génétiques"] = {
162195,
},
["Méca-solaires à vision nocturne"] = {
162196,
},
["Méca-solaires à plasma"] = {
162197,
},
["Méca-solaires tranchegarde"] = {
162198,
},
["Déchiqueteur de Déchiquefer"] = {
162199,
},
["Kit de planeur gobelin"] = {
162204,
},
["Plumerang de Findle"] = {
162205,
},
["Camoufleur 54"] = {
162207,
},
["Couteau gnome ultime"] = {
162208,
},
["Centrifugeuse spatiotemporelle"] = {
162216,
},
["Télépétoire"] = {
162217,
},
["Armure incendiaire"] = {
334456,
},
["Transmorphosé"] = {
162313,
},
["Grenade fumigène"] = {
162334,
},
["Convertir en ressources de fief"] = {
162367,
170888,
175836,
176549,
189386,
},
["Perle brillante"] = {
162402,
},
["Teinture transmorphique"] = {
162403,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Fétiche de Samedi"] = {
162495,
},
["Apprendre la spécialisation de fief : Cargaison de poissons"] = {
162527,
},
["Munitions incendiaires"] = {
264762,
265099,
},
["Élixir des ombres majeur"] = {
162565,
},
["Parchemin de téléportation de masse"] = {
162568,
164202,
164203,
},
["Pierre de combat d’entraînement de test"] = {
162784,
},
["Suite de Fers"] = {
162887,
},
["Suite de Lune"] = {
162889,
},
["Suite de Guerre"] = {
162890,
},
["Suite de Visions"] = {
162891,
},
["Propulseur d’urgence"] = {
162896,
},
["Parachute de secours"] = {
408304,
409838,
},
["Poussière enchantée"] = {
162906,
},
["Sablier ailé"] = {
162914,
},
["Crâne de guerre"] = {
162916,
},
["Ecusson de chevalier"] = {
162918,
},
["Bourse du marchand de sable"] = {
162920,
},
["Barre d’attache cauchemardesque"] = {
162979,
},
["Pierre de combat d’entraînement bestiale"] = {
162984,
},
["Cristallisation"] = {
453250,
},
["Méca-cavale de cauchemar"] = {
163024,
},
["Saccageur sinistre"] = {
163025,
},
["Flagellation"] = {
440334,
},
["Écaille de dragon noircie"] = {
163164,
},
["Écaille abyssale"] = {
163168,
},
["Écaille prismatique"] = {
163171,
},
["Écaille de dragon glaciale"] = {
163179,
},
["Chitine nérubienne"] = {
163186,
214492,
},
["Écaille de jormungar"] = {
163188,
},
["Cuir de sabot-fourchu épais"] = {
163190,
},
["Cuir imprégné de cristaux"] = {
163191,
},
["Gangrécailles"] = {
163193,
},
["Peau gangrenée"] = {
163195,
},
["Écailles de dragon du Néant"] = {
163202,
},
["Écailles de cobra"] = {
163203,
},
["Écailles du vent"] = {
163204,
},
["Prise de notes"] = {
314224,
},
["Prisme réfléchissant"] = {
163219,
170731,
},
["Carte de Sombrelune de Draenor"] = {
163294,
},
["Allumage du bûcher"] = {
163349,
},
["Ouvrir la porte"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Lentille de focalisation prismatique"] = {
163441,
170732,
},
["Bombe puante du Dr Chagrin"] = {
163522,
},
["Poussière scintillante"] = {
278917,
313483,
339517,
346438,
},
["Jouer de la harpe"] = {
346012,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage"] = {
163722,
},
["Item - Trinket Proc Summon Guardian"] = {
163727,
},
["Apprendre la spécialisation de fief : Pêche aux appâts"] = {
163738,
},
["Apprendre la spécialisation de fief : Troglodyte"] = {
163739,
},
["Morsure glacée"] = {
163759,
},
["Gardien recouvert de givre"] = {
163764,
},
["Jet de poisson"] = {
163769,
},
["Pansement"] = {
258650,
267467,
297415,
303713,
354656,
401534,
436889,
},
["C5"] = {
163879,
},
["Rayon luisant"] = {
163909,
},
["Pète-flammes QR58"] = {
163949,
},
["Roquette désintégrante G-14"] = {
164197,
},
["Rejeton terogriffe"] = {
164212,
},
["Embaucher Ka’la des Loups-de-Givre"] = {
164268,
},
["Embaucher Daleera Croc-de-Lune"] = {
164316,
},
["Créer un déguisement sargereï"] = {
164321,
},
["Communier avec Drek’Thar"] = {
164326,
},
["Déguisement de goren"] = {
172033,
175832,
},
["Déguisement sargereï"] = {
164352,
176567,
},
["Invocation de Vexin"] = {
164433,
},
["Griffes aiguisées"] = {
268517,
},
["Battement d’ailes"] = {
164862,
},
["Souffle volé"] = {
169291,
},
["Anneau d’épines"] = {
164987,
},
["Placer des effigies illusoires"] = {
165110,
},
["Costume de goren"] = {
165120,
},
["Breloque griffe-de-sang"] = {
165185,
},
["Communion avec Nobundo"] = {
165306,
},
["Invocation de Rexxar"] = {
460306,
},
["Égide arcanique"] = {
1234424,
1234425,
1234426,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Apprendre la spécialisation de fief : Gardes de la mine"] = {
165728,
},
["Rune de voracité infinie"] = {
165787,
},
["Badine à feu du maître de guerre"] = {
165804,
},
["Amélioration d’armure"] = {
225158,
225160,
225161,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Apprendre la spécialisation de fief : Chariots de mine"] = {
165930,
},
["Réparations d’objet"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Carte au trésor : vallée d’Ombrelune"] = {
170681,
},
["Carte au trésor : Gorgrond"] = {
170682,
},
["Carte au trésor : Talador"] = {
170683,
},
["Carte au trésor : flèches d’Arak"] = {
170684,
},
["Elekk en peluche"] = {
166071,
168849,
},
["Placement de balise"] = {
166074,
},
["Boucher"] = {
200554,
},
["Pierre de glace"] = {
166301,
},
["Rôdeur du Vide"] = {
408063,
},
["Apprendre la spécialisation de fief : Casseur de cailloux"] = {
166323,
},
["Voleur d’âme"] = {
166353,
},
["Emprunt de ressources"] = {
166355,
},
["Bâton magique cristal-de-feu"] = {
166356,
},
["Sang d’ogre"] = {
166357,
},
["Bâton de guerre à la lame gravée"] = {
166359,
},
["Tome d’ombre"] = {
166363,
},
["Cristal d’arme"] = {
166366,
},
["Cristal gravé"] = {
166430,
},
["Cristal volatil"] = {
166432,
},
["Tirer une carte"] = {
166550,
},
["Kit de polissage d’armure de redresseur de torts"] = {
166592,
},
["Invocation d’un sonneur"] = {
166717,
},
["Spectrificateur 12000"] = {
166806,
},
["Clé des menottes"] = {
167020,
},
["Brûler le corps d’un ancien"] = {
169216,
},
["Cendres d’A’kumbo"] = {
167253,
},
["Pétroglyphe de Loup-de-Givre sur obsidienne"] = {
167262,
},
["Bourgeonnement de bienfaits de Ba’ruun"] = {
167268,
},
["Murmures de Rai’Vosh"] = {
167273,
},
["Esprit de Shinri"] = {
174004,
},
["Homstrokomancie"] = {
167326,
},
["Morsure de croc-du-vent"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Minuscule étoile de Fer"] = {
167362,
},
["Jeune pousse automnale"] = {
167389,
},
["Jeune pousse forestière"] = {
167390,
},
["Jeune pousse algale"] = {
167392,
},
["Jeune pousse de belladone"] = {
167394,
},
["Jeune pousse insolente"] = {
167395,
},
["Jeune pousse solaire"] = {
167397,
},
["Imitation d’arbre"] = {
167399,
},
["Invocation d’une silhouette ténébreuse"] = {
167449,
},
["Piège de Fer"] = {
180609,
},
["Chevreau spectral"] = {
167731,
},
["Infusion d’âme"] = {
345806,
345807,
},
["Hypnotiser la créature"] = {
167839,
},
["Plainte de Marmon"] = {
167865,
},
["Ame brisée"] = {
218886,
},
["Recherche : encre du lieur de guerre"] = {
167948,
},
["Courroux de la nature"] = {
423862,
},
["Excavation"] = {
455799,
},
["Assemblage délicat de Didi"] = {
168121,
169078,
},
["Sélection de niveau"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Augmentation de niveau"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Fusée à guidage thermique XD-57 « Dans le mille »"] = {
168207,
378089,
},
["Rayon discombobulateur préservé"] = {
168224,
},
["Invocation d’une machine volante de poche jetable"] = {
168232,
170407,
},
["Soufflet élémentaire"] = {
184919,
},
["Fabrication d’un bijou"] = {
168339,
},
["Système de déplacement personnel « Terreur-du-ciel »"] = {
168343,
},
["Micro-réacteur dorsal GG-117"] = {
168362,
378090,
},
["Poisson pêché"] = {
1239108,
},
["Robot coq"] = {
168407,
},
["Sergent"] = {
432486,
},
["Seigneur de guerre"] = {
278752,
},
["Appât à aiguillonneur épine-glaciale"] = {
168448,
},
["Tourelles défensives"] = {
168551,
},
["Servo-gantelet pneumatique"] = {
168555,
168653,
},
["Embaucher Ulna Renard"] = {
168643,
},
["Embaucher Bruma Vitepierre"] = {
168645,
},
["Baguette à bulles"] = {
168657,
},
["Petit de foule-prairie"] = {
168668,
},
["Création d’arme"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Création de bijou"] = {
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["Création de collier"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
400690,
421772,
},
["Création d’anneau"] = {
168681,
168704,
168717,
168730,
168743,
168756,
181730,
400686,
421773,
},
["Création de cuirasse"] = {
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
},
["Friandise de Roubie"] = {
168697,
},
["Cachet de Poigne de la mort"] = {
168793,
},
["Tome de Transfert"] = {
168795,
},
["Livre de forme de vol"] = {
168796,
},
["Parchemin de Toucher fatal"] = {
168797,
},
["Recueil du voleur à la tire"] = {
168798,
},
["Tablette de Loup fantôme"] = {
168799,
},
["Grimoire de Conversion des démons"] = {
168800,
},
["Manuel de Bond héroïque"] = {
168801,
},
["Le Libram du geôlier"] = {
168802,
},
["Codex d’ascension"] = {
168803,
},
["Étoffe de trame-sort"] = {
168835,
},
["Broderie en trame-sort"] = {
168836,
168864,
},
["Mantelet en trame-sort"] = {
168837,
},
["Capuche en trame-sort"] = {
168838,
},
["Jambières en trame-sort"] = {
168839,
},
["Gants en trame-sort"] = {
168840,
},
["Robe en trame-sort"] = {
168841,
},
["Brassards en trame-sort"] = {
168842,
},
["Mules en trame-sort"] = {
168843,
},
["Ceinture en trame-sort"] = {
168844,
},
["Cape puissante en trame-sort"] = {
168845,
},
["Cape agile en trame-sort"] = {
168846,
},
["Cape brillante en trame-sort"] = {
168847,
},
["Sac en trame-sort"] = {
168848,
},
["Tapis rampant"] = {
168850,
169952,
},
["Tapis volant miniature"] = {
168851,
},
["Capuche somptueuse"] = {
168852,
},
["Robe somptueuse"] = {
168853,
},
["Jambières somptueuses"] = {
168854,
},
["Essence de trame-sort"] = {
168855,
},
["Appât à griffe carapalune"] = {
168868,
},
["Bolas explosives"] = {
321295,
},
["Bébé phoque"] = {
168977,
},
["Prototype de Bécane de mekgénieur"] = {
169029,
},
["Prototype de Mécabécane"] = {
169037,
},
["Pignon autobloquant de Grasmaillon"] = {
169076,
},
["Pièces de gyro-ressort"] = {
169080,
},
["Éclat lumineux"] = {
169091,
},
["Cristal temporel"] = {
169092,
},
["Fontaine de vie"] = {
279875,
},
["Jeune guettemort"] = {
169220,
},
["Drapeau de bottes de Tanaan"] = {
169254,
},
["Drapeau d’anneau de Tanaan"] = {
169255,
},
["Drapeau de mains de Tanaan"] = {
169256,
},
["Drapeau de poignets de Tanaan"] = {
169257,
},
["Récupération d’armure"] = {
169335,
},
["Toucher fatal"] = {
337296,
},
["Sérénade de fleur-de-chant pure"] = {
169356,
},
["Pierre de sang"] = {
207757,
209984,
1218128,
},
["REUSE"] = {
256010,
},
["Piège de Fer amélioré"] = {
180610,
},
["Piège de Fer mortel"] = {
180606,
},
["Missive de la Légion ardente"] = {
169464,
},
["Fusées d’appoint gobelines"] = {
169489,
},
["Imprégner l’étoffe"] = {
169508,
170566,
},
["Perturber l’enchantement de givre"] = {
169515,
},
["Microdéfenseur draeneï"] = {
169666,
},
["Elekk entier cuit à la cocotte"] = {
169692,
},
["Corgi du magma"] = {
169695,
},
["Steak d’elekk mariné"] = {
169697,
},
["Entrecôte d’elekk relevée"] = {
169701,
},
["Déverrouillage de coffre de fournitures de l’Alliance"] = {
169760,
},
["Déverrouillage de coffre de fournitures de la Horde"] = {
169761,
},
["Forge de Draenor"] = {
169923,
},
["Couture de Draenor"] = {
169924,
},
["Travail du cuir de Draenor"] = {
169925,
},
["Joaillerie de Draenor"] = {
169926,
},
["Perturbation temporelle - Cible d’enchantement"] = {
169973,
},
["Fragment élémentaire"] = {
170221,
},
["Lardon"] = {
170267,
},
["Hainetincelle le Minuscule"] = {
170268,
},
["Rejeton du Néant, rejeton de Rejeton du Néant"] = {
170269,
},
["Ikky"] = {
170270,
},
["Frai céleste"] = {
170271,
},
["Pissenlit terrifiant"] = {
170272,
},
["Hydralon"] = {
170273,
},
["Louveteau fantôme loup-de-givre"] = {
170274,
},
["Œil d’observation"] = {
170275,
},
["Ame de la forge"] = {
170276,
177169,
},
["Fils de Sethe"] = {
170277,
},
["Serviteur de Demidos"] = {
170278,
},
["Terreur des flaques"] = {
170279,
},
["Mange-minerai"] = {
170280,
},
["Louveteau de givre"] = {
170281,
},
["Broyeur de pierres"] = {
170282,
},
["Jeune garde-voile"] = {
170283,
},
["Chasseur de fruits"] = {
170285,
},
["Guêpe d’os"] = {
170286,
},
["Jeune potamodonte albinos"] = {
170287,
},
["Scorpide mécanique"] = {
170288,
176732,
},
["Aile-tempête"] = {
170289,
},
["Aile-de-feu"] = {
170291,
},
["Ciel Bo"] = {
170292,
},
["Déplacé"] = {
170295,
170298,
},
["Créer une boîte à boum"] = {
170296,
},
["Chien du magma"] = {
170347,
},
["Adaptation rapide"] = {
170397,
182073,
},
["Boîte à musique de Kowalski"] = {
170398,
},
["Potion de soins d’A’shran"] = {
170403,
},
["Coursier à fusée personnel"] = {
170406,
},
["Semblance d’Arbrassassin"] = {
170425,
},
["Créer un éclat lumineux"] = {
170440,
},
["Créer un cristal temporel"] = {
170443,
},
["Flûte à bec de LeBlanc"] = {
170453,
178408,
},
["Combiner des runes élémentaires"] = {
170470,
},
["Cravache d’équitation rapide"] = {
170495,
},
["Fines lunettes à rayons X"] = {
170522,
},
["Potion tourbillonnante d’A’shran"] = {
170530,
},
["Sérum miraculeux de Krixel"] = {
170554,
},
["Fusée de Penny"] = {
170555,
},
["Fusée de détresse"] = {
226748,
285052,
},
["Invocation de maître : péons/bûcherons"] = {
170612,
},
["Gloire des Sire-Tonnerre"] = {
170627,
},
["Gloire aux Ombrelunes"] = {
170628,
},
["Gloire des Rochenoires"] = {
170629,
},
["Gloire des Chanteguerres"] = {
170630,
},
["Gloire aux Loups-de-Givre"] = {
170631,
},
["Division"] = {
170648,
},
["Recristalliseur de taladite"] = {
170701,
173016,
},
["Amplificateur de taladite"] = {
170702,
},
["Bague luminescente en fer"] = {
170704,
},
["Bague changeante en fer"] = {
170705,
},
["Bague murmurante en fer"] = {
170706,
},
["Sautoir luminescent en fer"] = {
170707,
},
["Sautoir changeant en fer"] = {
170708,
},
["Sautoir murmurant en fer"] = {
170709,
},
["Bague luminescente en rochenoire"] = {
170710,
},
["Bague changeante en rochenoire"] = {
170711,
},
["Bague murmurante en rochenoire"] = {
170712,
},
["Anneau luminescent en taladite"] = {
170713,
},
["Anneau changeant en taladite"] = {
170714,
},
["Anneau murmurant en taladite"] = {
170715,
},
["Pendentif luminescent en taladite"] = {
170716,
},
["Pendentif changeant en taladite"] = {
170717,
},
["Pendentif murmurant en taladite"] = {
170718,
},
["Taladite de coup critique"] = {
170719,
},
["Taladite de hâte"] = {
170720,
},
["Taladite de maîtrise"] = {
170721,
},
["Taladite de polyvalence"] = {
170723,
},
["Taladite d’Endurance"] = {
170724,
},
["Taladite de coup critique supérieure"] = {
170725,
},
["Taladite de hâte supérieure"] = {
170726,
},
["Taladite de maîtrise supérieure"] = {
170727,
},
["Taladite de polyvalence supérieure"] = {
170729,
},
["Taladite d’Endurance supérieure"] = {
170730,
},
["Déguisement de rampante de magma"] = {
170755,
},
["Démarrer une conversation"] = {
262222,
262258,
},
["Syd le calmar"] = {
170774,
},
["Anneau des promesses brisées"] = {
170788,
},
["Paranoïa de Zorkra"] = {
170830,
},
["Souffle de Talador"] = {
170833,
},
["Illusion de rampante de magma"] = {
170839,
},
["Ailes flamboyantes"] = {
170869,
},
["Ardenduit"] = {
170876,
},
["Ligne de pêche porte-bonheur de Freux"] = {
170886,
},
["Pierre de sorcier ango’rosh"] = {
170895,
},
["Nourriture et boissons"] = {
192002,
195472,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
470480,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Délicieux repas de Talador"] = {
170908,
},
["Emballage complet"] = {
170932,
},
["Venin de Talador"] = {
170935,
},
["Lolo sabron"] = {
170937,
},
["Piocher"] = {
170978,
},
["Feu d’artifice serpentin"] = {
171074,
171083,
},
["Globe d’eau"] = {
225183,
},
["Oisillon inséparable"] = {
171118,
},
["Luge en bois rouge"] = {
171164,
192060,
},
["Pétard à Groopy"] = {
171182,
},
["Ecorchage"] = {
171204,
},
["Bouquet printanier mystique"] = {
171222,
},
["Parchemin du conteur"] = {
171234,
},
["Parchemin d’invisibilité"] = {
171245,
},
["Parchemin de Portail de ville"] = {
171247,
259731,
278212,
},
["Parchemin de Protection"] = {
171249,
},
["Parchemin de Vitesse"] = {
171250,
},
["Pierre de foyer de fief"] = {
171253,
},
["Casque de périple"] = {
171260,
},
["Robe de périple"] = {
171261,
},
["Sarouel de périple"] = {
171262,
},
["Heaume de voyage"] = {
171263,
},
["Tunique de voyage"] = {
171264,
},
["Jambières de voyage"] = {
171265,
},
["Kit de rénovation de cuir"] = {
171266,
173362,
},
["Cape brunie puissante"] = {
171267,
},
["Cape brunie agile"] = {
171268,
},
["Cape brunie brillante"] = {
171269,
},
["Garde-épaules souples"] = {
171270,
},
["Heaume souple"] = {
171271,
},
["Jambières souples"] = {
171272,
},
["Gants souples"] = {
171273,
},
["Gilet souple"] = {
171274,
},
["Brassards souples"] = {
171275,
},
["Bottes souples"] = {
171276,
},
["Sangle souple"] = {
171277,
},
["Garde-épaules de randonnée"] = {
171278,
},
["Heaume de randonnée"] = {
171279,
},
["Jambières de randonnée"] = {
171280,
},
["Gants de randonnée"] = {
171281,
},
["Tunique de randonnée"] = {
171282,
},
["Brassards de randonnée"] = {
171283,
},
["Bottes de randonnée"] = {
171284,
},
["Ceinture de randonnée"] = {
171285,
},
["Essence brunie"] = {
171286,
},
["Sac en cuir bruni"] = {
171288,
},
["Sac de mineur bruni"] = {
171289,
},
["Sac de calligraphie bruni"] = {
171290,
},
["Harnais de monte"] = {
171291,
},
["Voie en fusion"] = {
171352,
},
["Œuf peint"] = {
171361,
171363,
171376,
},
["Prison arcanique"] = {
171366,
},
["Bombe-de-butin"] = {
171439,
},
["Gronnlin trotte-sang"] = {
171436,
},
["Costume « alchimiste fou »"] = {
171470,
},
["Costume « starlette »"] = {
171479,
},
["Poulet des fourrés"] = {
171500,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Pierre de combat d’entraînement aquatique"] = {
171515,
},
["Pierre de combat d’entraînement de draconiens"] = {
171516,
},
["Pierre de combat d’entraînement humanoïde"] = {
171517,
},
["Pierre de combat d’entraînement aérienne"] = {
171518,
},
["Pierre de combat d’entraînement de Mort-vivant"] = {
171519,
},
["Pierre de combat d’entraînement de bestiole"] = {
171520,
},
["Pierre de combat d’entraînement magique"] = {
171521,
},
["Pierre de combat d’entraînement élémentaire"] = {
171522,
},
["Pierre de combat d’entraînement mécanique"] = {
171523,
},
["Pierre de combat d’entraînement sans défaut"] = {
171525,
},
["Feu de joie douillet"] = {
171549,
},
["Rampebraise flamboyant"] = {
171552,
},
["Défenseur brûlant"] = {
171554,
},
["Esprit de la vengeance"] = {
171567,
},
["Piège à clous à ressort"] = {
171571,
},
["Esprit du chagrin"] = {
171573,
},
["Esprit de la paix"] = {
171574,
},
["Esprit de l’anxiété"] = {
171575,
},
["Démontage rapide"] = {
171604,
},
["Rayon d’amour"] = {
171607,
},
["Feu d’artifice ravissant"] = {
171615,
},
["Foule-falaise peau-fripée"] = {
171616,
},
["Sabot-glacé apprivoisé"] = {
171617,
},
["Ancien peau-de-cuir"] = {
171618,
},
["Sabot-glacé de la toundra"] = {
171619,
},
["Étalon sabot-de-sang"] = {
171620,
},
["Destructeur sabot-de-fer"] = {
171621,
},
["Foule-prairie tacheté"] = {
171622,
},
["Foule-prairie apprivoisé"] = {
171623,
},
["Brocheperle sombrepoil"] = {
171624,
},
["Rochecuir poussiéreux"] = {
171625,
},
["Défense-de-fer cuirassé"] = {
171626,
},
["Sanglier de guerre en noiracier"] = {
171627,
},
["Sanglier de guerre brochepierre"] = {
171628,
},
["Huregivre cuirassé"] = {
171629,
},
["Tranchedos cuirassé"] = {
171630,
},
["Sanglier de guerre des plaines givrées"] = {
171632,
},
["Broche-tripes sauvage"] = {
171633,
},
["Tranchedos domestiqué"] = {
171634,
},
["Groin-froid géant"] = {
171635,
},
["Grand grisebroche"] = {
171636,
},
["Brochepierre apprivoisé"] = {
171637,
},
["Bourbefleuve apprivoisé"] = {
171638,
},
["Heaume fumant"] = {
171691,
},
["Cuirasse fumante"] = {
171692,
},
["Grèves fumantes"] = {
171693,
},
["Bardiche en forgeacier"] = {
171694,
},
["Sabre en forgeacier"] = {
171695,
},
["Dague en forgeacier"] = {
171696,
},
["Marteau en forgeacier"] = {
171697,
},
["Bouclier en forgeacier"] = {
171698,
},
["Broyeur de véracier"] = {
171699,
173347,
},
["Espauliers en véracier"] = {
171700,
},
["Heaume en véracier"] = {
171701,
},
["Grèves en véracier"] = {
171702,
},
["Gantelets en véracier"] = {
171703,
},
["Cuirasse en véracier"] = {
171704,
},
["Garde-bras en véracier"] = {
171705,
},
["Bottes en véracier"] = {
171706,
},
["Sangle en véracier"] = {
171707,
},
["Essence de véracier"] = {
171708,
},
["Essence de forgeacier"] = {
171710,
},
["Baguette de neutralisation"] = {
171722,
},
["Baguette de vol de mana"] = {
171723,
},
["Baguette de bouclier de foudre"] = {
171725,
},
["Appât harponneur de Nat"] = {
171740,
},
["Rituel du Vide"] = {
318286,
318479,
318480,
1227314,
},
["Elémenbière brun"] = {
171758,
},
["Grille-saucisses à vapeur"] = {
171760,
},
["Bannière de la fête des Brasseurs"] = {
171761,
},
["Lecture"] = {
172694,
303993,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Canon de Blixthraz"] = {
171772,
},
["Coussin de salon ananas"] = {
171775,
},
["Coussin de salon vert duveteux"] = {
171776,
},
["Coussin de salon zhévra"] = {
171779,
},
["Coussin de salon safari"] = {
171780,
},
["Commande du Cogn’Baff déchiqueteur"] = {
171782,
},
["Positive attitude"] = {
171804,
},
["Potamodonte saphir"] = {
171824,
},
["Bourbefleuve poil-moussu"] = {
171825,
},
["Potamodonte dos-de-boue"] = {
171826,
},
["Infernal des Flammes infernales"] = {
171827,
},
["Faucon des flèches solaire"] = {
171828,
},
["Destrier crin-d’ombre"] = {
171829,
},
["Trotte-brise rapide"] = {
171830,
},
["Pelargent apprivoisé"] = {
171831,
},
["Étalon trotte-brise"] = {
171832,
},
["Broutépine pâle"] = {
171833,
},
["Bélier de guerre vicieux"] = {
171834,
},
["Raptor de guerre vicieux"] = {
171835,
},
["Garn gueule-d’acier"] = {
171836,
},
["Morne-croc chanteguerre"] = {
171837,
},
["Loup de givre cuirassé"] = {
171838,
},
["Loup de guerre flanc-de-fer"] = {
171839,
},
["Infernal flamme-froide"] = {
171840,
},
["Grogneur apprivoisé"] = {
171841,
},
["Loup-de-givre rapide"] = {
171842,
},
["Loup redoutable anthracite"] = {
171843,
},
["Loup redoutable crin-de-poussière"] = {
171844,
},
["Mort-sur-roues de seigneur de guerre"] = {
171845,
},
["Motolame de champion"] = {
171846,
},
["Destrier cendrecrin"] = {
171847,
},
["Yéti de guerre du prétendant"] = {
171848,
},
["Gronnlin peau-solaire"] = {
171849,
},
["Rôdeur de Llothien"] = {
171850,
},
["Garn nocthurle"] = {
171851,
},
["Le soleil"] = {
171891,
},
["Birman maudit"] = {
171912,
},
["Matois le Disparu"] = {
171915,
},
["Costume de « Yipp-Saron »"] = {
171930,
},
["Apprentissage de plans"] = {
171936,
},
["Finalisation des bâtiments"] = {
171942,
},
["Costume exquis : « le roi-liche »"] = {
171958,
},
["Costume de gelée"] = {
172004,
},
["Costume de goule"] = {
172006,
},
["Costume d’abomination"] = {
172009,
},
["Costume de geist"] = {
172017,
},
["Venin de piquedard"] = {
172023,
},
["Costume d’araignée"] = {
172022,
},
["Rose épanouie"] = {
172027,
},
["Fantôme violet"] = {
172047,
},
["Soleil de Santos"] = {
172049,
},
["Démon nocturne"] = {
172052,
},
["Chouette blanche"] = {
172053,
},
["Explosion d’espingole"] = {
172074,
},
["Pioche de mineur du péon"] = {
172100,
},
["Activer Ziri’ak"] = {
172102,
},
["Poigne légère de Tripétale"] = {
172107,
},
["Éclats de Vide"] = {
176875,
},
["Œil d’Anzu"] = {
172318,
172665,
},
["Vents furieux"] = {
184920,
},
["Sérum anti-venin des flots noirs"] = {
172368,
172541,
},
["Huile d’ammonite de feu"] = {
172376,
172542,
},
["Recueil : Disparition"] = {
172399,
},
["Imprégnation du Vide"] = {
220335,
},
["Poser la tente"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Œuf de wyrm de givre"] = {
172445,
},
["Ancien gardien de nid"] = {
172632,
},
["Parchemin de requinquage"] = {
172548,
},
["Infestation subversive"] = {
172609,
},
["Baguette de mort"] = {
172641,
},
["Magnétite d’archéologue de Draenor"] = {
172644,
},
["Carte d’archéologue de Draenor"] = {
172645,
},
["Tranchant dentelé"] = {
344311,
},
["Réflectogivrefeu"] = {
172693,
},
["Requin terrestre"] = {
172695,
},
["Pépé"] = {
181943,
242014,
},
["Allumer le feu de joie"] = {
172809,
},
["Relique de Rukhmar"] = {
172929,
},
["Engeance de la Lanticore"] = {
172998,
},
["Tempête de givre"] = {
173120,
363535,
364544,
},
["AAARH"] = {
173125,
},
["Tremblements grondants"] = {
278709,
},
["Kill Credit to Player Only"] = {
345526,
},
["Bouclier protectronique"] = {
173260,
173309,
},
["Zap !"] = {
456414,
},
["Fusée méca-explosive"] = {
173266,
173308,
},
["Cherche-cœur d’Hemet"] = {
173287,
173289,
},
["Marque de l’Orbite-Sanglante"] = {
173323,
},
["Ajustement de plaques en véracier"] = {
173353,
173355,
},
["Bombe de glace"] = {
173357,
214584,
},
["Ogre effrayant"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Petit ballon"] = {
173416,
},
["Sésame !"] = {
173490,
},
["Insigne du commandant de la garde Branson"] = {
173520,
},
["Spore de Zangar"] = {
173532,
},
["Spore cramoisie"] = {
173542,
},
["Spore umbretourbe"] = {
173543,
},
["Spore aquatique"] = {
173544,
},
["Spore brillante"] = {
173547,
},
["Etendard de bataille effroyable"] = {
173703,
175087,
},
["Illusion : Agilité"] = {
173716,
},
["Illusion : Maître de guerre"] = {
173717,
},
["Illusion : Berserker"] = {
173718,
},
["Illusion : Puissance des sorts supérieure"] = {
173719,
},
["Illusion : Croisé"] = {
173720,
},
["Illusion : Force élémentaire"] = {
173721,
},
["Illusion : Exécutrice"] = {
173722,
217253,
},
["Illusion : Arme flamboyante"] = {
173723,
},
["Illusion : Caché"] = {
173724,
},
["Illusion : Glissement de terrain"] = {
173725,
},
["Illusion : Vol de vie"] = {
173726,
},
["Illusion : Mangouste"] = {
173727,
217255,
},
["Illusion : Empoisonné"] = {
173728,
217768,
},
["Illusion : Torrent de puissance"] = {
173729,
217263,
},
["Illusion : Éruption de sort"] = {
173730,
},
["Illusion : Frappe"] = {
173731,
},
["Illusion : Impie"] = {
173732,
},
["Activer"] = {
352830,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["Fût de poison"] = {
173793,
},
["FRAPPE DE ROLKOR"] = {
173835,
},
["Livre des plans de fief"] = {
173838,
},
["Lame-Ardente"] = {
189363,
},
["Pétrification de bestiole"] = {
173893,
},
["Esprit de Bashiok"] = {
173895,
},
["Kit de brassage ogre"] = {
173910,
},
["Fracalupagus"] = {
173914,
},
["Costume de pirate de la Horde de Fer"] = {
173956,
},
["Appel de la mère des loups"] = {
173982,
},
["Éclat de Vide"] = {
174014,
},
["Potion de vision de blafard"] = {
174018,
},
["Trahison retentissante"] = {
174021,
},
["Offrande à la Mère corbeau"] = {
174031,
},
["Invocation de grogneur en dressage"] = {
174216,
},
["Invocation de sabot-glacé en dressage"] = {
174218,
},
["Invocation de foule-prairie en dressage"] = {
174219,
},
["Invocation de bourbefleuve en dressage"] = {
174220,
},
["Invocation de brochepierre en dressage"] = {
174221,
},
["Invocation de pelargent en dressage"] = {
174222,
},
["Former à nouveau le sujet"] = {
174254,
},
["Tir fatal"] = {
272935,
},
["Combiner un module de cristal arcanique"] = {
174418,
},
["Suprême de vers"] = {
174471,
},
["Combiner un module de contrôle des enchères"] = {
174513,
},
["Assembler un module de langage universel"] = {
174515,
},
["Assembler un module de refroidissement extrême"] = {
174521,
},
["Assembler un module de puissance cyclique"] = {
174522,
},
["Trop bien !"] = {
174524,
},
["Teigne"] = {
174528,
},
["Frai de poisson"] = {
174551,
},
["Réveiller le commerçant"] = {
174569,
},
["Cor perdu de Nesingwary"] = {
174650,
},
["Parchemin d’invocation de Yu’lon, le Serpent de jade"] = {
174662,
},
["Chili de la Légion"] = {
174707,
},
["Cor d’avertissement"] = {
174760,
},
["Apprentissage de la danse"] = {
174828,
},
["Pro de Hearthstone"] = {
174829,
},
["Merci !"] = {
174841,
},
["Piranha sauvage cru"] = {
174862,
},
["Augmentation de la puissance !"] = {
174914,
},
["Illusion : Drain de sang"] = {
174979,
217262,
},
["Test Flask"] = {
175021,
},
["Reprendre"] = {
303591,
},
["Illusion : Esprit de jade"] = {
175070,
217266,
},
["Illusion : Arme de givre"] = {
175071,
217448,
},
["Illusion : Langue de feu"] = {
175072,
217447,
},
["Illusion : Furie-des-vents"] = {
175074,
217450,
},
["Illusion : Viveterre"] = {
175076,
217446,
},
["Illusion : Croque-roc"] = {
175078,
217449,
},
["Illusion : Guérison"] = {
175085,
217264,
},
["Illusion : Mélodie de la rivière"] = {
175086,
},
["Illusion : Flammes de Ragnaros"] = {
217451,
},
["Festin sauvage"] = {
175215,
},
["Charme de Nat"] = {
175369,
},
["Accroissement robuste"] = {
175439,
},
["Hyper-amélioration"] = {
175456,
},
["Amélioration de concentration"] = {
175457,
},
["Carte de Hearthstone dédicacée"] = {
175513,
},
["Ascension à Flèchelame"] = {
175604,
},
["Ascension à Karabor"] = {
175608,
},
["Valeur du Conseil"] = {
175623,
},
["Griffe des parias"] = {
175630,
},
["Crâne moqueur"] = {
175632,
},
["Etendard de bataille inspirant"] = {
175637,
176300,
},
["Drake émeraude"] = {
175700,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Item - 6.0 Reputation - Sha’tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["La chevauchée fantastique de monsieur Pince-moi."] = {
175754,
},
["Tic-tac"] = {
175759,
},
["Idole arakkoa"] = {
175761,
},
["Notes de cartographe de Draenor"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Ailes des parias"] = {
175771,
},
["Heurt colossal"] = {
225132,
},
["Potion de rapidité draenique"] = {
175790,
},
["Potion de vive action draenique"] = {
175817,
},
["Rage à l’état brut"] = {
175821,
},
["Marche sur l’eau draenique"] = {
175841,
},
["Vol de sang"] = {
175877,
},
["Secrets d’alchimiste de Draenor"] = {
175880,
},
["Acquisition de carte au trésor : Givrefeu"] = {
175887,
},
["Acquisition de carte au trésor : vallée d’Ombrelune"] = {
175894,
},
["Acquisition de carte au trésor : Gorgrond"] = {
175895,
},
["Acquisition de carte au trésor : Talador"] = {
175896,
},
["Acquisition de carte au trésor : flèches d’Arakk"] = {
175897,
},
["Acquisition de carte au trésor : Nagrand"] = {
175898,
},
["Sifflet de capitaine"] = {
175914,
},
["Crocs venimeux"] = {
274590,
},
["Livre de la renaissance"] = {
176021,
},
["Café de mineur"] = {
176049,
},
["Cuvée spéciale de Grob"] = {
176057,
},
["Secrets de couturier de Draenor"] = {
176058,
},
["Manie déchaînée"] = {
176059,
},
["Pioche de mineur préservée"] = {
176061,
},
["Spores sinistres"] = {
176064,
},
["Secrets de joaillier de Draenor"] = {
176087,
},
["Secrets de travailleur du cuir de Draenor"] = {
176089,
},
["Secrets de forgeron de Draenor"] = {
176090,
},
["Potion d’Agilité draenique de bastonneur"] = {
176107,
},
["Potion d’Intelligence draenique de bastonneur"] = {
176108,
},
["Potion de Force draenique de bastonneur"] = {
176109,
},
["Tonique de soins de bastonneur"] = {
176114,
230038,
},
["Paonneau de la Flore éternelle"] = {
176137,
},
["Compagnon de sentinelle"] = {
176140,
},
["Murmures de démence"] = {
176151,
},
["Invocation d’implorateur du Vide"] = {
176166,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Esprit héroïque de Gamon"] = {
176179,
},
["Duplication de Milhouse"] = {
176180,
},
["Tonneau mystère"] = {
176212,
},
["Plume d’Aviana"] = {
176282,
},
["Panneau d’avertissement de Lilian"] = {
176310,
},
["A en possession l’élixir Caboche-brumeuse"] = {
176372,
},
["Consommation de cuvée Caboche-brumeuse"] = {
176378,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Célèbre lustreur de Moroes"] = {
176438,
},
["Lancer de pomme"] = {
176457,
},
["Persévérance absurde de Kyb"] = {
176460,
},
["Combiner"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
1276358,
},
["Assaut écrasant"] = {
278751,
},
["Toucher des Naaru"] = {
176594,
},
["Totem fureur-de-feu"] = {
176595,
},
["Crâne rigolo"] = {
176665,
},
["Totem à chatouilles"] = {
176669,
},
["Œil démoniaque"] = {
211911,
},
["Inhalation d’âme"] = {
176681,
},
["Invocation du cristal de défense de Shattrath"] = {
176706,
},
["Tourbillon noir"] = {
176750,
},
["Rouleur de « bûches » goren"] = {
176759,
},
["Lance étoile de Fer"] = {
176762,
},
["Rappel risqué"] = {
176766,
},
["Sauve-âme"] = {
176785,
},
["Terreur de tendeur"] = {
176873,
},
["Vision du cyclope"] = {
176876,
},
["Ba-Boum"] = {
176878,
},
["Soins caustiques"] = {
176879,
},
["Emblème turbulent"] = {
176881,
},
["Cristal de focalisation turbulent"] = {
176882,
},
["Fiole de toxine turbulente"] = {
176883,
},
["Relique de mendiant turbulente"] = {
176884,
},
["Sceau de défi turbulent"] = {
176885,
},
["Lettre virulente de la fête des Brasseurs"] = {
176887,
},
["Plateau de jeu Hearthstone"] = {
176888,
},
["Carte dorée de Hearthstone : Seigneur Jaraxxus"] = {
176889,
},
["Main gagnante"] = {
176890,
},
["Invocation de pointe"] = {
176893,
},
["Journal de Farondis"] = {
176894,
},
["Drapeau de victoire du seigneur de guerre"] = {
176897,
},
["Gnomulation"] = {
176898,
},
["Bannière du gladiateur"] = {
176899,
176900,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bombe à paillettes ultra collantes"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Poing-de-Fer"] = {
176948,
},
["Rangari Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artificier Romuul"] = {
176952,
},
["Redresseuse de torts Onaala"] = {
176953,
},
["Artificier Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Lunombre"] = {
176956,
},
["Daleera Croc-de-Lune"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Amiral Taylor"] = {
176960,
},
["Défenseur Illona"] = {
176961,
},
["Boulette"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archimage Vargoth"] = {
176965,
},
["Phylarque le Verpérenne"] = {
176966,
},
["Aknor Porte-Acier"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blouk"] = {
176970,
},
["Milhouse Tempête-de-Mana"] = {
176971,
},
["Lantresor de la Lame"] = {
176972,
},
["Crin-d’or"] = {
176973,
},
["Abu’gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Cronan"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzee Sifflepince"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Prêtre de la serre Ishaal"] = {
176988,
},
["Ziri’ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Robot-bonheur 8000"] = {
176992,
},
["Lieuse d’âme Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Corbeau"] = {
176998,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Fourbidubas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Combattant d’arène Vaandaam"] = {
177005,
},
["Esprit de Xuk le Décharné"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clerc Maluuf"] = {
177008,
},
["Karg Fureur-Sanglante"] = {
177009,
},
["Professeur Gangreboum"] = {
177010,
},
["Cherchelaube Rukaryx"] = {
177011,
},
["Gloussos"] = {
177012,
},
["Redresseur de torts Heluun"] = {
177013,
},
["Forestier-sombre Velonara"] = {
177014,
},
["Hulda Lame-de-l’Ombre"] = {
177015,
},
["Magistère Krelas"] = {
177017,
},
["Magistrice Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Maître-lame Na’shra"] = {
177021,
},
["Traqueur de gronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka’la"] = {
177025,
},
["Olin Peau-de-Sienne"] = {
177027,
},
["Chasseur des ombres Rala"] = {
177028,
},
["Kaz la Hurleuse"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Brillaube"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Secrets d’enchanteur de Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secrets de calligraphe de Draenor"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Secrets d’ingénieur de Draenor"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Haut-fourneau"] = {
188252,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Remède sauvage"] = {
177154,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Technique de combat à l’épée"] = {
177189,
},
["Morketh Hurlame"] = {
177190,
},
["Miall"] = {
177191,
},
["Médaillon du défenseur sha’tari"] = {
177192,
},
["Voie du Vide"] = {
177206,
},
["Camouflage botani"] = {
177207,
},
["Chimérion albinos"] = {
177212,
},
["Voie de la flamme"] = {
177214,
},
["Jeune kaliri"] = {
177215,
},
["Vache pygmée"] = {
177216,
},
["Pince-bec"] = {
177217,
},
["Jeune talbuk"] = {
177218,
},
["Petit-Sabot"] = {
177219,
},
["Zéphyr espiègle"] = {
177221,
},
["Givrelet joueur"] = {
177222,
},
["Civelle foudrondule"] = {
177223,
},
["Pierrelet rieur"] = {
177224,
},
["Flamme rieuse"] = {
177225,
},
["Bourgeon brousse-chardon"] = {
177226,
},
["Kaliri feu-solaire"] = {
177227,
},
["Scorpide dard-de-mort"] = {
177228,
},
["Craqueteur carasable"] = {
177229,
},
["Brandon"] = {
177230,
},
["Faux cogne-poings"] = {
177231,
},
["Argi"] = {
177232,
},
["Trompette"] = {
177233,
},
["Grommie"] = {
177234,
},
["Chevreau combesabot"] = {
177235,
},
["Jeune araignée brûletoile"] = {
177236,
},
["Clampant nacrétoile"] = {
177237,
},
["Serpent d’os"] = {
177238,
},
["Poulpirate"] = {
177239,
},
["Petit octopode"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitaine Cézigue"] = {
177243,
},
["Galure"] = {
177244,
},
["Engin de siège surchargé"] = {
177246,
},
["Démolisseur surchargé"] = {
177247,
},
["Coup de poing en plein ventre"] = {
177248,
},
["Chaussures d’entraînement"] = {
177250,
},
["Petites roues"] = {
177257,
},
["Tête d’ogre géant"] = {
177258,
},
["Horrible acide"] = {
177260,
},
["Détournement magique"] = {
177261,
},
["Animatomie"] = {
177262,
},
["Tissemâne"] = {
177263,
},
["Agilité des arakkoa"] = {
177265,
},
["Attaque sournoise améliorée"] = {
177266,
},
["Proclamation héroïque"] = {
177267,
},
["La Flore éternelle"] = {
177270,
},
["Fendoir à membres"] = {
177271,
},
["Défense titanesque"] = {
177272,
},
["Utiliser l’effigie"] = {
177301,
},
["Création d’effigie"] = {
177302,
},
["Jus d’ombroise"] = {
177304,
},
["Lanterne du Vide"] = {
177305,
},
["Canon anti-bestioles"] = {
177309,
},
["Gâchette en vérifer"] = {
177363,
},
["Clarté soudaine"] = {
177594,
},
["Pirouette « chanceuse »"] = {
177597,
},
["Apparence de guerrier kor’kron"] = {
177655,
},
["Drapeau de la victoire"] = {
177739,
177759,
},
["Insigne de la Lance de Vol’jin"] = {
177780,
},
["Insigne de l’Avant-garde de Wrynn"] = {
177781,
},
["Ouverture de la porte rouillée du caveau"] = {
177956,
},
["Puissance accumulée"] = {
178122,
},
["Gain d’expérience"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
286218,
287057,
1303631,
},
["Tambours de fureur"] = {
178207,
178208,
},
["Plastron de Fer"] = {
178209,
178217,
178225,
178227,
},
["Jambes de fer"] = {
178210,
178218,
178221,
178228,
},
["Gants de Fer"] = {
178211,
178219,
178222,
178229,
},
["Casque de Fer"] = {
178212,
178216,
178224,
178226,
},
["Epaulières de Fer"] = {
178213,
178220,
178223,
178230,
},
["Hache en forgeacier"] = {
178243,
},
["Égide en forgeacier"] = {
178245,
},
["Tarot ensorcelé"] = {
178248,
},
["Mélange spirituel"] = {
178251,
178252,
178253,
178254,
},
["Costume d’orc chanteguerre"] = {
178305,
},
["Illusion : Tyrannie glorieuse"] = {
217454,
},
["Illusion : Victoire primordiale"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Bouillon de yack rôti tiède"] = {
178398,
},
["Création d’amélioration d’armure"] = {
178444,
212000,
},
["Création d’amélioration d’arme"] = {
178445,
},
["Énergie du Néant"] = {
224153,
},
["Amélioration du sujet"] = {
178473,
},
["Rata des combattants"] = {
193399,
201514,
201541,
201561,
},
["Guide : tir de précision"] = {
178545,
},
["Cristal de givre enchanté"] = {
178651,
},
["Cristal de récupération enchanté"] = {
178653,
},
["Fiole de rapidité durable"] = {
178660,
},
["Gemme d’âme"] = {
178787,
},
["Invocation d’un tonneau de bandanas"] = {
179001,
},
["Pile d’armes"] = {
179071,
281937,
},
["Robe de l’académie de Nar’thalas"] = {
179186,
},
["Chapeau de l’académie de Nar’thalas"] = {
179187,
},
["Baguette de l’académie de Nar’thalas"] = {
179188,
},
["Livre de l’académie de Nar’thalas"] = {
179189,
},
["« Nitro carburant » de Sifflepince"] = {
179198,
},
["Invocation d’un chauffeur"] = {
179244,
179245,
},
["Crédit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Averse de grêle"] = {
436565,
436571,
},
["Serre du Vide de l’Étoile noire"] = {
179478,
},
["Sceller la faille"] = {
179501,
},
["Poussière"] = {
179546,
363677,
364370,
},
["Remplacement d’attaque à mains nues"] = {
189023,
},
["Placer l’offrande"] = {
325786,
},
["Les Grotesques"] = {
179811,
},
["Abyssius"] = {
179831,
},
["Fragment de colère"] = {
179832,
},
["Fragment de souffrance"] = {
179833,
},
["Fragment de désir"] = {
179834,
},
["Sœur de la tentation"] = {
179835,
},
["Puspourri"] = {
179836,
},
["Feu follet d’Hyjal"] = {
179837,
},
["Microdéfenseur lamesoleil"] = {
179838,
},
["Chiot du chaos"] = {
179839,
},
["Serviteur déshérité"] = {
179840,
},
["M’imi"] = {
179841,
},
["Cancel Backup Aura"] = {
179856,
},
["Regard de Sombrelune"] = {
179869,
},
["Plume d’arakkoa deux fois maudite"] = {
179872,
},
["Contemplateur de Sombrelune"] = {
179873,
},
["Commande de la chariotte Cogn’Baff"] = {
179892,
},
["Grande-mère Geyah"] = {
179922,
},
["Kal’gor l’Honorable"] = {
179923,
},
["Bruma Vitepierre"] = {
179925,
},
["Panneau des attractions"] = {
179942,
},
["Fiole du cracheur de feu"] = {
179950,
},
["Minizep de course"] = {
179954,
},
["Drapeau à damier"] = {
179969,
},
["Canon de Sombrelune"] = {
179971,
},
["Invoquer un démon"] = {
180284,
},
["Plume de Rukhmar touchée par le soleil"] = {
180420,
},
["Mémoire sacrée de Rukhmar"] = {
180441,
},
["Sabrerune mystique"] = {
180545,
},
["Stimulant de combat"] = {
180550,
},
["Bénédiction d’Aggramar"] = {
197102,
},
["Appareil de miniaturisation de garde du corps"] = {
181642,
},
["Déverrouille « Légendes d’Azeroth »"] = {
180698,
},
["Modifier les techniques d’un sujet"] = {
180702,
},
["Modifier les profils d’un sujet"] = {
180703,
},
["Déverrouille « La Légion ardente »"] = {
180706,
},
["Glace glissante"] = {
327508,
},
["Amélioration"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
293779,
293780,
361234,
361235,
404501,
404504,
},
["Ordres de mission égarés"] = {
180744,
},
["Roulé de calmar salé"] = {
180757,
},
["Anguille marinée"] = {
180758,
},
["Loup de mer aux crevettes"] = {
180759,
},
["Filet de hoki"] = {
180760,
},
["Esturgeon au beurre"] = {
180761,
},
["Sushi de dormeur"] = {
180762,
},
["Rapport de reconnaissance de fief"] = {
180833,
},
["Obtention de Porte-Cendres"] = {
180850,
225110,
},
["Commande urgente : grange"] = {
180905,
},
["Commande urgente : scierie"] = {
180906,
},
["Sang de Malinoth"] = {
180953,
},
["Soins reçus augmentés"] = {
180959,
},
["Régénération de vie augmentée"] = {
180961,
},
["Hâte augmentée"] = {
180963,
},
["Dégâts critiques augmentés"] = {
180964,
},
["Vitesse de déplacement augmentée"] = {
180965,
},
["Dégâts physiques subis réduits"] = {
180966,
},
["CF réduit"] = {
180967,
},
["Dégâts périodiques augmentés"] = {
180968,
},
["Dégâts des familiers augmentés"] = {
180969,
},
["Puissance augmentée"] = {
180970,
},
["Entraînement au combat ultime"] = {
181062,
},
["Siphonnage"] = {
181068,
255110,
255112,
},
["Décoction volatile de Reshad"] = {
181071,
},
["Cœur de chêne"] = {
181072,
},
["Pierre runique toute-puissante"] = {
181083,
},
["Bannière de la Horde de Fer ensanglantée"] = {
181084,
},
["Sépulcre"] = {
181086,
},
["Balise de la Légion"] = {
181088,
},
["Relique arcanique de Cognefort"] = {
181095,
},
["Commande urgente : fortin nain"] = {
181215,
},
["Commande urgente : usine de guerre"] = {
181217,
},
["Commande urgente : livraison de plantes"] = {
181219,
181220,
},
["Commande urgente : livraison de minerai"] = {
181221,
181222,
},
["Commande urgente : laboratoire d’alchimie"] = {
181228,
181229,
181507,
},
["Commande urgente : forge"] = {
181230,
181231,
181520,
},
["Commande urgente : cabinet d’enchanteur"] = {
181232,
181233,
181524,
},
["Commande urgente : pôle d’ingénierie"] = {
181234,
181235,
181525,
},
["Commande urgente : étude de scribe"] = {
181236,
181237,
181519,
},
["Commande urgente : boutique de gemmes"] = {
181238,
181239,
181522,
},
["Commande urgente : tannerie"] = {
181240,
181241,
181518,
},
["Commande urgente : atelier de couture"] = {
181242,
181243,
181521,
},
["Commande urgente : sanctum du Gladiateur"] = {
181244,
},
["Commande urgente : comptoir"] = {
181245,
181246,
},
["Commande urgente : atelier gnome"] = {
181249,
},
["Commande urgente : atelier gobelin"] = {
181250,
},
["Ordre de fin de mission"] = {
181253,
},
["Débloquer « Le Courroux du roi-liche »."] = {
181277,
},
["Débloquer « La Fracture »"] = {
181280,
},
["Débloquer « Magie »"] = {
181604,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Essence brunie puissante"] = {
187489,
},
["Essence de forgeacier puissante"] = {
187490,
},
["Essence de véracier puissante"] = {
187491,
},
["Essence de trame-sort puissante"] = {
187492,
},
["Cristal d’arme puissant"] = {
187494,
},
["Tarot ensorcelé puissant"] = {
187495,
},
["Apprendre Pote ogre"] = {
181523,
},
["Apprendre Ornithologue"] = {
181529,
},
["Apprendre Sauvageon"] = {
181530,
},
["Apprendre Afficionado mécano"] = {
181531,
},
["Déverrouille « Le Cœur de la Pandarie »"] = {
181570,
},
["Débloquer « Le Siège des mondes »"] = {
181575,
},
["Débloquer « Hurlevent »"] = {
181576,
},
["Débloquer « En Haute mer »"] = {
181577,
},
["Débloquer « Forgefer »"] = {
181578,
},
["Débloquer « Montagne glaciale »"] = {
181579,
},
["Débloquer « Chantenuit »"] = {
181580,
},
["Débloquer « Gnomeregan »"] = {
181581,
},
["Débloquer « Brikabrok »"] = {
181583,
},
["Débloquer « L’Exodar »"] = {
181584,
},
["Débloquer « Le Fardeau des Worgens »"] = {
181585,
},
["Débloquer « Orgrimmar »"] = {
181586,
},
["Débloquer « Marche guerrière »"] = {
181587,
},
["Débloquer « Fossoyeuse »"] = {
181588,
},
["Débloquer « Les Pitons-du-Tonnerre »"] = {
181589,
},
["Débloquer « Plaines de Mulgore »"] = {
181590,
},
["Débloquer « Vaudou à Zul’Gurub »"] = {
181591,
},
["Débloquer « Les Zandalari »"] = {
181592,
},
["Débloquer « Lune-d’Argent »"] = {
181596,
},
["Débloquer « Au Secours du chef de guerre »"] = {
181598,
},
["Débloquer « La Voie du moine »"] = {
181599,
},
["Débloquer « La Chanson de Liu Lang »"] = {
181600,
},
["Débloquer « Angélique »"] = {
181601,
},
["Débloquer « Fantôme »"] = {
181602,
},
["Débloquer « Montagnes »"] = {
181603,
},
["Débloquer « Le Temple noir »"] = {
181605,
},
["Débloquer « Invincible »"] = {
181607,
},
["Débloquer « Opéra de Karazhan »"] = {
181609,
},
["Débloquer « Le Tournoi d’Argent »"] = {
181611,
},
["Invocation d’un esprit du sang"] = {
181626,
},
["Tome des éléments ensorceleurs"] = {
181638,
},
["Transmutation : Sang sauvage"] = {
181643,
},
["Tome des pierres élémentaires"] = {
181651,
},
["Mission d’exploration"] = {
181652,
},
["Débloquer « La Complainte des Bien-nés »"] = {
181654,
},
["Débloquer « Dragons-faë »"] = {
181655,
},
["Débloquer « Les Totems de Grisegueule »"] = {
181656,
},
["Débloquer « Les Montagnes du tonnerre »"] = {
181657,
},
["Débloquer « Le Manège »"] = {
181658,
},
["Débloquer « L’Île de Shalandis »"] = {
181659,
},
["Déguisement de kvaldir"] = {
193226,
},
["Robustesse sauvage"] = {
181706,
},
["Appareil photo P.R.O.F.I.L."] = {
181765,
},
["Lanterne de Helya"] = {
181790,
},
["Kit d’amélioration pour objectif P.R.O.F.I.L."] = {
181883,
},
["Appareil photo P.R.O.F.I.L. Mod.II"] = {
181884,
},
["Apparition du lecteur de musique portable"] = {
182015,
},
["Bénédiction d’Elothir"] = {
182111,
},
["Enigme du véracier"] = {
182116,
},
["Soudure primordiale"] = {
182120,
},
["Artisanat du cuir spirituel"] = {
182121,
},
["Tissage primordial"] = {
182123,
},
["L’esprit de la guerre"] = {
182125,
},
["Lapidaire primordial"] = {
182127,
},
["Lien temporel"] = {
182129,
},
["Louveteau gangrené"] = {
184480,
},
["Crochet os-lame"] = {
182226,
},
["Murloc des abysses"] = {
182284,
},
["Piccolo des feux ardents"] = {
182346,
},
["Photo B.O.M.B.E."] = {
182512,
},
["Déguisement de corvursidé"] = {
192999,
},
["Eau du puits de lune"] = {
182536,
},
["Appel d'Odyn"] = {
182568,
},
["Aspect d’Ursol"] = {
182665,
},
["Aspect de Shakama"] = {
182723,
},
["Aspect d’Elune"] = {
182724,
},
["Sombre essaim"] = {
225131,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Annihilateur en gangracier"] = {
182912,
},
["Garde-bras en tellurium"] = {
182928,
182962,
182970,
},
["Sangle en tellurium"] = {
182929,
182963,
182971,
},
["Espauliers en tellurium"] = {
182930,
182964,
182972,
},
["Grèves en tellurium"] = {
182931,
182965,
191931,
},
["Heaume en tellurium"] = {
182932,
182966,
191929,
},
["Gantelets en tellurium"] = {
182933,
182967,
191930,
},
["Bottes en tellurium"] = {
182934,
182968,
191928,
},
["Cuirasse en tellurium"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Garde-bras en démonium"] = {
182944,
182974,
182982,
},
["Sangle en démonium"] = {
182945,
182975,
182983,
},
["Espauliers en démonium"] = {
182946,
182976,
182984,
},
["Grèves en démonium"] = {
182947,
182977,
182985,
},
["Heaume en démonium"] = {
182948,
182978,
182986,
},
["Gantelets en démonium"] = {
182949,
182979,
182987,
},
["Bottes en démonium"] = {
182950,
182980,
182988,
},
["Cuirasse en démonium"] = {
182951,
182981,
182989,
},
["Trésors de Tornheim"] = {
182957,
},
["Trésors d’Azsuna"] = {
182958,
},
["Plaques de sabot en tellurium"] = {
182993,
182999,
},
["Aile de l’effroi corrompue"] = {
183117,
},
["Utiliser la forge"] = {
183149,
},
["Ensemble d’armure en tellurium"] = {
183359,
},
["Orbe de destruction"] = {
225133,
},
["Insufflation élémentaire"] = {
218295,
},
["Appâter l’alpha redoutaile"] = {
183546,
},
["Parchemin runique"] = {
183614,
},
["Rage des érédars"] = {
183617,
},
["Protection de Sargeras"] = {
183650,
},
["Imprégnation d’effets gangrenés"] = {
183659,
},
["Lancer d’eau"] = {
401112,
},
["Insigne d’Ombrelune désacralisé"] = {
183775,
},
["Mécanotrotteur de guerre vicieux"] = {
183889,
},
["Défie les Crocs-Noirs !"] = {
183918,
183973,
183975,
},
["Encensoir malveillant"] = {
183927,
},
["Intuition soudaine"] = {
183929,
},
["Plume maudite d’Anzu"] = {
183932,
},
["Appétit insatiable"] = {
183942,
242536,
},
["Regard dur de Sethe"] = {
183951,
},
["Fiole d’Aiguelune"] = {
183959,
},
["Détruire le totem"] = {
211828,
},
["Prophétie de peur"] = {
184066,
},
["Fragment d’esprit"] = {
221873,
},
["Folie hurlante"] = {
184249,
},
["Projection de sang de seigneur des abîmes"] = {
184257,
},
["Miroir brûlant"] = {
184270,
},
["Condensateur d’âmes"] = {
184291,
},
["Lancer de filet"] = {
298559,
343565,
385850,
},
["Barre de démonium"] = {
184442,
},
["Gisement de tellurium"] = {
184454,
184456,
184457,
},
["Louveteau du Néant perdu"] = {
184481,
},
["Louveteau de braise"] = {
184482,
},
["Veine de tellurium"] = {
184484,
184485,
184486,
},
["Tellurium vivant"] = {
184488,
184489,
184490,
},
["Gisement de gangreschiste"] = {
184492,
184493,
184494,
},
["Veine de gangreschiste"] = {
184496,
184497,
184498,
},
["Gangreschiste vivant"] = {
184500,
184501,
184502,
},
["Soufre infernal"] = {
184504,
184505,
},
["Amalgame des esprits"] = {
184618,
},
["Emission de gangre-ombre"] = {
184670,
},
["Fiole de purification gangrenée"] = {
184727,
},
["Tonneau"] = {
431883,
},
["Remplir le tonneau"] = {
396616,
396698,
396699,
},
["Œil mort de Kilrogg"] = {
184762,
},
["Décret du tyran"] = {
184767,
},
["Célérité du chat sauvage"] = {
184877,
},
["Gardien indestructible"] = {
184878,
},
["Spirale impie"] = {
184897,
},
["Oblitération glaciale"] = {
184898,
},
["Seigneur des bêtes"] = {
184900,
},
["Vue perçante"] = {
184901,
},
["Noirceur"] = {
184902,
},
["Arcaniste sauvage"] = {
184903,
},
["Vague pyrotechnique"] = {
184904,
},
["Javelot brisant"] = {
184905,
},
["Mouvements d’esquive"] = {
184906,
},
["Soleil furieux"] = {
184908,
},
["Lumière amplifiée"] = {
184909,
},
["Faveur du sauveur"] = {
184910,
},
["Vengeance ciblée"] = {
184911,
},
["Discipline des Naaru"] = {
184912,
},
["Rémission complète"] = {
184914,
},
["Fatigue mentale"] = {
184915,
},
["Mutilateur toxique"] = {
184916,
},
["Lame d’éviscération"] = {
184917,
},
["Marée basse"] = {
184921,
},
["Epidémie"] = {
184922,
},
["Essaim de Gul’dan"] = {
184923,
},
["Léché par les flammes"] = {
184924,
},
["Vague tactique"] = {
184925,
},
["Fureur du berserker"] = {
184926,
},
["Lancer l’évènement"] = {
222304,
222429,
222435,
225475,
225483,
225490,
},
["Kodo de guerre vicieux"] = {
185052,
},
["Carillon cauchemardesque"] = {
185055,
},
["Torche allumée"] = {
185109,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Fiole cramoisie"] = {
212198,
224557,
},
["Aventurier de Sombrelune"] = {
185381,
},
["Noirceur d'encre"] = {
185394,
},
["Décharge nitro-électrique"] = {
185443,
},
["Breuvage de suprématie"] = {
185464,
},
["Solution de suprématie"] = {
185470,
},
["Breuvage de flexibilité"] = {
185471,
},
["Solution de flexibilité"] = {
185472,
},
["Breuvage de déviation"] = {
185474,
},
["Solution de déviation"] = {
185475,
},
["Solution d’adresse"] = {
185476,
},
["Breuvage d’adresse"] = {
185477,
},
["Breuvage de défense"] = {
185478,
},
["Solution de défense"] = {
185479,
},
["Breuvage de divergence"] = {
185480,
},
["Solution de divergence"] = {
185481,
},
["Breuvage d’empressement"] = {
185482,
},
["Solution d’empressement"] = {
185483,
},
["Breuvage de précision"] = {
185484,
},
["Solution de précision"] = {
185485,
},
["Tonique de soins de Sombrelune"] = {
185490,
},
["Potion de soins du gladiateur"] = {
185491,
},
["Spéculoos de Sombrelune rassis"] = {
185587,
},
["Crabe coquille-fantôme"] = {
185591,
},
["Blorp"] = {
185601,
},
["Construction d’un destroyer"] = {
185603,
189658,
},
["Pompe de cale"] = {
185606,
},
["Grosse fusée rouge"] = {
185696,
},
["Filet citronné aux herbes"] = {
185703,
185704,
},
["Festin de Sombrelune fastueux"] = {
185705,
185706,
},
["Festin de poisson en croûte de sucre"] = {
185708,
185709,
},
["Flûte à coulisse de marin"] = {
185712,
},
["Trésors de Val’sharah"] = {
185719,
},
["Construction d’un sous-marin"] = {
185842,
189660,
},
["Mission accomplie"] = {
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
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
201170,
202733,
204553,
},
["Brassards en soie tissée"] = {
185934,
185942,
},
["Cordelière en soie tissée"] = {
185935,
185943,
},
["Épaulettes en soie tissée"] = {
185936,
185944,
},
["Culotte en soie tissée"] = {
185937,
208353,
},
["Chaperon en soie tissée"] = {
185938,
208351,
},
["Gants en soie tissée"] = {
185939,
208350,
},
["Mules en soie tissée"] = {
185940,
208352,
},
["Robe en soie tissée"] = {
185941,
185945,
},
["Brassards en soie tissée imprégnée"] = {
185946,
185954,
},
["Cordelière en soie tissée imprégnée"] = {
185927,
185947,
185955,
},
["Épaulettes en soie tissée imprégnée"] = {
185928,
185948,
185956,
},
["Culotte en soie tissée imprégnée"] = {
185929,
185949,
185957,
},
["Chaperon en soie tissée imprégnée"] = {
185930,
185950,
185958,
},
["Gants en soie tissée imprégnée"] = {
185931,
185951,
185959,
},
["Mules en soie tissée imprégnée"] = {
185932,
185952,
185960,
},
["Robe en soie tissée imprégnée"] = {
185933,
185953,
185961,
},
["Marque la cible"] = {
186052,
300618,
416112,
},
["Pelisse en soie tissée"] = {
186091,
},
["Cape ornée en soie tissée"] = {
186094,
},
["Chape en soie tissée"] = {
186097,
},
["Drapé en soie tissée"] = {
186100,
},
["Pelisse en soie tissée imprégnée"] = {
186106,
186107,
186108,
},
["Cape ornée en soie tissée imprégnée"] = {
186109,
186110,
186111,
},
["Chape en soie tissée imprégnée"] = {
186112,
186113,
186114,
},
["Drapé en soie tissée imprégnée"] = {
186115,
186116,
186117,
},
["Les lames du prince déchu"] = {
190435,
},
["Construction d’un cuirassé"] = {
186222,
189659,
},
["Construction d’un navire de transport"] = {
186223,
},
["Construction d’un porte-nefs"] = {
186225,
},
["Loup redoutable infernal"] = {
186305,
},
["Grand maître de l'arène"] = {
186318,
},
["Robustesse du champion"] = {
186323,
},
["Diligence du champion"] = {
186325,
},
["Sacoche en soie tissée"] = {
186388,
},
["Ensemble en soie tissée"] = {
186514,
},
["Planeur bringuebalant"] = {
186530,
},
["Brûler la cache de peste"] = {
186745,
},
["Conversation"] = {
363492,
},
["Gronnlin gangresang du gladiateur primordial"] = {
186828,
},
["Arracher"] = {
186839,
339586,
},
["Raffinage de cristal"] = {
186840,
},
["Déguisement de boguelin"] = {
186842,
},
["Marquer la cible"] = {
186851,
252103,
},
["Pouvoir sacré"] = {
186987,
},
["Lumières antibrouillard à haute intensité"] = {
187001,
},
["Cuve de requins entraînés"] = {
187002,
},
["Grimoire des secrets"] = {
187146,
},
["Joyau des Flammes infernales"] = {
187150,
},
["Kaboum"] = {
414533,
},
["Voile spirituel"] = {
187349,
},
["Donne le signal aux canons"] = {
187352,
},
["Image mystique"] = {
187356,
},
["Sporoptère luminescent"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["Sporailée poussiéreuse"] = {
187383,
},
["Jeune épine-sanglante"] = {
187384,
},
["Os indestructible"] = {
187399,
},
["Crâne du chef fou"] = {
187451,
},
["Amplificateur de taladite puissant"] = {
187493,
},
["Canon à rouage amélioré"] = {
187496,
},
["Réducteur de bulles bi-directionnel"] = {
187497,
},
["Essence brunie sauvage"] = {
187513,
},
["Essence de forgeacier sauvage"] = {
187514,
},
["Essence de véracier sauvage"] = {
187515,
},
["Essence de trame-sort sauvage"] = {
187516,
},
["Amplificateur de taladite sauvage"] = {
187517,
},
["Cristal d’arme sauvage"] = {
187518,
},
["Tarot ensorcelé sauvage"] = {
187519,
},
["Percuteur en taladite"] = {
187520,
},
["Lunettes anti-infrableu"] = {
187521,
},
["Gardien de nid corrompu"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Pose d’explosifs"] = {
187547,
},
["Jeune potamodonte pervenche"] = {
187555,
},
["Pierre de combat d’entraînement touchée par la corruption"] = {
187567,
},
["Prélèvement d’échantillon"] = {
256411,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Etheralus"] = {
187610,
187612,
},
["Taladite de coup critique immaculée"] = {
187750,
},
["Taladite de hâte immaculée"] = {
187754,
},
["Taladite de maîtrise immaculée"] = {
187755,
},
["Taladite d’Endurance immaculée"] = {
187757,
},
["Crédit de récupération de bombe"] = {
187657,
},
["Bourgeon parfait"] = {
187676,
},
["Gangrepétale"] = {
187681,
},
["Écharper"] = {
272502,
},
["Brasero de l’Éveil"] = {
187748,
},
["Minuscule chapeau de pirate"] = {
188241,
},
["Trait éblouissant"] = {
187892,
},
["Bâtonnet éblouissant"] = {
187935,
},
["Potion de soins antique"] = {
188016,
188297,
188299,
188300,
},
["Potion de mana antique"] = {
188017,
188301,
188302,
188303,
},
["Potion de régénération antique"] = {
188018,
188304,
188305,
188306,
},
["Breuvage de magie brute"] = {
188019,
188307,
188308,
188309,
},
["Élixir sylvestre"] = {
188020,
188310,
188311,
188312,
},
["Élixir d’avalanche"] = {
188021,
188313,
188314,
188315,
},
["Potion foule-ciel"] = {
188024,
188319,
188320,
188321,
},
["Pierre d’alchimiste infernale"] = {
188026,
188322,
188323,
188324,
},
["Potion de grâce mortelle"] = {
188027,
188325,
188326,
188327,
},
["Potion de l’ancienne guerre"] = {
188028,
188328,
188329,
188330,
},
["Potion inflexible"] = {
188029,
188331,
188332,
188333,
},
["Potion du torrent tellurique"] = {
188030,
188334,
188335,
188336,
},
["Flacon du pacte murmuré"] = {
188031,
188337,
188338,
188339,
},
["Flacon du septième démon"] = {
188033,
188340,
188341,
188342,
},
["Flacon des innombrables armées"] = {
188034,
188343,
188344,
188345,
},
["Flacon des dix mille cicatrices"] = {
188035,
188346,
188347,
188348,
},
["Chaudron d’esprit"] = {
188036,
188349,
188350,
188351,
},
["Requin gauche"] = {
188084,
},
["Flacon d’esprit"] = {
188116,
},
["Construire"] = {
190713,
191189,
191190,
191191,
},
["Projecteur personnel"] = {
188172,
},
["Indice 3"] = {
188193,
},
["Chaise champignon de la caverne"] = {
188194,
},
["Minuscule casque de viking"] = {
188226,
},
["Chapeau de Barbe-de-Fer"] = {
188228,
},
["Minuscule cagoule de ninja"] = {
188230,
},
["Epée de la Vérité"] = {
188232,
},
["Casse-Pierre"] = {
188235,
},
["Minuscule heaume en plaques"] = {
188239,
},
["Réserves de munitions"] = {
188250,
},
["Scanner aérien automatisé"] = {
188251,
},
["Quartiers supplémentaires"] = {
188253,
},
["Lanceur de gangrefumée"] = {
188254,
},
["Compartiment de stockage de nourriture"] = {
188255,
},
["Longue-vue fantomatique"] = {
188256,
},
["Stabilisateur interne gyroscopique"] = {
188257,
},
["Réservoirs de nitro carburant"] = {
188259,
},
["Mines sonores Q-43"] = {
188260,
},
["Équipage expérimenté"] = {
188261,
},
["Champ d’amplification sonore"] = {
188262,
},
["Gouvernail en vérifer"] = {
188263,
},
["Filet de pêche rohart"] = {
188264,
},
["Insubmersible"] = {
188265,
},
["Module de récupération d’épaves"] = {
188266,
},
["Skagglixyr"] = {
188316,
188317,
188318,
},
["Feu de camp gangreflamme"] = {
188401,
},
["Plastron des Flammes infernales"] = {
188421,
},
["Gants des Flammes infernales"] = {
188422,
},
["Heaume des Flammes infernales"] = {
188423,
},
["Jambières des Flammes infernales"] = {
188425,
},
["Epaulières des Flammes infernales"] = {
188426,
},
["Ecusson des Flammes infernales"] = {
188427,
},
["11e anniversaire de WoW"] = {
188454,
},
["Pulvérisateur à insectes"] = {
188466,
},
["Gueule rance"] = {
215404,
},
["Faim éternelle"] = {
208985,
},
["Musc de chauve-souris"] = {
188696,
},
["Ombres mortelles"] = {
340092,
},
["Trésors de Haut-Roc"] = {
188741,
},
["Essence distillée de Zanzil"] = {
188756,
},
["Prendre la bougie"] = {
188769,
},
["Transmutation sauvage"] = {
188800,
188801,
188802,
},
["Chasse au trésor"] = {
188843,
},
["Renforcement d’objet"] = {
188845,
},
["Appât à gangregoulot frénétique"] = {
188904,
},
["Le secret du limon"] = {
189016,
},
["Gronnlin gangresang du gladiateur farouche"] = {
189043,
},
["Gronnlin gangresang du gladiateur belliqueux"] = {
189044,
},
["Epées cristallines"] = {
214838,
},
["Accord commercial : parias arakkoa"] = {
189205,
},
["Cor d’Havi"] = {
189244,
},
["Obélisque primordial corrompu"] = {
189269,
},
["Éclat de Cyrukh"] = {
189357,
},
["Gronnlin poing-de-charbon"] = {
189364,
},
["Médaillon de la Légion"] = {
189389,
},
["Convertir en naphte"] = {
189419,
},
["Invocation de canot de capitaine"] = {
189439,
},
["Les lames jumelles du Trompeur"] = {
189916,
},
["Sac de friandises pour écureuils de Skoller"] = {
189561,
},
["Brûle-flamme tellurique"] = {
189624,
},
["Gland magique"] = {
189664,
334348,
},
["Vous pris bougie"] = {
189807,
},
["Téléportation au chantier naval"] = {
189838,
},
["Souvenir de l’Arbre-Mère"] = {
339064,
},
["Des abeilles !"] = {
441135,
},
["Commande urgente : chantier naval"] = {
189962,
},
["Traqueur gangrené illidari"] = {
189998,
},
["Gardien du Bosquet"] = {
189999,
},
["Mordicus"] = {
190020,
},
["Invocation de Patte-Radieuse"] = {
190035,
},
["Invocation de Bourbidan"] = {
190036,
},
["Acquisition de carte au trésor : jungle de Tanaan"] = {
190180,
},
["Invocation d’un jeune secouru"] = {
190288,
},
["Cuvée spéciale d’Helbrim"] = {
190337,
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
["Potion de pustules bouillonnantes"] = {
190532,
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
["Construction d’un derrick"] = {
190606,
},
["Création de fagot"] = {
190626,
},
["Sourcière Grossétincelle"] = {
190631,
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
["Semblance de cérémonie de Karabor"] = {
190653,
},
["Tenue de combat de grunt loup-de-givre"] = {
190655,
},
["Ardeur"] = {
190668,
},
["Faucon-de-feu flamboyant"] = {
190681,
},
["Bébé tigre sauvage"] = {
190682,
},
["Sanglier infernal hirsute"] = {
190690,
},
["Ashbringer Credit"] = {
190777,
},
["Omelette gangrenée au jambon"] = {
190788,
190829,
},
["Chercher la proie"] = {
190809,
190810,
299843,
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
["Marque de la griffe"] = {
190892,
191006,
191023,
},
["Marque de l’armée lointaine"] = {
190893,
191007,
191024,
},
["Marque du Satyre caché"] = {
190894,
191008,
191025,
},
["Puissance déliée"] = {
424385,
},
["Faveur du collecteur"] = {
190954,
},
["Faveur du gemmologue"] = {
190955,
},
["Faveur du glaneur"] = {
190956,
},
["Faveur du boucher"] = {
190957,
},
["Breuvage mystérieux"] = {
190968,
},
["Sanglier gangrené mort-défense"] = {
190977,
},
["Herboristerie de Legion"] = {
190988,
},
["Minage de Legion"] = {
190989,
},
["Dépeçage de Legion"] = {
190990,
},
["Levé de Legion"] = {
190991,
},
["Appel du chasseur"] = {
210642,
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
["Brasero de lumière tellurique"] = {
191078,
223297,
},
["Boule de neige sauvage"] = {
191135,
},
["Offrande sacrificielle"] = {
358607,
358617,
358618,
358620,
358621,
},
["Pétoire endothermique"] = {
191176,
},
["Costume exquis : « Aile de mort »"] = {
191194,
},
["Costume de gargouille"] = {
191204,
},
["Costume de nérubien"] = {
191205,
},
["Costume de nécrophage"] = {
191206,
},
["Jus de pomme pétillant"] = {
191212,
},
["Boule de neige jaune"] = {
191214,
},
["Illusion : Emprise de l’hiver"] = {
217452,
},
["« Petit jovial »"] = {
191219,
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
["Convocation royale"] = {
191405,
191467,
},
["Voile fatal"] = {
334949,
},
["Petit cendregueule"] = {
191425,
},
["Rune de Vantus : Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Suite de Domination"] = {
191563,
191654,
},
["Suite de Flammes infernales"] = {
191611,
191655,
},
["Suite de Promesses"] = {
191623,
191656,
},
["Suite d’Immortalité"] = {
191632,
191657,
},
["Terreur-du-ciel majestueuse"] = {
191633,
},
["Gardien des tempêtes"] = {
214864,
},
["Guide de Draenor"] = {
191645,
},
["Carte de Sombrelune de la Légion"] = {
192859,
192890,
},
["Aura de mélange"] = {
191661,
},
["Gerbe du souvenir"] = {
191846,
},
["Pioche de Ronos"] = {
191910,
},
["Sucre d’orge"] = {
191920,
},
["Sombres frappes"] = {
215658,
},
["Ronchonus"] = {
191967,
},
["Retour d’esprit"] = {
191993,
},
["Lance de Lumière"] = {
214203,
},
["Projection de lumière"] = {
214198,
},
["Manger des rations"] = {
192119,
},
["Sac d’araignées"] = {
192165,
},
["Sac d’araignées spectrales"] = {
192166,
},
["Dummy"] = {
279418,
},
["Mélange"] = {
259929,
},
["Pièce aux nombreuses faces"] = {
192225,
},
["Potion de protection gangrenée"] = {
192233,
},
["Marque du traqueur"] = {
195696,
},
["Minuscule costume d’épouvantail"] = {
192472,
},
["Flanchet pourri"] = {
192475,
},
["Eaux déferlantes"] = {
289885,
},
["Lumière d’Élune"] = {
215648,
},
[""] = {
1256454,
1256456,
1256469,
1256471,
328939,
},
["Parchemin de Connaissance oubliée"] = {
192729,
192802,
},
["Déguisement de bestiole convaincant"] = {
195427,
},
["Plaie des rois"] = {
214320,
},
["Rune de Vantus : Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Rune de Vantus : Il’gynoth, le Cœur de la Corruption"] = {
192762,
192810,
192862,
192893,
},
["Rune de Vantus : dragons du Cauchemar"] = {
192763,
192811,
192863,
192894,
},
["Rune de Vantus : Xavius"] = {
192764,
192812,
192864,
192895,
},
["Rune de Vantus : Elerethe Ranfarouche"] = {
192765,
192813,
192865,
192896,
},
["Rune de Vantus : Cénarius"] = {
192766,
192814,
192866,
192897,
},
["Rune de Vantus : Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Rune de Vantus : anomalie chronomatique"] = {
192768,
192816,
192868,
192899,
},
["Rune de Vantus : Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Rune de Vantus : sorcelame Aluriel"] = {
192770,
192818,
192870,
192901,
},
["Rune de Vantus : Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Rune de Vantus : grand botaniste Tel’arn"] = {
192772,
192820,
192872,
192903,
},
["Rune de Vantus : Krosus"] = {
192773,
192821,
192873,
192904,
},
["Rune de Vantus : Etraeus, l’augure stellaire"] = {
192774,
192822,
192874,
192905,
},
["Rune de Vantus : grande magistrice Élisande"] = {
192775,
192823,
192875,
192906,
},
["Rune de Vantus : Gul’dan"] = {
192776,
192824,
192876,
192907,
},
["Kit pour roman d’amour torride"] = {
211981,
},
["Glyphe d’oubli fantomatique"] = {
192838,
},
["Grimoire du diablotin gangrené"] = {
192839,
219425,
},
["Glyphe de scintillements"] = {
192840,
},
["Glyphe de voile noir"] = {
192841,
},
["Glyphe de la sentinelle"] = {
192842,
},
["Glyphe d’éclair de la Grue crépitant"] = {
192843,
},
["Glyphe du raptor spectral"] = {
192844,
},
["Glyphe de flamboiement stellaire"] = {
192845,
},
["Glyphe de la reine"] = {
192846,
},
["Glyphe d’âmes touchées par la magie gangrenée"] = {
192849,
},
["Glyphe de flammes crépitantes"] = {
192850,
},
["Glyphe d’ailes sables"] = {
192851,
},
["Glyphe d’ailes en lambeaux"] = {
192852,
},
["Tarot prophétique"] = {
192855,
192856,
},
["10 doses de mana ancestral"] = {
192922,
},
["Signer le contrat"] = {
192924,
},
["Lancer de frisbee"] = {
192968,
},
["Profanateur du bosquet"] = {
193007,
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
["TBC Timewalking Marker"] = {
196969,
},
["WLK Timewalking Marker"] = {
196970,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["En train de se consumer"] = {
335099,
},
["Credit - Shard Collected"] = {
193253,
},
["Fils de Huretripe"] = {
193279,
},
["Visage des Vrykuls"] = {
193287,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Lancer de bateau vrykul"] = {
193310,
},
["Appel de Vethir"] = {
193327,
},
["Souvenir d'esprit de Helheim"] = {
193333,
},
["Morsure de Fenri"] = {
193339,
},
["Gemme incrustée de bigorneaux"] = {
193345,
},
["Absorbe"] = {
280636,
290822,
291566,
},
["Crépin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Longe de personnage-joueur"] = {
193407,
},
["Méduse aiguemorne"] = {
193434,
},
["Regard de la Légion"] = {
193456,
230150,
},
["Éternelle convocation du Vide"] = {
336214,
},
["Bombardement gangrené"] = {
337775,
},
["Dragonnet né-des-tempêtes"] = {
193514,
},
["Infusion de gangrecristal"] = {
193547,
},
["Manafiel énergisé"] = {
193572,
},
["Manafiel surpuissant"] = {
193588,
},
["Manafiel empyréen"] = {
193589,
},
["Guide du débutant en failles dimensionnelles"] = {
193669,
},
["Tsunami d’Eau-Pâle"] = {
193679,
},
["Oisillon corne-céleste"] = {
193680,
},
["Spectre"] = {
468317,
},
["Invocation d’un bécasseau"] = {
193687,
},
["Palefroi de guerre prestigieux"] = {
193695,
},
["Obtention du Marteau-du-Destin"] = {
193749,
},
["Téléportation : hall du Gardien"] = {
193759,
},
["Extraction d’échantillons"] = {
201044,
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
["Botterang à bout cranté"] = {
193832,
},
["Broute"] = {
193943,
},
["Création de piège de champ statique"] = {
193945,
},
["Piège à ours kvaldir"] = {
193958,
},
["Potion de fuite veule"] = {
194076,
},
["Dent intacte"] = {
194170,
},
["Griffe intacte"] = {
194171,
},
["Boucherie de Legion"] = {
194173,
},
["Eviscération de Legion"] = {
194203,
},
["Miroir perdu dans le temps"] = {
194812,
},
["Porcelet gangrené"] = {
194294,
},
["Méduse dodue"] = {
194330,
},
["Araignée nourrice"] = {
194357,
},
["Rapace veilleur de nuit"] = {
194393,
},
["Infusion de Saylanna"] = {
194418,
},
["Faucon-dragon éclipse"] = {
194464,
},
["Marque des Cendrelangues"] = {
194481,
},
["Volonté du Norfendre"] = {
194544,
},
["Recommandation du Kirin Tor"] = {
194553,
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
["Divan confortable"] = {
194623,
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
["Recommandation du bastion de l’Honneur"] = {
194574,
},
["Recommandation de l’Expédition cénarienne"] = {
194575,
},
["Recommandation des Gardiens du temps"] = {
194576,
},
["Recommandation de la ville Basse"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Souillure de la mer"] = {
215670,
},
["Recommandation de l’expédition de la Horde"] = {
194609,
},
["Recommandation de l'avant-garde de l'Alliance"] = {
194613,
},
["Voyage de l’esprit"] = {
256697,
},
["Manchettes peau-de-guerre"] = {
194703,
194711,
},
["Ceinture peau-de-guerre"] = {
194704,
194716,
},
["Garde-épaules peau-de-guerre"] = {
194705,
194717,
},
["Pantalon peau-de-guerre"] = {
194706,
194712,
},
["Masque peau-de-guerre"] = {
194707,
194713,
},
["Gants peau-de-guerre"] = {
194708,
194714,
},
["Souliers peau-de-guerre"] = {
194709,
194715,
},
["Pourpoint peau-de-guerre"] = {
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
194743,
194751,
},
["Ceinturon de ligebataille"] = {
194744,
194756,
},
["Spallières de ligebataille"] = {
194745,
194757,
},
["Jambières de ligebataille"] = {
194746,
194752,
},
["Heaume de guerre de ligebataille"] = {
194739,
194747,
194753,
},
["Poignes de ligebataille"] = {
194748,
194754,
},
["Bottines de ligebataille"] = {
194741,
194749,
194755,
},
["Haubert de ligebataille"] = {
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
},
["Divan confortable en cuir"] = {
194779,
},
["Harnais de monte de noble-bois"] = {
194780,
},
["Croc de Grisemuseau"] = {
194807,
},
["Création d’un patron de travail du cuir"] = {
195093,
},
["Réparation de batterie"] = {
195130,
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
["Parler au naufragé captif"] = {
195183,
},
["Couteau à dépecer de la mère"] = {
195258,
},
["Convocation de l’archimage Modera"] = {
195264,
},
["Armure renforcée"] = {
253084,
},
["Énergie du Puits de la nuit"] = {
214571,
214577,
},
["Fureur de la furie"] = {
222266,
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
["Rafale d’eau"] = {
450908,
},
["Lieur de lumière tellurique"] = {
195379,
},
["Faveur du tournoi"] = {
195386,
},
["Bijou JcJ de mercenaire"] = {
195405,
},
["Effets du bâtonnet de Syxsehnz"] = {
195461,
},
["Déploiement de coffre piégé"] = {
195470,
},
["Broche gilnéenne en argent"] = {
195498,
},
["Déguisement de chardofeuille"] = {
195509,
},
["Mini-totem du Cauchemar"] = {
195545,
},
["Ouverture d’un portail de la Légion"] = {
195604,
},
["Déploiement de trésor sans fin"] = {
195692,
},
["Vision de l’Aspect vert"] = {
195708,
},
["Invocation de poupée usée"] = {
195753,
},
["Invocation de statue de plumelune"] = {
195782,
},
["Faveur du Gardien des chemins"] = {
195806,
},
["Rossignol orné de joyaux"] = {
195809,
},
["Ambre profond mortel"] = {
195848,
},
["Azsunite rapide"] = {
195849,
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
196067,
},
["Voie d’Elothir"] = {
195949,
},
["Poches inviolables"] = {
195991,
},
["Amitié miniature"] = {
195994,
},
["Voleur authentique"] = {
196000,
},
["Felo’melorn"] = {
196023,
},
["Purification de l’âme"] = {
323436,
},
["Prise de contrôle"] = {
196184,
367983,
},
["Vigueur impie"] = {
428921,
},
["Étreinte de Zanzil"] = {
196342,
},
["Barde en cuir de peau-roche"] = {
196648,
208705,
},
["Miracle divin"] = {
226277,
},
["Lumière dans les ténèbres"] = {
196415,
},
["Retirer le pistage"] = {
196417,
},
["A Haut-Soleil"] = {
196420,
},
["Sacrifice éternel"] = {
196423,
},
["Retirer les tomes"] = {
196431,
196433,
196435,
196436,
},
["Lamepoing"] = {
196446,
},
["Cor d’écuyer en argent"] = {
196454,
},
["Percer une bulle sashj’tar"] = {
196494,
},
["Balise de lumière stellaire"] = {
196535,
},
["Magie volatile"] = {
215857,
},
["Œil cristallin d’Undravius"] = {
196583,
},
["Invalidation"] = {
315277,
315281,
315282,
},
["Purge de la corruption"] = {
196669,
},
["Esprit d’Eche’ro"] = {
196681,
},
["Image divine"] = {
336400,
},
["Fabriquer un cerf-volant corne-céleste"] = {
196757,
},
["Cerf-volant corne-céleste abandonné"] = {
196759,
},
["Cerf-volant corne-céleste plumeroc"] = {
196768,
},
["Générateur de diablotins"] = {
196777,
},
["Invocation de carpe"] = {
196792,
},
["Majesté du noble-bois"] = {
196847,
},
["Aura de pierre de démon"] = {
196904,
},
["Tir de bestioles"] = {
196974,
},
["Lancer le scénario de Mardum"] = {
197118,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Arrache-tripes"] = {
266937,
},
["Pied de biche"] = {
197257,
},
["Lien de Hati"] = {
197344,
},
["Spécialité des Tonnebière"] = {
197373,
},
["Armes aiguisées"] = {
197382,
},
["Force d’âme"] = {
309525,
},
["Auspice funeste"] = {
205755,
},
["Extinction de flamme"] = {
272332,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Trait nécrotique"] = {
329041,
},
["Posture de la montagne"] = {
214423,
},
["Grand festin de Valhallas"] = {
198643,
},
["Achever la quête"] = {
295644,
},
["Lance de poison"] = {
205736,
},
["Pisto-crâne de transfert"] = {
198991,
199005,
},
["Pisto-crâne tactique"] = {
198992,
199006,
},
["Pisto-crâne à verrou"] = {
198993,
199007,
},
["Pisto-crâne renforcé"] = {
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
198999,
199013,
200271,
},
["Charge de poudre à canon"] = {
199000,
199014,
200285,
202039,
},
["Fusil à pompe lance-bandages"] = {
199001,
199015,
200287,
},
["Pisto-sac"] = {
199002,
199016,
199059,
},
["Auto-marteau"] = {
199003,
199017,
199109,
},
["Pylône de détection des échecs"] = {
199004,
199018,
199115,
},
["Pisto-bottes"] = {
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
210696,
},
["Module de saccage-o-bot : mode Générateur de tunnel spatiotemporel"] = {
198983,
},
["Module de Reeves : mode Réparations"] = {
198984,
200087,
},
["Module de Reeves : mode Détection des échecs"] = {
198985,
200106,
},
["Module de Reeves : mode Feux d’artifice"] = {
200144,
},
["Module de Reeves : mode Distribution d’en-cas"] = {
200145,
},
["Module de Reeves : mode Bling-bling"] = {
198989,
200146,
},
["Module de Reeves : mode Combat piloté"] = {
200148,
},
["Sceptre de Toryl"] = {
199200,
},
["Pierre de lune supérieure"] = {
199296,
},
["Création d’une pierre de portail de la Légion supérieur"] = {
199300,
},
["Activation du portail supérieur"] = {
222032,
},
["Invocation d’un tourbillon"] = {
199307,
},
["Absorption de charge"] = {
199404,
},
["Trésors de Suramar"] = {
199416,
},
["Courroux de consomption"] = {
337128,
},
["Al’burq"] = {
199502,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Obtention des Armes de la tempête"] = {
199859,
},
["Casque"] = {
441807,
},
["Pisteur véloce"] = {
441348,
441355,
441357,
},
["Récupération des Griffes d’Ursoc"] = {
199963,
},
["Tunnel spatiotemporel intra-Dalaran"] = {
199978,
},
["Œil d’Azzorok"] = {
200060,
},
["Invocation de Reeves"] = {
200061,
},
["Sang"] = {
1245001,
1245053,
1253221,
},
["Module de Reeves : mode Générateur de tunnel spatiotemporel"] = {
200149,
},
["Gueule-du-Damné"] = {
200152,
},
["Marque de la Première arcaniste"] = {
200170,
},
["Ichor cauchemardesque"] = {
222015,
},
["Nourri par les faibles"] = {
214224,
},
["Thas’dorah"] = {
200279,
},
["Pierre de soins de la Légion"] = {
200452,
},
["Vider le lièvre"] = {
200454,
},
["Améliorateur d’environnement sonique"] = {
200466,
210563,
},
["Recalibrage"] = {
303521,
363152,
},
["Délivrance de Tyr"] = {
200652,
214855,
},
["Forme d’araignée"] = {
462934,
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
["Zombification"] = {
389075,
},
["Cata Timewalking Marker"] = {
200812,
},
["Double éclat lunaire"] = {
200818,
},
["Rage des Valarjar"] = {
200845,
},
["Rage du dormeur"] = {
214844,
},
["Surcharge de bouclier"] = {
200858,
},
["Ivresse du sang"] = {
273420,
},
["Pierre de mort"] = {
324346,
324365,
},
["Babiole luisante de Globulle"] = {
201072,
},
["Saccageur temporel infini"] = {
201098,
},
["Sujet : Ritssyn Hargneflamme"] = {
201163,
},
["Sujet : Lulubelle Flopboum"] = {
201166,
},
["Lancer d’artéfact inestimable"] = {
434661,
},
["Simulateur d’Aile de mort"] = {
201179,
},
["Double frappe"] = {
384157,
},
["Ouverture…"] = {
382212,
},
["Lettre scellée"] = {
201253,
},
["Digne"] = {
201314,
},
["Pointe de l’épée de Brutarg"] = {
201348,
},
["Festin copieux"] = {
201351,
201515,
201542,
201562,
},
["Somptueux festin de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Planter la graine"] = {
201353,
},
["Jugement divin"] = {
201371,
},
["Fléau des démons"] = {
201404,
201407,
},
["Vision du Vide"] = {
201409,
},
["Jarret sel et poivre"] = {
201413,
201524,
201544,
},
["Rempart de pureté"] = {
201414,
},
["Démons intérieurs"] = {
337548,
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
["Application d’un baume de Ventefeuille"] = {
201583,
},
["Bacon"] = {
201676,
},
["Bacon croustillant"] = {
201683,
201684,
201685,
},
["Réapprendre les quêtes de minage"] = {
201696,
280519,
},
["Archéologie de Legion"] = {
201709,
},
["Clés de l’académie"] = {
201712,
},
["Attirail d’exploration sous-marine"] = {
201721,
},
["Flotteur remorqueur"] = {
201741,
231338,
},
["Lame de l’Empire noir"] = {
201780,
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
},
["Champiflottant"] = {
201803,
},
["Ongle de pied de Skrog"] = {
201804,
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
["Insecticide"] = {
201854,
},
["Ame assombrie"] = {
222207,
},
["Appel de l’essaim"] = {
1310082,
},
["Appel des profondeurs"] = {
290183,
},
["Tension de surface"] = {
1303626,
},
["Monticule de chair fraîche"] = {
201958,
},
["Prototype de pisto-crâne de Flintlocke"] = {
201963,
},
["Réactivation"] = {
201976,
},
["Compétence en pêche"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Déchirure gangrenée"] = {
202610,
},
["Pêche à la mouche vorace"] = {
202131,
},
["Métamorphose effroyable"] = {
202135,
},
["Ferveur du combat"] = {
1243871,
},
["Flamboiement stellaire"] = {
212463,
},
["Coup de pied surpuissant du buffle"] = {
361618,
397248,
397249,
397250,
},
["Manger du pop-corn"] = {
202432,
},
["Obtention de Sheilun, bâton des brumes"] = {
202435,
},
["Mascarade"] = {
202477,
},
["Balise de télémancie"] = {
202489,
230914,
298713,
},
["Invocation de Nomi"] = {
202510,
},
["Porte-destin"] = {
265162,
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
["Vision perçante"] = {
420845,
},
["Charger le cristal"] = {
202594,
},
["Baiser de vampire"] = {
215206,
},
["Malédiction des lames d’effroi"] = {
214862,
},
["Prototype de fusil à pompe lance-bandages - couverture"] = {
202686,
},
["Robustesse maudite"] = {
202745,
},
["Flétrissure de banshee"] = {
202762,
357595,
359180,
},
["Ouko Doukacque"] = {
202811,
},
["Vivacité de velours"] = {
202838,
},
["Souffle de Stellagosa"] = {
202840,
},
["Impulsion de drake du Néant"] = {
202847,
},
["Prototype de pisto-bottes"] = {
202851,
},
["Désespérance"] = {
202863,
},
["Invocation de ragéclat"] = {
202868,
},
["Afflux tellurique"] = {
202874,
},
["Rempart de Brise-tempête"] = {
202889,
},
["Bénédiction d’Uriah"] = {
202898,
},
["Soutien de Navarrogg"] = {
202904,
},
["Purification crin-de-rive"] = {
202909,
},
["Colère d’Elune"] = {
202911,
202916,
},
["Lancer la conversation"] = {
323934,
},
["Invocation de démon"] = {
463942,
},
["Sol contaminé"] = {
221803,
},
["Destruction de fragments"] = {
203051,
},
["Invocation de collecteur langue-de-wyrm"] = {
203101,
},
["Lancer une fiole"] = {
203104,
},
["Double dose"] = {
273007,
},
["Fureur de l’aigle"] = {
214848,
},
["Drog fort"] = {
203441,
},
["Lait de mammouth"] = {
203443,
},
["Création de déguisement"] = {
203449,
},
["Drog bleu"] = {
203451,
},
["Invocation d’un compagnon de beuverie"] = {
203472,
},
["Clé récupérée"] = {
203475,
},
["Drog allégé"] = {
203491,
},
["Pichet de drog"] = {
203501,
},
["Fureur de Neltharion"] = {
214872,
},
["Bling-bling de glace noire"] = {
203533,
},
["Générateur d’arc-en-ciel"] = {
203534,
},
["Cœur de l’essaim"] = {
364152,
},
["Énergie chaotique"] = {
214829,
},
["Chevalière noble en élémentium"] = {
203657,
},
["Homme-fusée"] = {
203711,
},
["Dissipation d’illusions"] = {
230392,
},
["Pennon honorable"] = {
203808,
},
["Somnolent"] = {
427044,
},
["Un lapin tiré du chapeau"] = {
239560,
},
["Anneau éternel au diamant noir"] = {
203820,
},
["Pennon prestigieux"] = {
203843,
},
["Pennon d'élite"] = {
203844,
},
["Pennon d'estime"] = {
203845,
},
["Prototype F"] = {
383668,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Marteau béni"] = {
362914,
397661,
397663,
397665,
},
["Bébé Winston"] = {
204148,
},
["Loup de guerre prestigieux"] = {
204166,
},
["Invocation d’une rune piège"] = {
204192,
},
["Sujet : Mog’dorg le Ratatiné"] = {
204547,
},
["Sujet : le grand Akazamzarak"] = {
204570,
},
["Éclats crépitants"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Combiner les pages"] = {
204888,
},
["Combiner les chapitres"] = {
204890,
},
["Vents funestes"] = {
214284,
335902,
},
["Déverrouillage d’une cache sashj’tar."] = {
204992,
},
["Torrent du Vide"] = {
214860,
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
["Main lourde d'Archavon"] = {
205144,
},
["Matrice d’impression de méca-lien"] = {
205154,
209646,
},
["Traînée de cendres"] = {
209122,
214083,
},
["Frappe du seigneur des Vents"] = {
214854,
},
["Écaille du Gardeterre"] = {
208571,
},
["Pilote"] = {
375266,
},
["Summon Guardian - Luron"] = {
205381,
},
["Faux d’Elune"] = {
205387,
},
["Don de Sheilun"] = {
214483,
},
["Epées de guerre de vaillance"] = {
205443,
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
["Pansement de campagne"] = {
205522,
},
["Fureur d’Odyn"] = {
214871,
},
["Griffe-Serre"] = {
208602,
},
["Manchettes aveuglantes de Toravon"] = {
205658,
},
["Pyrogénie d’Alythess"] = {
205678,
},
["Réceptacle des âmes"] = {
205702,
1250602,
},
["Rituel récurrent"] = {
205721,
},
["« Messire de Groopy »"] = {
205751,
},
["Corde de puissance de Lethtendris"] = {
205753,
},
["Chaperon de dédain éternel"] = {
205797,
},
["Barre énergétique ultra-concentrée"] = {
205798,
},
["Cuissards en os de Cliquettripes"] = {
205816,
},
["Bien lustré"] = {
205929,
},
["Appel de la Nature"] = {
206332,
336742,
},
["Chaîne de Thrayn"] = {
206338,
},
["Main de foi de Tyr"] = {
206380,
},
["Périple des Zann’esu"] = {
206397,
},
["Le Brise-guerre"] = {
206429,
},
["Flasque de gaz anesthésiant"] = {
206494,
},
["Prendre G’Hanir l’Arbre-mère corrompu"] = {
206859,
},
["Raquettes d’Ullr en plumes"] = {
206889,
},
["Prime de pétrichor"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Éruption du Vide"] = {
1310208,
},
["Conseil du Titan noir"] = {
207271,
},
["Dernier acte de Belo’vir"] = {
207277,
},
["Rugissement des sept lions"] = {
207280,
},
["Décalage temporel"] = {
225138,
},
["Pierre de sort de Kel’danath"] = {
207862,
},
["Déchirement d’âme"] = {
214740,
},
["Chef-d’œuvre de Xavaric"] = {
207428,
},
["Foulée d’Aggramar"] = {
207438,
1221407,
},
["Chevalière chatoyante"] = {
207523,
},
["Diadème de feu draconique de Darckli"] = {
207547,
},
["Transe d’An’juna"] = {
207555,
},
["Garde d'Uther"] = {
207558,
},
["G’Hanir, l’Arbre-mère"] = {
207560,
},
["Approfondir les connaissances de l’arme prodigieuse"] = {
207586,
},
["Ilterendi, joyau de la couronne de Lune-d’Argent"] = {
207587,
},
["Immortalité de Heathcliff"] = {
207599,
},
["Force de Ferren Marcus"] = {
207614,
},
["Don de la Val’kyr dorée"] = {
207628,
},
["Murmure des nathrezims"] = {
207633,
},
["Dissolution"] = {
335910,
},
["Cinidaria, le symbiote"] = {
207692,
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
["Augmentation du niveau d’objet"] = {
208142,
211996,
211997,
},
["Touché douloureux des jumelles"] = {
207721,
},
["Clé de Kalyndras"] = {
207745,
},
["Cœur de pierre d’Ayala"] = {
207767,
},
["Fureur de Fujieda"] = {
207775,
},
["Rage de Ceann-Ar"] = {
207779,
},
["Rituel des vents"] = {
207781,
},
["Flacon de la nuit solennelle"] = {
215224,
},
["Gantelets de Kakushan en écailles de tempête"] = {
207841,
},
["Intensité brûlante"] = {
215813,
},
["Larme pétrifiée d’Elune"] = {
207932,
},
["Edraith, liens d’Aglaya"] = {
207943,
},
["Contrôle"] = {
251385,
263791,
272689,
},
["Frappe noire de Sacrocingle"] = {
207952,
337111,
},
["Éclat de l’Exodar"] = {
207970,
},
["Œil du Néant distordu"] = {
207994,
},
["Eclipse de Katsuo"] = {
208045,
},
["Secret de Sephuz"] = {
208051,
234867,
},
["Couvre-bras d’assaut de Rhonin"] = {
208080,
},
["Stratagème intemporel"] = {
208091,
},
["Image de Kalec"] = {
208097,
},
["Toucher brûlant de Koralon"] = {
208099,
},
["Emprise de dame Vashj"] = {
208146,
},
["Draugr, ceinturon du roi éternel"] = {
208161,
},
["Pesanteur terrestre"] = {
208177,
},
["Le Capturêve d’émeraude"] = {
208190,
},
["Essence d’infusion"] = {
208191,
},
["Énergie gangrenée manipulée"] = {
208199,
},
["Mue de Nazjatar intacte"] = {
208207,
},
["Coups de fouet d’Ailuro"] = {
208209,
},
["Prescience de Norgannon"] = {
236373,
1221409,
},
["Prise de Cielsec"] = {
208219,
},
["Sagesse d’Aman’Thul"] = {
208220,
},
["Double détermination"] = {
208228,
},
["Essence de G’Hanir"] = {
214845,
},
["Promesse d’Elune, déesse de la lune"] = {
208283,
},
["Les Lames de guerre des Aldrachi"] = {
225107,
},
["Étreinte du Modeleur"] = {
208319,
},
["Écrin éternel d’Elize"] = {
208342,
},
["Volonté de Valeera"] = {
208402,
},
["Fureur déchaînée de Liadrin"] = {
208408,
},
["Marche du Satyre de l’ombre"] = {
208436,
},
["Invocation de bateau"] = {
258829,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Bandelettes de loofa"] = {
208681,
},
["Médaillon de gladiateur"] = {
277179,
336126,
},
["Duperie du seigneur de l'effroi"] = {
208692,
},
["Acrimonie d’Al’Akir"] = {
208699,
},
["Service de Fielsang"] = {
208706,
},
["Leçon de Razuvious"] = {
208713,
},
["Échos de la Grande Fracture"] = {
208722,
336215,
},
["Noyau chargé d’Emalon"] = {
208741,
},
["Rédemption de Nobundo"] = {
208763,
},
["Rééquilibreurs élémentaires"] = {
208776,
},
["Volonté nouvelle de Koltira"] = {
208782,
},
["Uvanimor le Disgracieux"] = {
208786,
},
["Masque de fête enchanté"] = {
208824,
},
["Démence de Streten"] = {
208821,
},
["Stabilisateurs bioniques mo’arg"] = {
208826,
},
["Colère des demi-géants"] = {
208827,
},
["Breuvage impérial de Gai Plin"] = {
208837,
},
["Lire"] = {
278436,
},
["Cenedril, réflecteur de haine"] = {
208842,
},
["Aigreur sin’dorei"] = {
208868,
},
["Observation fondamentale"] = {
208878,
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
["Création de poussière de trahison"] = {
208889,
},
["Déni des demi-géants"] = {
208892,
},
["Souliers de Marchesoir"] = {
208895,
},
["Menottes de carnage de Mannoroth"] = {
208908,
},
["Vue de la sentinelle"] = {
208912,
},
["Racines de Shaladrassil"] = {
233665,
},
["Sacrifice de Loramus Thalipedes"] = {
209002,
},
["Insigne de Ravenholdt"] = {
209041,
},
["Consomption de Thal’kiel"] = {
209046,
},
["Temps accéléré"] = {
361428,
415089,
},
["Œil de Tyr"] = {
209202,
214856,
},
["Dissipation des ombres"] = {
1227652,
},
["Entraves de Bryndaor"] = {
209228,
},
["Manchon de corne à boire"] = {
209256,
},
["Kilt mystique du maître des runes"] = {
209280,
},
["Corde d’infinité"] = {
209311,
281263,
},
["Purchase the Book Credit"] = {
209321,
},
["Folie des grandeurs"] = {
209354,
},
["Intuition d’Oneth"] = {
209405,
},
["Remède crin-de-rive"] = {
209418,
},
["Protège-poignets détrempés de Vertepeau"] = {
209420,
},
["Banderoles du roi-soleil"] = {
209450,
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
["Étriers en démonium"] = {
209563,
209564,
},
["Brise-guerre"] = {
214870,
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
["Bouée en tellurium"] = {
209645,
},
["Maelström tranchant"] = {
214980,
},
["Sharas’dal, sceptre des marées"] = {
209684,
},
["Crocs du Dévoreur"] = {
209816,
},
["Clé de la porte de la cellule"] = {
210097,
},
["Garde de Vérité"] = {
210132,
},
["Disparition de glyphe"] = {
210212,
},
["Mélange de pigments"] = {
210267,
},
["Poudre fermepatte"] = {
210276,
},
["Glyphe du caméléon farouche"] = {
225532,
},
["Le caméléon farouche"] = {
210334,
},
["Floraison automnale"] = {
210343,
},
["Suis-moi, adorable petite créature"] = {
210390,
},
["Breuvage du rêve d’Ysera"] = {
210427,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Dynamisation de gardien"] = {
210523,
},
["Mande-flots de prétorien"] = {
210604,
},
["Focalisateur de Jonat l’Ancien"] = {
210606,
},
["Chants de bataille"] = {
210608,
210653,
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
["Totem d’orage"] = {
304673,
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
["Rejeton rouge"] = {
210690,
},
["Rejeton de ligne tellurique"] = {
210691,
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
["Frénésie d’Ashamane"] = {
214843,
},
["Marque d’Aluneth"] = {
214849,
},
["T’uure"] = {
210733,
},
["Cosse cauchemardesque"] = {
210766,
},
["Souillure de Razelikh"] = {
210840,
337544,
},
["Drapés d’Achérus"] = {
210852,
},
["Gardien serpent de Vol’jin"] = {
210858,
},
["Espauliers de maître des runes"] = {
210867,
},
["Kirel Narak"] = {
210970,
},
["Spallières en pierre d’obsidienne"] = {
210992,
},
["Masque d’image miroir"] = {
211006,
},
["Poussière de fée"] = {
323695,
},
["50 doses de mana ancestral"] = {
211161,
222929,
},
["Verre d’arquevin"] = {
211171,
},
["Restitution de l’archevêque Benedictus"] = {
211317,
},
["Al’maiesh, corde de l’espoir"] = {
211435,
},
["Solitude"] = {
221837,
},
["Regard de la justice"] = {
211557,
},
["Pétards enchantés"] = {
211613,
},
["Explosion putride"] = {
347047,
},
["Récupération du Crâne du Man’ari"] = {
211766,
},
["Lames du chaos"] = {
214796,
},
["Mélange d’encres"] = {
211808,
},
["Glyphe du sauveur flamboyant"] = {
225560,
},
["Sauveur flamboyant"] = {
211830,
},
["Main d’argent"] = {
211838,
},
["Glyphe de l’œil de l’inquisiteur"] = {
225554,
},
["Œil de l’inquisiteur"] = {
211900,
},
["Aluneth"] = {
211954,
},
["Affaires de brasseur"] = {
211972,
},
["Choc des Titans"] = {
212009,
},
["Unisson"] = {
212123,
},
["Marche de la légion"] = {
212132,
},
["Odr, châle des Ymirjars"] = {
212172,
337163,
},
["Sceau de nécrofantaisie"] = {
212216,
},
["Qa’pla, ordre de combat en érédun"] = {
212278,
336830,
},
["Griffe du prédateur dominant"] = {
212329,
},
["Glyphe du trident"] = {
225543,
},
["Trident"] = {
212343,
},
["Glyphe du crochet"] = {
225541,
},
["Crochet"] = {
212355,
},
["Breuvage d’Hiro"] = {
212400,
},
["Glyphe d’arachnophobie"] = {
225535,
},
["Arachnophobie"] = {
212408,
},
["Glyphe des némésis de Nesingwary"] = {
225536,
},
["Némésis de Nesingwary"] = {
212411,
},
["Glyphe de fusée antigravité gobeline"] = {
225539,
},
["Fusée antigravité gobeline"] = {
212452,
},
["Création de gangrerune empyréenne"] = {
212510,
},
["Glyphe de glace fissurée"] = {
225522,
},
["Glace fissurée"] = {
212525,
},
["Glace carbonique"] = {
212527,
},
["Bottines malicieuses de Thraxi"] = {
212539,
},
["Bottines de trappeur de Nesingwary"] = {
212574,
},
["Raptor spectral"] = {
212633,
},
["Gravillons"] = {
212634,
},
["Glyphe de gravillons"] = {
225552,
},
["Glyphe de lueur vacillante"] = {
225551,
},
["Lueur vacillante"] = {
212637,
},
["Reine"] = {
212643,
},
["Illumination de Dalaran"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Tuer le messager"] = {
212750,
},
["Offrir du vin"] = {
212781,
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
["Pierre de combat humanoïde immaculée"] = {
212866,
},
["Estropieuses flamboyantes"] = {
212875,
},
["Champ chatoyant"] = {
212908,
},
["Force de Sal’salabim"] = {
212935,
},
["Désigner pour assassinat"] = {
212952,
},
["Lamentation de Lana’thel"] = {
212974,
},
["Récupération des crocs d’Ashamane"] = {
212994,
},
["Retenue de Varo’then"] = {
213014,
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
["Toucher interdit du maître caché"] = {
213112,
},
["Veuve croc-de-sang"] = {
213115,
},
["Infernal du Brasier infernal"] = {
213134,
},
["Saumehel, corde du maraudeur des brumes"] = {
213154,
},
["Scrutesang prédateur"] = {
213158,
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
["Dévoreur lige-acier"] = {
213209,
},
["Recrue de la Société empyréenne"] = {
213226,
},
["Pierre de faille instable"] = {
213258,
},
["Couchage pour mascotte"] = {
213337,
},
["Grand noble-bois du Nord"] = {
213339,
},
["Infernal cœur-de-braise"] = {
213349,
},
["Infernal givréclat"] = {
213350,
},
["Justice absolue d’Akainu"] = {
213359,
},
["Intoxication alimentaire"] = {
213416,
217846,
},
["Domination de démon"] = {
213463,
},
["Lancer de glande séricigène"] = {
213481,
},
["Création de rossignols"] = {
213485,
},
["Pierre de combat immaculée"] = {
213521,
},
["Breuvage de vivacité"] = {
213664,
224551,
},
["Frappe prudente"] = {
213712,
},
["Création d’un mastodonte bleu"] = {
213792,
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
["Invocation d’un mastodonte bleu"] = {
213810,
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
["Harnais de chien du magma gangrené"] = {
213916,
},
["Offrande de sang"] = {
213918,
},
["Déverrouillage de portail"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Bombe pesticide"] = {
214066,
},
["Message codé"] = {
214079,
218892,
},
["Pacte de sang du Trompeur"] = {
214131,
},
["Antitoxine du Néant"] = {
214140,
},
["Bombe de vortex"] = {
224158,
},
["Voyage spirituel"] = {
214147,
},
["Malédiction ultime de Kazaak"] = {
214225,
},
["Orage tempétueux"] = {
214260,
},
["Sceau d’invocation supérieure de Wilfred"] = {
214345,
337020,
},
["Essence cauchemardesque"] = {
214349,
},
["Corps cristallin"] = {
214366,
},
["Puissance de Magtheridon"] = {
214403,
},
["Flammes asphyxiantes"] = {
214449,
},
["Cristal tellurique radieux"] = {
214482,
},
["Corde de Maiev, prêtresse de la Lune"] = {
214484,
},
["Entraves d’exercice de la famille Zodyck"] = {
214569,
},
["Skjoldr, sanctuaire d’Ivagont"] = {
214576,
},
["Poigne de Xalan le Redouté"] = {
214620,
},
["Robustesse du seigneur de guerre"] = {
214622,
},
["Inspiration de Dejahna"] = {
214633,
281456,
},
["Éclair d’ébène"] = {
214851,
},
["Bandage béni"] = {
214689,
259483,
},
["Étreinte de Phyrix"] = {
234689,
},
["Frissébène"] = {
214775,
},
["Saumefond benthique"] = {
214791,
},
["Pyroponey XL"] = {
214814,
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
["Rite de déliement"] = {
214953,
},
["Fourreau de givre"] = {
214962,
},
["Bulle gazeuse"] = {
214971,
},
["Viscères magiques"] = {
215043,
},
["Vague de l’ombre"] = {
215089,
},
["Chute des murs"] = {
215057,
},
["Ordre de Tak’theritrix"] = {
215068,
},
["Conducteur de destinée"] = {
215090,
},
["Vertèbres de Naj’entus"] = {
215096,
},
["Lancer de javelot"] = {
311792,
373924,
},
["Les Régicides"] = {
215112,
},
["Gelée coagulante"] = {
215120,
},
["Régurgitation fétide"] = {
215127,
},
["Stabilisation"] = {
247414,
435393,
},
["Regard acéré de Raddon"] = {
215149,
},
["Hippogriffe oublié depuis longtemps"] = {
215159,
},
["Vigueur du dieu du tonnerre"] = {
215176,
},
["Gemme étrange"] = {
215193,
},
["Toile phasée"] = {
215196,
},
["Collecte d’eau arcanique"] = {
215207,
},
["Dernier souffle d’Anund"] = {
215209,
},
["Voile du Naglfar"] = {
215247,
},
["Séduction de mère Shahraz"] = {
236523,
},
["Échos fragiles"] = {
215266,
},
["Application"] = {
298668,
},
["Caisse anodine"] = {
215329,
},
["Effondrement d’ombre"] = {
215467,
},
["Ensemble : armure de plaques du gladiateur brutal"] = {
215490,
238953,
},
["Armement de combattant de Draenor"] = {
215536,
},
["Tombaile ouvragée"] = {
215545,
},
["Ralezan"] = {
215558,
},
["Chouette pygmée"] = {
215560,
},
["Création d’amplificateur arcanique"] = {
215740,
},
["Rejeton de Serpentrix"] = {
215745,
},
["Agenceur de particules"] = {
215751,
},
["Petey"] = {
215757,
},
["Flamécaille"] = {
215767,
},
["Marées hautes"] = {
242458,
},
["Matriarche des diablotins - Formation - Diablotin aléatoire"] = {
215892,
},
["Énergie volatile"] = {
230236,
},
["Pierre de soins d’Irâme"] = {
215909,
},
["Baguette de Khadgar v2"] = {
215910,
},
["Bottes d’efficacité"] = {
215915,
},
["Tenue de pirate d’urgence"] = {
215916,
},
["Livre d’insultes légèrement mâchouillé"] = {
215935,
},
["Alanguir l’âme"] = {
215936,
},
["Voie du Valarjar"] = {
215956,
},
["Curiosité de Xavier"] = {
215957,
},
["Aura d’objet"] = {
216042,
},
["Ensemble : cotte de mailles de la Croisade écarlate"] = {
216045,
},
["Ensemble : armure d’écailles de la Croisade écarlate"] = {
216046,
},
["Persévérance du martyr d’ébène"] = {
216059,
},
["Ecureuil-bombe mécanique"] = {
216085,
},
["Focalisateur de rituel"] = {
346447,
},
["Main-d’Argent"] = {
216318,
},
["Ragoût de pommes de terre"] = {
216333,
},
["Plat de côtelettes"] = {
216347,
},
["Bombardement arcanique"] = {
332892,
},
["« Troisième souffle »"] = {
216431,
},
["Potion d’eau salée"] = {
216468,
},
["Pari de la flamme noire"] = {
216506,
},
["Lunettes Synthébière XL"] = {
216526,
},
["Ensemble : armure de plaques du gladiateur belliqueux"] = {
216541,
216542,
},
["Ensemble : armure du gladiateur belliqueux en plaques d’effroi"] = {
216543,
216544,
},
["Ensemble : armure du gladiateur belliqueux en écailles"] = {
216545,
216546,
},
["Ensemble : armure du gladiateur belliqueux en mailles annelées"] = {
216547,
216548,
},
["Ensemble : cotte d’anneaux du gladiateur belliqueux"] = {
216549,
216550,
},
["Ensemble : armure du gladiateur belliqueux en peau de dragon"] = {
216551,
216552,
},
["Ensemble : armure du gladiateur belliqueux en peau-de-fer"] = {
216553,
216554,
},
["Ensemble : armure du gladiateur belliqueux en cuir"] = {
216555,
216556,
},
["Ensemble : armure du gladiateur belliqueux en soie"] = {
216557,
216558,
},
["Ensemble : armure du gladiateur belliqueux en satin"] = {
216559,
216560,
},
["Ensemble : armure du gladiateur belliqueux en tisse-gangrène"] = {
216561,
216562,
},
["Ensemble : cotte d’anneaux du combattant primordial"] = {
216565,
216566,
},
["Ensemble : armure du combattant primordial en peau de dragon"] = {
216567,
216568,
},
["Ensemble : armure du combattant primordial en plaques d’effroi"] = {
216569,
216570,
},
["Ensemble : armure du combattant primordial en tisse-gangrène"] = {
216571,
216572,
},
["Ensemble : armure du combattant primordial en peau-de-fer"] = {
216573,
216574,
},
["Ensemble : armure du combattant primordial en cuir"] = {
216575,
216576,
},
["Ensemble : armure de plaques du combattant primordial"] = {
216577,
216578,
},
["Ensemble : armure du combattant primordial en mailles annelées"] = {
216579,
216580,
},
["Ensemble : armure du combattant primordial en satin"] = {
216581,
216582,
},
["Ensemble : armure du combattant primordial en écailles"] = {
216583,
216584,
},
["Ensemble : armure du combattant primordial en soie"] = {
216585,
216586,
},
["Ensemble : cotte d’anneaux du gladiateur primordial"] = {
216587,
216588,
},
["Ensemble : armure du gladiateur primordial en peau de dragon"] = {
216589,
216590,
},
["Ensemble : armure du gladiateur primordial en plaques d’effroi"] = {
216591,
216592,
},
["Ensemble : armure du gladiateur primordial en tisse-gangrène"] = {
216593,
216594,
},
["Ensemble : armure du gladiateur primordial en peau-de-fer"] = {
216595,
216596,
},
["Ensemble : armure du gladiateur primordial en cuir"] = {
216597,
216598,
},
["Ensemble : armure de plaques du gladiateur primordial"] = {
216599,
216600,
},
["Ensemble : armure du gladiateur primordial en mailles annelées"] = {
216601,
216602,
},
["Ensemble : armure du gladiateur primordial en satin"] = {
216603,
216604,
},
["Ensemble : armure du gladiateur primordial en écailles"] = {
216605,
216606,
},
["Ensemble : armure du gladiateur primordial en soie"] = {
216607,
216608,
},
["Ensemble : cotte d’anneaux du combattant belliqueux"] = {
216610,
216611,
},
["Ensemble : armure du combattant belliqueux en peau de dragon"] = {
216612,
216613,
},
["Ensemble : armure du combattant belliqueux en plaques d’effroi"] = {
216614,
216615,
},
["Ensemble : armure du combattant belliqueux en tisse-gangrène"] = {
216616,
216617,
},
["Ensemble : armure du combattant belliqueux en peau-de-fer"] = {
216618,
216619,
},
["Ensemble : armure du combattant belliqueux en cuir"] = {
216620,
216621,
},
["Ensemble : armure de plaques du combattant belliqueux"] = {
216622,
216623,
},
["Ensemble : armure du combattant belliqueux en mailles annelées"] = {
216624,
216625,
},
["Ensemble : armure du combattant belliqueux en satin"] = {
216626,
216627,
},
["Ensemble : armure du combattant belliqueux en écailles"] = {
216628,
216629,
},
["Ensemble : armure du combattant belliqueux en soie"] = {
216630,
216631,
},
["Ensemble : cotte d’anneaux du combattant farouche"] = {
216632,
216633,
},
["Ensemble : armure du combattant farouche en peau de dragon"] = {
216634,
216635,
},
["Ensemble : armure du combattant farouche en plaques d’effroi"] = {
216636,
216637,
},
["Ensemble : armure du combattant farouche en tisse-gangrène"] = {
216638,
216639,
},
["Ensemble : armure du combattant farouche en peau-de-fer"] = {
216640,
216641,
},
["Ensemble : armure du combattant farouche en cuir"] = {
216642,
216643,
},
["Ensemble : armure de plaques du combattant farouche"] = {
216644,
216645,
},
["Ensemble : armure du combattant farouche en mailles annelées"] = {
216646,
216647,
},
["Ensemble : armure du combattant farouche en satin"] = {
216648,
216649,
},
["Ensemble : armure du combattant farouche en écailles"] = {
216650,
216651,
},
["Ensemble : armure du combattant farouche en soie"] = {
216652,
216653,
},
["Ensemble : cotte d’anneaux du gladiateur farouche"] = {
216654,
216655,
},
["Ensemble : armure du gladiateur farouche en peau de dragon"] = {
216656,
216657,
},
["Ensemble : armure du gladiateur farouche en plaques d’effroi"] = {
216658,
216659,
},
["Ensemble : armure du gladiateur farouche en tisse-gangrène"] = {
216660,
216661,
},
["Ensemble : armure du gladiateur farouche en peau-de-fer"] = {
216662,
216663,
},
["Ensemble : armure du gladiateur farouche en cuir"] = {
216664,
216665,
},
["Ensemble : armure de plaques du gladiateur farouche"] = {
216666,
216667,
},
["Ensemble : armure du gladiateur farouche en mailles annelées"] = {
216668,
216669,
},
["Ensemble : armure du gladiateur farouche en satin"] = {
216670,
216671,
},
["Ensemble : armure du gladiateur farouche en écailles"] = {
216672,
216673,
},
["Ensemble : armure du gladiateur farouche en soie"] = {
216674,
216675,
},
["Arsenal : armes du combattant primordial"] = {
216729,
216730,
},
["Arsenal : armes du combattant belliqueux"] = {
216731,
216732,
},
["Arsenal : armes du combattant farouche"] = {
216733,
216734,
},
["Arsenal : armes du gladiateur primordial"] = {
216735,
216736,
},
["Arsenal : armes du gladiateur farouche"] = {
216738,
216739,
},
["Arsenal : armes du gladiateur belliqueux"] = {
216740,
216741,
},
["Potion de défiance"] = {
216802,
},
["Potion d'invisibilité banale"] = {
216805,
},
["Potion de sens amplifiés"] = {
216810,
},
["Boisseau de pommes"] = {
216827,
},
["Sédatif temporel"] = {
216867,
},
["Flacon de mana de Kel’danath"] = {
216918,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Réanimation d’une goule"] = {
217050,
},
["Tome des illusions : Azeroth"] = {
217151,
},
["Glissement lunaire"] = {
217153,
281521,
},
["Démêlage"] = {
217165,
},
["Tome des illusions : Outreterre"] = {
217171,
},
["Tome des illusions : Norfendre"] = {
217172,
},
["Tome des illusions : Cataclysme"] = {
217173,
},
["Tome des illusions : Seigneurs élémentaires"] = {
217174,
},
["Tome des illusions : Pandarie"] = {
217175,
},
["Tome des illusions : Secrets des Pandashan"] = {
217177,
217651,
},
["Tome des illusions : Draenor"] = {
217180,
217655,
},
["Jeune pastenague"] = {
217218,
},
["Illusion : Éclat solaire"] = {
217257,
},
["Illusion : Ame de givre"] = {
217258,
},
["Illusion : Garde lame"] = {
217261,
},
["Illusion : Colosse"] = {
217265,
},
["Illusion : Marque d’Ombrelune"] = {
217267,
},
["Illusion : Marque de la Main-Brisée"] = {
217269,
},
["Illusion : Marque de l’Orbite-Sanglante"] = {
217270,
},
["Illusion : Marque de Rochenoire"] = {
217271,
},
["Foudroiement"] = {
376238,
},
["Illusion : Cauchemar"] = {
217435,
},
["Illusion : Chronos"] = {
217440,
},
["Illusion : Givre mortel"] = {
217453,
},
["Spiritueux spirituel"] = {
217461,
},
["Regard de Collidus le Guetteur-Dimensionnel"] = {
217473,
},
["Bière de garde orageuse"] = {
217481,
},
["Bock gordok"] = {
217489,
},
["Fragment de la prison du Traître"] = {
217496,
},
["Brune scintillante"] = {
217498,
},
["Bière rouge sang de Mannoroth"] = {
217504,
},
["Piliers de la Porte des ténèbres"] = {
217519,
337065,
},
["Chapeau de bizut mystique"] = {
217597,
},
["Broyage de cristal"] = {
217613,
},
["Baudrier hivernal d’Ovyd"] = {
217634,
},
["Solliciter la présence du maître"] = {
217668,
},
["Lancer de saucisse"] = {
217685,
},
["Rafraîchissements invoqués de Meryl"] = {
217687,
},
["Célèbre chapeau à saucisses de Gravil Natte-d’Or"] = {
217708,
},
["Cape de gangreflammes"] = {
217735,
},
["Illusion : Rune de Trancheglace"] = {
217776,
},
["Récupération de Fu Zan"] = {
217814,
},
["Appât hypermagnétique"] = {
217835,
},
["Sardine auriphage"] = {
217836,
},
["Goutte de colle très collante"] = {
217837,
},
["Générateur de micro-vortex"] = {
217838,
},
["Cristal à souhaits"] = {
217839,
},
["Liant alchimique"] = {
217840,
},
["Baguette de siphonnage"] = {
217841,
},
["Etoile de mer au bout d’un fil"] = {
217842,
},
["Tout petit appareil de saisie"] = {
217844,
},
["Costume exquis : « Grommash »"] = {
217917,
},
["Portail de poche pour mascottes"] = {
218078,
},
["Costume de banshee"] = {
218131,
},
["Effondrement solaire"] = {
225134,
},
["Déverrouillage de berserker flétri"] = {
218195,
},
["Drainer l’énergie"] = {
293024,
},
["Éclat de tellurium apaisant"] = {
218252,
},
["Bague de murmures calmants"] = {
218254,
},
["Déverrouillage d’enragé de mana"] = {
218259,
},
["Déverrouillage de sort-voyant"] = {
218270,
},
["Déverrouillage de mande-étoiles"] = {
218271,
},
["Friandise pour familier inquiétante"] = {
218279,
},
["Accroche la bouée"] = {
218377,
},
["Frappes récursives"] = {
225135,
},
["Esprit d’aigle"] = {
218513,
},
["Coup d’enclume"] = {
401306,
},
["J’ai une pince !"] = {
218538,
},
["J’ai une carapace !"] = {
218540,
},
["J’ai de l’huile !"] = {
218541,
},
["J’ai du sable !"] = {
218542,
},
["Ensemble : armure de plaques gangreforgée"] = {
218766,
},
["Ensemble : cotte de mailles gangrenées"] = {
218767,
},
["Ensemble : armure du suaire gangrené en cuir"] = {
218768,
},
["Ensemble : armure gangrimprégnée en étoffe"] = {
218769,
},
["Gangreforge"] = {
218772,
},
["Veille lancétoile"] = {
218844,
},
["Appât arcanique"] = {
218861,
},
["Glyphe de carapace cramoisie"] = {
225525,
},
["Carapace cramoisie"] = {
218983,
},
["Glyphe de carapace gelée"] = {
225524,
},
["Carapace gelée"] = {
218991,
},
["Marque de la sentinelle"] = {
219064,
},
["Glyphe du chemin forestier"] = {
225533,
},
["Chemin forestier"] = {
219094,
},
["12e anniversaire de WoW"] = {
219159,
},
["Glyphe de l’étable redoutable"] = {
225538,
},
["Etable redoutable"] = {
219184,
},
["Glyphe de bestiolifice"] = {
225550,
},
["Bestiolifice"] = {
219214,
},
["Piqué de l’aigle"] = {
390241,
},
["Grimoire de la Shivarra"] = {
219437,
225556,
},
["Grimoire du Seigneur du Vide"] = {
219446,
},
["Grimoire de l’abyssal"] = {
219460,
225553,
},
["Grimoire du garde-courroux"] = {
219468,
225559,
},
["Œil clos"] = {
254568,
},
["Éclair crépitant du Buffle"] = {
219511,
},
["Éclair crépitant de la Grue"] = {
219514,
},
["Insigne des Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insigne des Tisse-Rêves"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insigne de la cour de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insigne de la tribu de Haut-Roc"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insigne des Gardiennes"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insigne des Souffrenuit"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glyphe de grâce de Yu’lon"] = {
225547,
},
["Grâce de Yu’lon"] = {
219558,
},
["Calcination"] = {
219594,
},
["Glyphe de calcination"] = {
225546,
},
["Glyphe de métamorphose monumentale"] = {
225545,
},
["Métamorphose monumentale"] = {
219632,
},
["Oubli fantomatique"] = {
219670,
},
["Glyphe de bang éclair"] = {
225549,
},
["Crâne de démon"] = {
219708,
},
["Ames touchées par la magie gangrenée"] = {
219714,
},
["Glyphe d’âmes touchées par le mana"] = {
225529,
},
["Ames touchées par le mana"] = {
219746,
},
["Sort de couverture - branche cristallisée"] = {
219773,
},
["Sceptre de Sargeras"] = {
219839,
},
["Lumière d’A’dal"] = {
219840,
},
["Cristal de focalisation gangrené"] = {
219871,
},
["Plantation de graine onirique"] = {
224471,
},
["Banquet des Entrailles"] = {
220021,
},
["Harnais de ralezan"] = {
220123,
},
["Ailes sables"] = {
220158,
},
["Bananes d’or"] = {
220181,
},
["Invocation de rejeton de Lumière"] = {
220193,
},
["Plan directeur"] = {
220195,
},
["Harnais de ralezans"] = {
220229,
},
["Glyphe d’ailes gangrenées"] = {
225527,
},
["Ailes gangrenées"] = {
220230,
},
["Ailes en lambeaux"] = {
220231,
},
["Jeunes tortues de guerre mutantes"] = {
220236,
},
["Appât gangrené"] = {
220237,
},
["Glyphe d’ennemis gangrenés"] = {
225528,
},
["Ennemis gangrenés"] = {
220241,
},
["Glyphe d’ennemis dans l’ombre"] = {
225530,
},
["Ennemis dans l’ombre"] = {
220245,
},
["Chasse-crocos"] = {
220253,
},
["Sifflet à hurleuses"] = {
220260,
},
["Contrat d’asservissement de diablotin"] = {
220265,
},
["Contrat des Filles de la Veuve"] = {
220266,
},
["Baguette de mana sauvage"] = {
220273,
},
["Glyphe d’ardeur épuisante"] = {
225548,
},
["Invocation de sans-visage"] = {
220287,
},
["Essence de la Lumière"] = {
220356,
},
["Résolution d’énigme"] = {
228214,
},
["Attirer Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Tapis de selle totem-de-sang"] = {
220510,
220511,
},
["Émanation des vents"] = {
220584,
},
["Anima des âmes grouillante"] = {
220645,
},
["Runes de l’assombrissement"] = {
220651,
},
["Le crochet de Fauchemoelle"] = {
220655,
},
["Simulacre de Marche-mort"] = {
220658,
},
["Rempart du Gardien de fer"] = {
220662,
},
["La fleur solaire"] = {
220663,
},
["Chaussures lisses"] = {
220664,
},
["Poudre de fumée"] = {
220665,
},
["Plume de l’Esprit de la lune"] = {
220670,
},
["Marque du gardien de la clairière"] = {
220676,
},
["Gland de l’Eternel"] = {
220679,
},
["Desseins du grand architecte"] = {
220681,
},
["Couteaux débilitants"] = {
220682,
},
["Notes de Syriel Tombecroissant : Garde-corbeau"] = {
220683,
},
["Dernier souffle de la forêt"] = {
220684,
},
["Charge du mérinomancien"] = {
220688,
},
["Le dessein des astres"] = {
220690,
},
["Cristal semperardent"] = {
220691,
},
["Légende du roi-singe"] = {
220692,
},
["Souffle du serpent immortel"] = {
220693,
},
["Poing-de-Tempête"] = {
220694,
},
["Secrets perdus du gardien"] = {
220696,
},
["Etincelle de l’exarque déchu"] = {
220699,
},
["Cœur de la Corruption"] = {
220701,
},
["Écrits de la fin"] = {
220703,
},
["Bâton des Luminés"] = {
220705,
224310,
},
["Griffe de N’Zoth"] = {
220706,
},
["Le cryptogramme des os brisés"] = {
220708,
},
["Tome des venins surnaturels"] = {
220709,
},
["Codex perdu des Amani"] = {
220710,
},
["Masse de guerre de Shirvallah"] = {
220712,
},
["Anneau de la reine noyée"] = {
220715,
},
["Rite de l’Exécutrice"] = {
220718,
},
["Visage du premier Éveilleur"] = {
220724,
},
["Page du journal d’Aponi"] = {
220726,
},
["Le joyau ardent de Sargeras"] = {
220729,
},
["Strom’kar, le Brise-Lame"] = {
220731,
},
["Les tueurs de dragons"] = {
220732,
228132,
},
["Sang ardent du Brise-Monde"] = {
220734,
},
["Parchemin de téléportation : Ravenholdt"] = {
220746,
},
["Téléportation : Niskara"] = {
220767,
},
["Veille"] = {
382416,
},
["Caisse suspecte"] = {
220856,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Effroi"] = {
341492,
},
["Mana résiduel"] = {
230140,
},
["Invocation de Timolain"] = {
221259,
},
["Paire de lunettes miniature"] = {
221346,
},
["Terradiance"] = {
221477,
},
["Incantation"] = {
221628,
},
["Cri des morts - création d’un soldat aléatoire"] = {
221518,
},
["Breuvage leste-patte"] = {
221526,
},
["Breuvage de chante-ciel"] = {
221543,
},
["Breuvage du cœur vaillant"] = {
221544,
},
["Breuvage gastrobulle"] = {
221545,
},
["Breuvage oxygénant"] = {
221547,
},
["Breuvage marche-flots"] = {
221548,
},
["Breuvage pied plume"] = {
221549,
},
["Breuvage voltecourse"] = {
221550,
},
["Breuvage charme-blaireau"] = {
221558,
},
["Vents d’émeraude"] = {
221585,
},
["Eaux apaisantes"] = {
272989,
},
["Fanatique de la Horde"] = {
221683,
},
["Partisan de l’Alliance"] = {
221684,
},
["Baume argenté"] = {
221690,
},
["Fureur du dieu sauvage"] = {
221695,
},
["Trancher la chair"] = {
221767,
},
["Écrire une légende"] = {
221777,
},
["Instinct assoiffé de sang"] = {
221786,
},
["Essaim de peste"] = {
221811,
},
["Livraison"] = {
311517,
},
["Cyclone de tourment"] = {
221845,
},
["Feu follet purificateur"] = {
221992,
},
["Transmutant"] = {
221906,
},
["Wyrmelin détaché"] = {
221907,
},
["Chaton-huant en maraude"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Intrépidité"] = {
222040,
},
["Horribles appendices"] = {
222167,
},
["Ichor volatil"] = {
222187,
},
["Coursier de bronze prestigieux"] = {
222202,
},
["Pas de fumée sans feu"] = {
222206,
},
["Coursier royal prestigieux"] = {
222236,
},
["Coursier des forêts prestigieux"] = {
222237,
},
["Coursier d’ivoire prestigieux"] = {
222238,
},
["Coursier d’azur prestigieux"] = {
222240,
},
["Coursier de minuit prestigieux"] = {
222241,
},
["Sinistre détermination"] = {
222267,
},
["Vertu de l’aubastre"] = {
222268,
},
["Soutien du Maelström"] = {
222269,
},
["Marcheur sylvestre"] = {
222270,
},
["Esprit de vengeance"] = {
222271,
},
["Présence tranquille"] = {
222272,
},
["Avantage subtil"] = {
222273,
},
["Perversion complète"] = {
222274,
},
["Sorcellerie capricieuse"] = {
222276,
},
["Cristal de mana ancestral"] = {
222333,
233126,
},
["Fragments de mana ancestral"] = {
222334,
},
["Gemme de mana ancestral"] = {
222335,
222336,
},
["Coffre à vêtements : tenues festives jetables"] = {
222367,
},
["Légende à écrire"] = {
222408,
},
["Reflet ténébreux"] = {
222478,
},
["Alliés de la nature"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Bénédiction de l’ordre"] = {
222578,
},
["Corne vrykule forge-foudre"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Fût explosif"] = {
222667,
},
["Pierre de foyer de Dalaran"] = {
222695,
450410,
1245828,
},
["Rêves empoisonnés"] = {
222705,
},
["Trapélétousse"] = {
222898,
},
["Faveur du récupérateur"] = {
222851,
},
["Faveur du cherche-mana"] = {
222852,
},
["Faveur du chasseur sanglant"] = {
222853,
},
["Miroir de Narcissa"] = {
222907,
},
["100 doses de mana ancestral"] = {
222942,
},
["300 doses de mana ancestral"] = {
222945,
},
["150 doses de mana ancestral"] = {
222947,
},
["200 doses de mana ancestral"] = {
222950,
},
["Balise de télémancie avancée"] = {
222978,
},
["Créature des grands fonds"] = {
223018,
},
["Griffe affamée"] = {
223027,
},
["Vestige des Arcanes de Falanaar"] = {
223041,
241232,
},
["Jeune potamodonte"] = {
223110,
},
["Babiole prismatique"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Schlass de crabe"] = {
223303,
},
["Jeune chauve-souris de feu"] = {
223339,
},
["Cheval de guerre gilnéen vicieux"] = {
223341,
},
["Triklomoteur de guerre vicieux"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Faucon de guerre vicieux"] = {
223363,
},
["Lagan"] = {
223409,
},
["Retour de balise de télémancie mobile"] = {
223444,
},
["Masque de fête artisanal"] = {
223446,
},
["Totem brise-chute"] = {
223493,
},
["Harnais de guerre corne-céleste"] = {
223497,
},
["Harnais de guerre crin-de-rive"] = {
223498,
},
["Harnais de guerre totem-de-sang"] = {
223499,
},
["Harnais de guerre de Haut-Roc"] = {
223500,
},
["Idole broufpoing"] = {
223594,
},
["Lancer d’arqueflamme"] = {
223549,
},
["Baies d’esprit"] = {
223573,
},
["Elekk de guerre vicieux"] = {
223578,
},
["Fruit solaire"] = {
223595,
},
["Rêverelles"] = {
223602,
},
["Épandeur de corruption de poche"] = {
223639,
},
["Lunettes d’espion élégantes"] = {
223665,
},
["Ronce"] = {
223667,
},
["Fleur de G’Hanir"] = {
223670,
},
["Fleur parfaite de la Sylverêve"] = {
223676,
},
["75 doses de mana ancestral"] = {
223677,
},
["Pollen de fleur du soleil"] = {
223722,
},
["Branche ancienne"] = {
223733,
},
["Augmentation des dégâts"] = {
223740,
},
["Ecu d’héroïsme"] = {
223753,
223756,
},
["Ecu de carnage"] = {
223754,
223757,
},
["Ecu de dévastation"] = {
223755,
223758,
},
["Guide de l’expert en failles dimensionnelles"] = {
223805,
},
["Extracteur de bois mécanique"] = {
223814,
},
["Familier rocher"] = {
223839,
},
["Appeler des assassins"] = {
223874,
},
["Chants de la Horde"] = {
223937,
223940,
},
["Chants de l’Alliance"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Augmentation profanée"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Lumière de bougie"] = {
441994,
},
["Morsure de diablosaure"] = {
224073,
},
["Laisse électrique de diablosaure"] = {
224076,
},
["Marque de la biche"] = {
224123,
},
["Muscles de l’ettin"] = {
224164,
},
["Infusion du maître chasseur"] = {
224169,
},
["Fracas tellurique"] = {
224199,
},
["Test d’Owen"] = {
224300,
},
["Fleur solaire"] = {
224301,
},
["Objet ajouté - peau pestilentielle de Nythendra"] = {
224308,
},
["Totem inachevé"] = {
224309,
},
["Urne mortuaire enchantée"] = {
224379,
},
["Notes de recherche de Kyrtos"] = {
224380,
},
["Cristal de ligne tellurique instable"] = {
224381,
},
["Pierre infinie"] = {
224382,
},
["Elekk souvenir en peluche"] = {
224397,
},
["Raptor souvenir en peluche"] = {
224401,
},
["Scribe de la cour"] = {
224403,
},
["Déjeuner de diablosaure"] = {
224412,
},
["Breuvage millésimé des brodequins de pierre de feu"] = {
224489,
},
["1 dose de mana ancestral"] = {
224531,
224533,
},
["3 doses de mana ancestral"] = {
224534,
},
["5 doses de mana ancestral"] = {
224535,
},
["Flagellant cauchemardesque"] = {
224536,
},
["Création d’armes"] = {
224540,
},
["Faim de Zevrim"] = {
224550,
},
["Fontaine de lave"] = {
224702,
},
["La mer !"] = {
224753,
},
["+15 à la compétence de pêche"] = {
224781,
},
["Tréant du Cauchemar"] = {
224786,
},
["Libram de vérité"] = {
224791,
},
["Tas de chair et d’os - Formation d’aberration"] = {
224813,
},
["Ceinturon en proto-écaille en parfait état"] = {
224837,
},
["Crédit - Essence de l’Exécutrice"] = {
224875,
},
["Écho de Falanaar"] = {
224989,
},
["Projection d’une future Fal’dorei"] = {
224992,
},
["Renforcement d’Iridi"] = {
224999,
},
["Lancer d’araignée"] = {
225000,
},
["Voir ce que vous voulez"] = {
225021,
},
["Frappe les insectes"] = {
225022,
},
["Carapace vivante"] = {
225033,
},
["Aegisjalmur, garde-bras de déférence"] = {
225036,
},
["Onde de choc cristalline"] = {
225123,
},
["Accelerando"] = {
225125,
},
["Délicieux gâteau !"] = {
225126,
},
["Balayage des Arcanes"] = {
225127,
},
["Tranquillité du Puits de la nuit"] = {
225128,
229670,
},
["Triumvirat"] = {
225129,
},
["Constellations"] = {
225136,
},
["Porte astrale"] = {
225137,
},
["Prescience"] = {
225139,
},
["Contrat infernal"] = {
225140,
},
["Rage gangrenée"] = {
225141,
},
["Pacte infâme"] = {
225142,
},
["Voir ce que vous ne voulez pas"] = {
225151,
},
["Piège-doigt de Frizzo"] = {
225155,
281262,
},
["Pacte de diablotin"] = {
225167,
},
["Pierre tombale de goule"] = {
225173,
},
["Balise cendrelangue"] = {
225179,
},
["Ecorce enchantée"] = {
225181,
},
["Ordres d’archers"] = {
225182,
},
["Foi d’initié du Buffle"] = {
225185,
},
["Serment d’écuyer"] = {
225186,
},
["Vœux d’acolyte"] = {
225187,
},
["Avis de recherche de bandit"] = {
225188,
},
["Symbole terrestre"] = {
225189,
},
["Bague runique d’aspirant"] = {
225190,
},
["Bénax"] = {
225200,
},
["Fusion culinaire"] = {
225405,
225406,
},
["Portail de ville : Shala’nir"] = {
225428,
},
["Portail de ville : Sashj’tar"] = {
225434,
},
["Portail de ville : Kal’delar"] = {
225435,
},
["Portail de ville : Faronaar"] = {
225436,
},
["Portail de ville : Lian’tril"] = {
225440,
},
["Extraction de sang de Sargeras"] = {
225443,
},
["Charge de bombe à sort"] = {
225513,
},
["Glyphe de la biche"] = {
225531,
},
["Glyphe de floraison automnale"] = {
225534,
},
["Grimoire du seigneur du Vide"] = {
225558,
},
["Ecusson d’honneur"] = {
225567,
},
["Discussion de Thal’kiel - Invocation de crâne"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Vue de l’ombre"] = {
283372,
},
["Glapie"] = {
225663,
1294165,
},
["Qualité améliorée"] = {
225669,
},
["Promesses de N’ero"] = {
225683,
},
["Murloc souvenir en peluche"] = {
225688,
},
["Hippogriffe à plumes telluriques"] = {
225765,
},
["Mojo super épais"] = {
225798,
},
["Création d’un bassin de mana"] = {
225819,
},
["Créer une arcano-douche"] = {
225821,
},
["Déploiement d’un globe lumineux"] = {
225824,
},
["Ouvrir le poudrier"] = {
225828,
},
["Feu follet nocteluit"] = {
225832,
},
["Rêve éveillé"] = {
278513,
},
["Prospection de masse de tellurium"] = {
225902,
},
["Prospection de masse de gangreschiste"] = {
225904,
},
["Proclamation scandalisée"] = {
226040,
},
["Symétrie shivarra"] = {
226045,
},
["Proclamation heureuse"] = {
226047,
},
["Proclamation méditative"] = {
226048,
},
["Fiole de gelée verte"] = {
226175,
},
["Codex de l’esprit tranquille"] = {
226241,
226248,
227239,
227240,
},
["Détergent surpuissant"] = {
226267,
},
["Notes de recherches perdues"] = {
226297,
},
["Module alimenté"] = {
226310,
},
["Flamme de l’âme de fortification"] = {
226322,
},
["Flamme de l’âme d’empressement"] = {
226325,
},
["Flamme de l’âme de clairvoyance"] = {
226326,
},
["Flamme de l’âme de régénération"] = {
226327,
},
["Flamme de l’âme de fustigation"] = {
226329,
},
["Sphère de sagesse miraculeuse"] = {
226682,
},
["Faon secouru"] = {
226813,
},
["Lanceur d’amorce explosive magnétisée"] = {
226841,
},
["Objet - déclencheur d’Agilité"] = {
226990,
},
["Etincelle tellurique"] = {
231941,
},
["Neutralisation d’énergies anormales"] = {
227039,
},
["Tome de l’esprit tranquille"] = {
227043,
},
["Légionnaire Bourbie"] = {
227051,
},
["Chevalier-capitaine Bourbie"] = {
227052,
},
["Bombe à sort chargée"] = {
227092,
},
["Croc-de-Neige"] = {
227093,
},
["Sifflet de maître de vol"] = {
248906,
253937,
},
["Main ouverte"] = {
227388,
233428,
},
["Nouvelle croissance"] = {
227409,
},
["Philtre d’amour nº 13"] = {
227412,
},
["Imprégner de mana"] = {
227414,
},
["Tempête de flammes"] = {
231952,
},
["Tome de l’esprit ouvert"] = {
227561,
},
["Codex de l’esprit ouvert"] = {
227562,
227564,
},
["Pierre de divination de mana"] = {
227723,
},
["Amas de mana ancestral chatoyant"] = {
227729,
},
["Rituel du tonnerre"] = {
230222,
},
["Éventail à six plumes"] = {
227868,
},
["Corne de Gjallar"] = {
227953,
},
["Tortue de guerre d’Arcadie"] = {
227956,
},
["Flammerolle ignée"] = {
227964,
},
["Dragon des tempêtes du gladiateur vindicatif"] = {
227986,
},
["Dragon des tempêtes du gladiateur intrépide"] = {
227988,
},
["Dragon des tempêtes du gladiateur cruel"] = {
227989,
},
["Dragon des tempêtes du gladiateur féroce"] = {
227991,
},
["Dragon des tempêtes du gladiateur opiniâtre"] = {
227994,
},
["Dragon des tempêtes du gladiateur autoritaire"] = {
227995,
},
["Faveur du Néant"] = {
228139,
},
["Observation cosmique"] = {
228140,
},
["Encensoir géant de Marfisi"] = {
228141,
},
["Tablette arcanique de Falanaar"] = {
228211,
241228,
},
["Collecte d’échantillon"] = {
228271,
},
["Œuf personnel"] = {
228290,
},
["Bouclier de Krota"] = {
228323,
},
["Glyphe de bond tonitruant"] = {
228381,
},
["Bond tonitruant"] = {
228379,
},
["Marque de la peau lourde"] = {
228402,
228403,
228404,
},
["Marque de la prêtresse antique"] = {
228408,
228409,
228410,
},
["Marque du soldat aguerri"] = {
228405,
228406,
228407,
},
["Accès aux ruines de Falanaar"] = {
228411,
},
["Énergie stabilisée"] = {
228450,
},
["Goût du mana"] = {
228461,
},
["Chevalière de Melandrus"] = {
228462,
},
["Brysngamen, Torque de Helheim"] = {
228463,
},
["Éclats de puissance"] = {
228467,
228468,
},
["Cœur de démon enflammé"] = {
228483,
},
["Cœur de démon ténébreux"] = {
228484,
},
["Cœur de démon coercitif"] = {
228485,
},
["Cœur de démon murmurant"] = {
228486,
},
["Cœur de démon immense"] = {
228487,
},
["Mèche"] = {
449264,
},
["Embrasement d’âme"] = {
345214,
345251,
423611,
},
["Affichage du cachet"] = {
228886,
},
["La Fureur des Titans"] = {
228916,
},
["Raie des eaux sombres"] = {
228919,
},
["Tête parlante d’Aargoss"] = {
229016,
},
["Sac en soie tissée imprégnée"] = {
229041,
229043,
229045,
},
["Gueule-d’Effroi"] = {
229090,
},
["Avorton frigbold"] = {
229091,
},
["Grouillant nérubien"] = {
229092,
},
["Petit enragé du magma"] = {
229093,
},
["Proto-dragonnet bardé de fer"] = {
229094,
},
["Page runeforgé"] = {
229095,
},
["Bébé du sanctum"] = {
229096,
},
["Petit enragé hivernal"] = {
229097,
},
["Flagellant mordant"] = {
229098,
},
["Ultrachariotte G0-R41-0N"] = {
229099,
},
["Tentacule rampant"] = {
229100,
},
["Olécrane"] = {
229101,
},
["Halhaine"] = {
229103,
},
["Jeune dragonnet âme-brisée"] = {
229104,
},
["Goule besogneuse"] = {
229105,
},
["Ame malfaisante"] = {
229106,
},
["Activation de protection"] = {
229170,
},
["Rune de Vantus : Odyn"] = {
229174,
229177,
229180,
229183,
},
["Rune de Vantus : Guarm"] = {
229175,
229178,
229181,
229184,
},
["Rune de Vantus : Helya"] = {
229176,
229179,
229182,
229185,
},
["Potion de puissance prolongée"] = {
229206,
229217,
229218,
229220,
},
["Lancer d'orbe de télémancie"] = {
229213,
230839,
231094,
},
["Attribution de ressources de domaine (200)"] = {
229238,
},
["Déguisement de langue-de-wyrm"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban Lu, compagnon de grand maître"] = {
229385,
},
["Loup-faucon loyal de maître chasseur"] = {
229386,
},
["Vainqueur couvepeste de seigneur de la mort"] = {
229387,
},
["Wyrm sanguinaire de seigneur de bataille"] = {
229388,
},
["Hurleur gangrebrisé de vengeur"] = {
1255431,
},
["Armer les citoyens rebelles"] = {
233234,
},
["Loup-faucon féroce de maître chasseur"] = {
229438,
},
["Loup-faucon terrible de maître chasseur"] = {
229439,
},
["Ours de guerre vicieux"] = {
229486,
229487,
},
["Royauté"] = {
303348,
},
["Minuit"] = {
229499,
},
["Lion de guerre vicieux"] = {
229512,
},
["Extend Hatchling Duration"] = {
229709,
},
["Annulation arcanique"] = {
229751,
},
["Activation de l’arachnodrone"] = {
229833,
},
["Taché d'huile"] = {
229868,
},
["Fluide de manœuvre"] = {
229836,
},
["Gros rayons rouges"] = {
229837,
},
["Ensemble : armure défias noircie"] = {
229863,
},
["Carte de bastonnade : Gardien de peine"] = {
229936,
},
["Carte de bastonnade : Ruée de pingouins"] = {
229955,
},
["Carte de bastonnade : Brassebeigne"] = {
229956,
},
["Carte de bastonnade : Senya"] = {
229957,
},
["Carte de bastonnade : Bastonnade 05"] = {
229959,
},
["Carte de bastonnade : Bastonnade 06"] = {
229960,
},
["Carte de bastonnade : Bastonnade 07"] = {
229962,
},
["Carte de bastonnade : Bastonnade 08"] = {
229963,
},
["Cor de Helya"] = {
229991,
},
["Garrot cruel"] = {
230011,
},
["Potion de puissance prolongée de bastonneur"] = {
230039,
},
["Omelette de falcosaure épicée"] = {
230046,
},
["Loofa orné de plumes"] = {
230047,
},
["Nettoyage au loofa"] = {
230048,
},
["Frénésie de falcosaure"] = {
230400,
},
["Cloche de dîner"] = {
230101,
239990,
},
["Familier du Gardien"] = {
230121,
},
["Initialisation du test"] = {
230193,
230492,
},
["Création de rubis de Rochenoire"] = {
230264,
},
["Peau de lave"] = {
230286,
},
["Bijou de braise flamboyante"] = {
230295,
},
["Serre ivoire"] = {
230357,
},
["Marque de la proie"] = {
230381,
},
["Construire un nid"] = {
230387,
},
["Feuille régurgitée"] = {
230396,
},
["Plume ivoire"] = {
230398,
},
["Faucon-pérégrin ivoire"] = {
230401,
},
["Ecuyer dévoué"] = {
230443,
},
["Gruntinet dévoué"] = {
230444,
},
["Démontage de la Sombrelance"] = {
230467,
},
["Basilic balèze de bastonneur"] = {
230844,
},
["Tambours de la montagne"] = {
230935,
230936,
230954,
230955,
},
["Sabre-de-mana d’arcaniste"] = {
230987,
},
["Scorpion de guerre vicieux"] = {
230988,
},
["Lunettes de vision tellurique"] = {
230998,
},
["Sac de fournitures pour mascottes déchiré"] = {
231015,
},
["Busard albinos"] = {
231017,
},
["Fleur violette"] = {
231129,
},
["Tout petit paquet"] = {
231142,
},
["Cuillère sale"] = {
231143,
},
["Fausses dents"] = {
231144,
},
["Ordre aux flétris"] = {
231207,
},
["Jeune fée du soleil"] = {
231215,
},
["Invocation de cube de réminiscences"] = {
231375,
},
["Charme mineur de vie"] = {
231415,
1239923,
},
["Charme mineur d'inertie"] = {
231422,
},
["Charme de force"] = {
231423,
1239916,
},
["Charme de dextérité"] = {
231424,
1239914,
},
["Wyrm des braises incandescentes"] = {
231428,
},
["Présage meurtrier de lame-de-l'ombre"] = {
231434,
},
["Destrier doré de généralissime"] = {
231435,
},
["Forme de sélénaile d'archidruide"] = {
231437,
},
["Tempête déchaînée de long-voyant"] = {
231442,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Charme majeur du serpent"] = {
231502,
1239911,
},
["Charme majeur du vaillant"] = {
231503,
1239905,
},
["Portail de retour en ville"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Charme de venin"] = {
231510,
},
["Présage mortel de lame-de-l'ombre"] = {
231523,
},
["Présage fatal de lame-de-l'ombre"] = {
231524,
},
["Présage cramoisi de lame-de-l'ombre"] = {
231525,
},
["Destrier vengeur de généralissime"] = {
231587,
},
["Destrier vigilant de généralissime"] = {
231588,
},
["Destrier valeureux de généralissime"] = {
231589,
},
["Bonus d’armure de torse"] = {
231626,
},
["Cor du wyrm de givre"] = {
363344,
},
["Ensemble : habits des défunts élus"] = {
231638,
231671,
231672,
231673,
},
["Simulation d’existence"] = {
231649,
},
["Ensemble : atours des défunts élus"] = {
231674,
231675,
231676,
231677,
},
["Ensemble : mailles des défunts élus"] = {
231678,
231679,
231680,
231681,
},
["Ensemble : plaques funéraires des défunts élus"] = {
231683,
231684,
231685,
231686,
},
["Tonique « Pana-C » La Royale"] = {
231784,
},
["Etincelle de mana"] = {
231939,
},
["Condensateur à arc variable"] = {
231943,
},
["Plastron prophétique"] = {
231953,
},
["Gants prophétiques"] = {
231954,
},
["Heaume prophétique"] = {
231955,
},
["Jambières prophétiques"] = {
231956,
},
["Epaulières prophétiques"] = {
231957,
},
["Cape prophétique"] = {
231958,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Fidèle palefroi"] = {
231997,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Détermination héroïque"] = {
232043,
},
["Donner le fruit"] = {
232112,
},
["Boule d'énergie étrange"] = {
232195,
},
["Guitare à douze cordes"] = {
232592,
},
["Glyphe d'éclair crépitant du Buffle"] = {
232274,
},
["Glyphe du fidèle étalon"] = {
232275,
},
["Reliure de tome diabolique"] = {
232323,
},
["Ouvrir"] = {
355776,
356030,
368867,
383606,
404574,
421833,
421860,
421862,
},
["Sabre de feu primordial"] = {
232405,
},
["Sonner la mrgrgl de brume"] = {
232454,
},
["Onde temporelle"] = {
232491,
},
["Absorption des flammes"] = {
232498,
},
["Ver abyssal"] = {
232519,
},
["Tortue de guerre vicieuse"] = {
232523,
232525,
},
["Prisme d’âme des Illidari"] = {
232607,
},
["Flotteur Pépé en bois"] = {
232613,
},
["Rongeur commun"] = {
232648,
},
["Les lames d'effroi"] = {
232684,
},
["Biscuits"] = {
232867,
},
["Petit doigt en l'air"] = {
233027,
},
["Confinement de cadavre"] = {
233029,
},
["Salut de champion"] = {
233069,
},
["Vague souvenir"] = {
234814,
},
["Koï écaille-tellurique"] = {
233232,
},
["Glyphe de floraison crépusculaire"] = {
233278,
},
["Floraison crépusculaire"] = {
233277,
},
["Fournitures pour mascottes humides"] = {
233325,
},
["Spore immortelle"] = {
233331,
},
["Mocassin cavernicole"] = {
233333,
},
["Jeune croc-venin"] = {
233335,
},
["Tapis volant tellurique"] = {
233364,
},
["Explosion de breuvage"] = {
239177,
},
["Appliquer l'antidote"] = {
233438,
},
["Mists Timewalking Marker"] = {
233495,
},
["Gain d'expérience"] = {
233567,
241413,
},
["Ensemble : cotte d'anneaux du gladiateur effroyable"] = {
233578,
},
["Ensemble : armure du gladiateur effroyable en peau de dragon"] = {
233580,
},
["Ensemble : armure du gladiateur effroyable en plaques d'effroi"] = {
233588,
},
["Costume de tête de dragon rouge"] = {
233594,
},
["Pierre d'âme sacrenuit"] = {
233621,
},
["Costume de corps de dragon rouge"] = {
233598,
},
["Costume de queue de dragon rouge"] = {
233599,
},
["Ensemble : armure du gladiateur effroyable en tisse-gangrène"] = {
233602,
},
["Ensemble : armure du gladiateur effroyable en peau-de-fer"] = {
233603,
},
["Ensemble : armure du gladiateur effroyable en cuir"] = {
233604,
},
["Ensemble : armure de plaques du gladiateur effroyable"] = {
233605,
},
["Ensemble : armure du gladiateur effroyable en mailles annelées"] = {
233606,
},
["Ensemble : armure du gladiateur effroyable en satin"] = {
233607,
},
["Ensemble : armure du gladiateur effroyable en écailles"] = {
233608,
},
["Ensemble : armure du gladiateur effroyable en soie"] = {
233609,
},
["Ensemble : cotte d'anneaux du gladiateur dramatique"] = {
233610,
233611,
},
["Ensemble : armure du gladiateur dramatique en peau de dragon"] = {
233612,
233651,
},
["Ensemble : armure du gladiateur dramatique en plaques d'effroi"] = {
233613,
233653,
},
["Ensemble : armure du gladiateur dramatique en tisse-gangrène"] = {
233615,
233654,
},
["Ensemble : armure du gladiateur dramatique en peau-de-fer"] = {
233617,
233655,
},
["Ensemble : armure du gladiateur dramatique en cuir"] = {
233618,
233656,
},
["Ensemble : armure de plaques du gladiateur dramatique"] = {
233624,
233657,
},
["Ensemble : armure du gladiateur dramatique en mailles annelées"] = {
233625,
233658,
},
["Ensemble : armure du gladiateur dramatique en satin"] = {
233628,
233659,
},
["Ensemble : armure du gladiateur dramatique en écailles"] = {
233630,
233660,
},
["Ensemble : armure du gladiateur dramatique en soie"] = {
233632,
233662,
},
["Percette"] = {
233647,
},
["Naxxie"] = {
233649,
},
["Grogalet"] = {
233650,
},
["Détritus"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Fouille"] = {
304621,
},
["Protocole de purification"] = {
299316,
299317,
299318,
299320,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Grimtotem Warrior - Build Troop"] = {
233875,
},
["Patte de lapin porte-bonheur"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
},
["Rejet de corruption"] = {
234003,
},
["Lancer le blason abyssal"] = {
234024,
},
["Chaos délié"] = {
275144,
},
["Répulsion barbelée"] = {
234106,
},
["Honte"] = {
234109,
},
["Suffocation"] = {
234110,
},
["Robe de sectateur du Crépuscule"] = {
234182,
},
["Capuche de sectateur du Crépuscule"] = {
234184,
},
["Mantelet de sectateur du Crépuscule"] = {
234185,
},
["Ouverture d'une cage de la Légion"] = {
234410,
},
["Plaisance"] = {
234449,
},
["Recommandation des Klaxxi"] = {
234502,
},
["Recommandation des Pandashan"] = {
234503,
},
["Recommandation du Lotus doré"] = {
234504,
},
["Recommandation des Astres vénérables"] = {
234505,
},
["Recommandation de l'assaut des Saccage-Soleil"] = {
234506,
},
["Recommandation de l'offensive du Kirin Tor"] = {
234507,
},
["Recommandation des Laboureurs"] = {
234509,
},
["Recommandation de l'ordre du Serpent-nuage"] = {
234510,
},
["Recommandation de l'offensive Domination"] = {
234511,
},
["Recommandation de l'opération Bouclier"] = {
234512,
},
["Recommandation de l'assaut des Pandashan"] = {
234513,
},
["Recommandation des Hameçonneurs"] = {
234514,
},
["Recommandation de l'empereur Shaohao"] = {
234515,
},
["Nouveau-né infini"] = {
234555,
},
["Esprit du paradoxe"] = {
234556,
},
["Construction navale"] = {
234647,
},
["Résolution de Saruan"] = {
234653,
},
["Dessein secret de Rammal"] = {
234710,
},
["Ensemble : cotte d'anneaux du gladiateur orgueilleux"] = {
234729,
234753,
},
["Ensemble : armure du gladiateur orgueilleux en peau de dragon"] = {
234732,
234754,
},
["Ensemble : armure du gladiateur orgueilleux en plaques d'effroi"] = {
234733,
234757,
},
["Ensemble : armure du gladiateur orgueilleux en tisse-gangrène"] = {
234735,
234759,
},
["Ensemble : armure du gladiateur orgueilleux en peau-de-fer"] = {
234738,
234760,
},
["Ensemble : armure du gladiateur orgueilleux en cuir"] = {
234739,
234766,
},
["Ensemble : armure de plaques du gladiateur orgueilleux"] = {
234748,
234767,
},
["Ensemble : armure du gladiateur orgueilleux en mailles annelées"] = {
234749,
234768,
},
["Ensemble : armure du gladiateur orgueilleux en satin"] = {
234750,
234769,
},
["Ensemble : armure du gladiateur orgueilleux en écailles"] = {
234751,
234770,
},
["Ensemble : armure du gladiateur orgueilleux en soie"] = {
234752,
234771,
},
["Mojo de dinosaure"] = {
234781,
},
["Dernier souffle de Maraad"] = {
234848,
340458,
},
["Ensemble : cotte d'anneaux du gladiateur tyrannique"] = {
234883,
234924,
},
["Ensemble : armure du gladiateur tyrannique en peau de dragon"] = {
234887,
234925,
},
["Ensemble : armure du gladiateur tyrannique en plaques d'effroi"] = {
234907,
234926,
},
["Ensemble : armure du gladiateur tyrannique en tisse-gangrène"] = {
234909,
234927,
},
["Ensemble : armure du gladiateur tyrannique en satin"] = {
234910,
234934,
},
["Ensemble : armure du gladiateur tyrannique en peau-de-fer"] = {
234911,
234928,
},
["Ensemble : armure du gladiateur tyrannique en cuir"] = {
234912,
234930,
},
["Ensemble : armure de plaques du gladiateur tyrannique"] = {
234918,
234932,
},
["Ensemble : armure du gladiateur tyrannique en mailles annelées"] = {
234919,
234933,
},
["Ensemble : armure du gladiateur tyrannique en écailles"] = {
234921,
234935,
},
["Ensemble : armure du gladiateur tyrannique en soie"] = {
234923,
234936,
},
["Ensemble : armure du gladiateur malveillant en soie"] = {
234940,
},
["Ensemble : armure du gladiateur malveillant en écailles"] = {
234942,
},
["Ensemble : armure de plaques du gladiateur malveillant"] = {
234943,
},
["Ensemble : armure du gladiateur malveillant en peau-de-fer"] = {
234945,
},
["Ensemble : armure du gladiateur malveillant en cuir"] = {
234948,
},
["Ensemble : armure du gladiateur malveillant en peau de dragon"] = {
234949,
},
["Ensemble : armure du gladiateur malveillant en satin"] = {
234950,
},
["Ensemble : armure du gladiateur malveillant en tisse-gangrène"] = {
234951,
},
["Ensemble : armure du gladiateur malveillant en mailles annelées"] = {
234952,
},
["Ensemble : armure du gladiateur malveillant en plaques d'effroi"] = {
234953,
},
["Ensemble : cotte d'anneaux du gladiateur malveillant"] = {
234954,
},
["Baguette de dissipation"] = {
234966,
},
["Protection de fer"] = {
235003,
},
["Prix du progrès"] = {
235011,
},
["Meloncolie"] = {
235015,
},
["Furoncle fermentant"] = {
235017,
},
["Initiative du maître assassin"] = {
235022,
},
["Caresse de X'oni"] = {
235039,
},
["Condensateur de l'empereur"] = {
235053,
},
["Arsenal : armes du gladiateur malveillant"] = {
235129,
},
["Arsenal : armes du gladiateur tyrannique"] = {
235134,
235135,
},
["Arsenal : armes du gladiateur orgueilleux"] = {
235137,
235141,
},
["Arsenal : armes du gladiateur dramatique"] = {
235142,
235144,
},
["Haine renouvelée d'Archimonde"] = {
235169,
},
["Ere glaciaire"] = {
235227,
},
["Sporegium"] = {
235258,
},
["Truffe âcre"] = {
235260,
1232260,
},
["Volvie fongique"] = {
235265,
},
["Frimyce"] = {
235269,
},
["Spirale gravitationnelle"] = {
235273,
},
["Sac de spores guérisseuses"] = {
235292,
},
["L'enclume et le bâton"] = {
235300,
},
["Esprit de la flamme noire"] = {
235524,
337541,
},
["Hémostase de Florecrâne"] = {
235558,
},
["Chevaucher la brute"] = {
235570,
},
["Cœur glacé"] = {
235592,
},
["Cœur congelé de la concubine"] = {
235605,
},
["Clé"] = {
235627,
},
["Stabilisateur gyroscopique Mod.II"] = {
235691,
},
["Marque du maître"] = {
235695,
235699,
235703,
},
["Marque du polyvalent"] = {
235696,
235700,
235704,
},
["Marque du véloce"] = {
235697,
235701,
235705,
},
["Marque du meurtrier"] = {
235698,
235702,
235706,
},
["Refuge de Rin"] = {
235719,
281301,
},
["Mantelet de domptage"] = {
235721,
},
["Faveur du constructeur"] = {
235731,
},
["Binoclasers faits sur mesure"] = {
235753,
},
["Binoclasers robustes"] = {
235754,
},
["Binoclasers en anneaux"] = {
235755,
},
["Binoclasers lourds"] = {
235756,
},
["Cœur d'artichaut solide"] = {
235759,
},
["Raie de mana sombrespore"] = {
235764,
},
["Batterie de Reeves rechargeable"] = {
235775,
},
["Faveur du gardien de zoo"] = {
235794,
},
["Lance d'angoisse"] = {
242605,
},
["Brûle-pourpoings"] = {
235940,
},
["Vision future de Velen"] = {
235966,
},
["Souhait ardent de Kil'jaeden"] = {
235991,
236062,
},
["Des cendres à la poussière"] = {
236106,
},
["Moisson du faucheur"] = {
236114,
281494,
},
["Leçons de l'espace-temps"] = {
236174,
},
["Loyauté de l'éveilleur"] = {
236199,
},
["Dévastateur"] = {
335567,
},
["Lavage de yack mobile"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
},
["Approfondir les connaissances de l'arme prodigieuse"] = {
236302,
},
["Tablier d'os du Boucher"] = {
236447,
},
["Calembour spirituel de Chênecœur"] = {
236478,
},
["Découverte d'une légende d'Odyn"] = {
236495,
},
["Découverte d'une légende des Valarjar"] = {
236508,
},
["Exterminatus de Zek"] = {
236545,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Jeune dragonnet couvesang"] = {
237250,
},
["Jeune dragonnet couvegivre"] = {
237251,
},
["Jeune dragonnet couvepeste"] = {
237252,
},
["Charognard des dunes"] = {
237286,
},
["Hyène d’albâtre"] = {
237287,
},
["Rênes de la hyène de guerre onyx"] = {
237288,
},
["Ensemble : armure du combattant vindicatif en soie"] = {
237402,
237404,
},
["Ensemble : armure du combattant vindicatif en écailles"] = {
237405,
237406,
},
["Ensemble : armure du combattant vindicatif en satin"] = {
237407,
237408,
},
["Ensemble : armure du combattant vindicatif en mailles annelées"] = {
237409,
237410,
},
["Ensemble : armure de plaques du combattant vindicatif"] = {
237411,
237412,
},
["Ensemble : armure du combattant vindicatif en cuir"] = {
237413,
237414,
},
["Ensemble : armure du combattant vindicatif en peau-de-fer"] = {
237415,
237416,
},
["Ensemble : armure du combattant vindicatif en tisse-gangrène"] = {
237417,
237418,
},
["Ensemble : armure du combattant vindicatif en plaques d'effroi"] = {
237419,
237420,
},
["Ensemble : armure du combattant vindicatif en peau de dragon"] = {
237421,
237422,
},
["Ensemble : cotte d'anneaux du combattant vindicatif"] = {
237423,
237424,
},
["Ensemble : armure du gladiateur vindicatif en tisse-gangrène"] = {
237425,
237426,
},
["Ensemble : armure du gladiateur vindicatif en satin"] = {
237427,
237428,
},
["Ensemble : armure du gladiateur vindicatif en soie"] = {
237429,
237430,
},
["Ensemble : armure du gladiateur vindicatif en cuir"] = {
237431,
237432,
},
["Ensemble : armure du gladiateur vindicatif en peau-de-fer"] = {
237433,
237434,
},
["Ensemble : armure du gladiateur vindicatif en peau de dragon"] = {
237435,
237436,
},
["Ensemble : cotte d'anneaux du gladiateur vindicatif"] = {
237437,
237438,
},
["Ensemble : armure du gladiateur vindicatif en mailles annelées"] = {
237439,
237440,
},
["Ensemble : armure du gladiateur vindicatif en écailles"] = {
237441,
237442,
},
["Ensemble : armure du gladiateur vindicatif en plaques d'effroi"] = {
237443,
237444,
},
["Ensemble : armure de plaques du gladiateur vindicatif"] = {
237445,
237446,
},
["Ensemble : armure du combattant intrépide en étoffe"] = {
237451,
237452,
},
["Ensemble : armure de plaques du combattant intrépide"] = {
237455,
237456,
},
["Ensemble : armure du combattant intrépide en cuir"] = {
237457,
237458,
},
["Ensemble : cotte de mailles du combattant intrépide"] = {
237467,
237468,
},
["Ensemble : armure du gladiateur intrépide en tisse-gangrène"] = {
237469,
237470,
},
["Ensemble : armure du gladiateur intrépide en satin"] = {
237471,
237472,
},
["Ensemble : armure du gladiateur intrépide en soie"] = {
237473,
237474,
},
["Ensemble : armure du gladiateur intrépide en cuir"] = {
237475,
237476,
},
["Ensemble : armure du gladiateur intrépide en peau-de-fer"] = {
237477,
237478,
},
["Ensemble : armure du gladiateur intrépide en peau de dragon"] = {
237479,
237480,
},
["Ensemble : cotte d'anneaux du gladiateur intrépide"] = {
237481,
237482,
},
["Ensemble : armure du gladiateur intrépide en mailles annelées"] = {
237483,
237484,
},
["Ensemble : armure du gladiateur intrépide en écailles"] = {
237485,
237486,
},
["Ensemble : armure du gladiateur intrépide en plaques d'effroi"] = {
237487,
237488,
},
["Ensemble : armure de plaques du gladiateur intrépide"] = {
237489,
237490,
},
["Ensemble : armure du gladiateur intrépide d'élite en tisse-gangrène"] = {
237491,
237492,
},
["Ensemble : armure du gladiateur intrépide d'élite en satin"] = {
237493,
237494,
},
["Ensemble : armure du gladiateur intrépide d'élite en soie"] = {
237495,
237496,
},
["Ensemble : armure du gladiateur intrépide d'élite en cuir"] = {
237497,
237498,
},
["Ensemble : armure du gladiateur intrépide d'élite en peau-de-fer"] = {
237499,
237500,
},
["Ensemble : armure du gladiateur intrépide d'élite en peau de dragon"] = {
237501,
237502,
},
["Ensemble : cotte d'anneaux du gladiateur intrépide d'élite"] = {
237503,
237504,
},
["Ensemble : armure du gladiateur intrépide d'élite en mailles annelées"] = {
237505,
237506,
},
["Ensemble : armure du gladiateur intrépide d'élite en écailles"] = {
237507,
237508,
},
["Ensemble : armure du gladiateur intrépide d'élite en plaques d'effroi"] = {
237509,
237510,
},
["Ensemble : armure de plaques du gladiateur intrépide d'élite"] = {
237511,
237512,
},
["Ensemble : armure du gladiateur intrépide d'élite en gangrepeau"] = {
237513,
237514,
},
["Ensemble : armure du gladiateur vindicatif d'élite en tisse-gangrène"] = {
237515,
237516,
},
["Ensemble : armure du gladiateur vindicatif d'élite en satin"] = {
237517,
237518,
},
["Ensemble : armure du gladiateur vindicatif d'élite en soie"] = {
237519,
237520,
},
["Ensemble : armure du gladiateur vindicatif d'élite en cuir"] = {
237521,
237522,
},
["Ensemble : armure du gladiateur vindicatif d'élite en peau-de-fer"] = {
237523,
237524,
},
["Ensemble : armure du gladiateur vindicatif d'élite en peau de dragon"] = {
237525,
237526,
},
["Ensemble : cotte d'anneaux du gladiateur vindicatif d'élite"] = {
237527,
237528,
},
["Ensemble : armure du gladiateur vindicatif d'élite en mailles annelées"] = {
237529,
237530,
},
["Ensemble : armure du gladiateur vindicatif d'élite en écailles"] = {
237531,
237532,
},
["Ensemble : armure du gladiateur vindicatif d'élite en plaques d'effroi"] = {
237533,
237534,
},
["Ensemble : armure de plaques du gladiateur vindicatif d'élite"] = {
237535,
237536,
},
["Ensemble : armure du gladiateur vindicatif d'élite en gangrepeau"] = {
237537,
237538,
},
["Ensemble : armure du combattant vindicatif en gangrepeau"] = {
237539,
237540,
},
["Ensemble : armure du gladiateur vindicatif en gangrepeau"] = {
237541,
237542,
},
["Ensemble : armure du gladiateur intrépide en gangrepeau"] = {
237545,
237546,
},
["Reflet désespéré"] = {
334886,
},
["Rune de Vantus : avatar déchu"] = {
237820,
},
["Rune de Vantus : Goroth"] = {
237821,
},
["Rune de Vantus : sœurs de la Lune"] = {
237822,
},
["Rune de Vantus : damoiselle de vigilance"] = {
237823,
},
["Rune de Vantus : Harjatan"] = {
237824,
},
["Rune de Vantus : Kil'jaeden"] = {
237825,
},
["Rune de Vantus : maîtresse Sassz'ine"] = {
237826,
},
["Rune de Vantus : Hôte désolé"] = {
237827,
},
["Rune de Vantus : inquisition démoniaque"] = {
237828,
},
["Potion de soins valeureuse"] = {
237875,
},
["Potion d'armure valeureuse"] = {
237876,
},
["Précision du bourreau"] = {
272866,
},
["Création d'objet"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
},
["Test Insignia"] = {
238308,
},
["Appel"] = {
1223627,
},
["Destrier du courroux sulfureux de seigneur du Néant"] = {
238452,
},
["Destrier du courroux maudit de seigneur du Néant"] = {
238454,
},
["Pierre d'effroi"] = {
238498,
},
["Barbelés gangrenés"] = {
238524,
},
["Rouages bien huilés"] = {
238534,
},
["Rune de Vantus : tombe de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["Butin IAQ"] = {
238640,
},
["Ensemble : armure du gladiateur cataclysmique en tisse-gangrène"] = {
238704,
},
["Ensemble : armure du gladiateur cataclysmique en satin"] = {
238706,
},
["Ensemble : armure du gladiateur cataclysmique en soie"] = {
238708,
},
["Ensemble : armure du gladiateur cataclysmique en cuir"] = {
238710,
},
["Ensemble : armure du gladiateur cataclysmique en peau de dragon"] = {
238712,
},
["Ensemble : Cotte d'anneaux du gladiateur cataclysmique"] = {
238714,
},
["Ensemble : armure du gladiateur cataclysmique en mailles annelées"] = {
238716,
},
["Ensemble : armure du gladiateur cataclysmique en écailles"] = {
238718,
},
["Ensemble : armure du gladiateur cataclysmique en plaques d'effroi"] = {
238720,
},
["Ensemble : armure de plaques du gladiateur cataclysmique"] = {
238722,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en tisse-gangrène"] = {
238724,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en satin"] = {
238726,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en soie"] = {
238728,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en cuir"] = {
238730,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en peau de dragon"] = {
238732,
},
["Ensemble : Cotte d'anneaux du gladiateur cataclysmique d'élite"] = {
238734,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en mailles annelées"] = {
238736,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en écailles"] = {
238738,
},
["Ensemble : armure du gladiateur cataclysmique d'élite en plaques d'effroi"] = {
238740,
},
["Ensemble : armure de plaques du gladiateur cataclysmique d'élite"] = {
238742,
},
["Ensemble : armure du gladiateur sans pitié en tisse-gangrène"] = {
238744,
},
["Ensemble : armure du gladiateur sans pitié en satin"] = {
238746,
},
["Ensemble : armure du gladiateur sans pitié en soie"] = {
238748,
},
["Ensemble : armure du gladiateur sans pitié en cuir"] = {
238750,
},
["Ensemble : armure du gladiateur sans pitié en peau de dragon"] = {
238752,
},
["Ensemble : Cotte d'anneaux du gladiateur sans pitié"] = {
238754,
},
["Ensemble : armure du gladiateur sans pitié en mailles annelées"] = {
238756,
},
["Ensemble : armure du gladiateur sans pitié en écailles"] = {
238758,
},
["Ensemble : armure du gladiateur sans pitié en plaques d'effroi"] = {
238760,
},
["Ensemble : armure de plaques du gladiateur sans pitié"] = {
238762,
},
["Ensemble : armure du gladiateur sans pitié d'élite en tisse-gangrène"] = {
238764,
},
["Ensemble : armure du gladiateur sans pitié d'élite en satin"] = {
238766,
},
["Ensemble : armure du gladiateur sans pitié d'élite en soie"] = {
238768,
},
["Ensemble : armure du gladiateur sans pitié d'élite en cuir"] = {
238770,
},
["Ensemble : armure du gladiateur sans pitié d'élite en peau de dragon"] = {
238772,
},
["Ensemble : cotte d'anneaux du gladiateur sans pitié d'élite"] = {
238774,
},
["Ensemble : armure du gladiateur sans pitié d'élite en mailles annelées"] = {
238776,
},
["Ensemble : armure du gladiateur sans pitié d'élite en écailles"] = {
238778,
},
["Ensemble : armure du gladiateur sans pitié d'élite en plaques d'effroi"] = {
238780,
},
["Ensemble : armure de plaques du gladiateur sans pitié d'élite"] = {
238782,
},
["Ensemble : armure du gladiateur vicieux en tisse-gangrène"] = {
238784,
},
["Ensemble : armure du gladiateur vicieux en satin"] = {
238786,
},
["Ensemble : armure du gladiateur vicieux en soie"] = {
238788,
},
["Ensemble : armure du gladiateur vicieux en cuir"] = {
238790,
},
["Ensemble : armure du gladiateur vicieux en peau de dragon"] = {
238792,
},
["Ensemble : cotte d'anneaux du gladiateur vicieux"] = {
238794,
},
["Ensemble : armure du gladiateur vicieux en mailles annelées"] = {
238796,
},
["Ensemble : armure du gladiateur vicieux en écailles"] = {
238798,
},
["Ensemble : armure du gladiateur vicieux en plaques d'effroi"] = {
238800,
},
["Ensemble : armure de plaques du gladiateur vicieux"] = {
238802,
},
["Ensemble : armure du gladiateur assoiffé de sang en tisse-gangrène"] = {
238804,
},
["Ensemble : armure du gladiateur assoiffé de sang en satin"] = {
238806,
},
["Ensemble : armure du gladiateur assoiffé de sang en soie"] = {
238808,
},
["Ensemble : armure du gladiateur assoiffé de sang en cuir"] = {
238810,
},
["Ensemble : armure du gladiateur assoiffé de sang en peau de dragon"] = {
238812,
},
["Ensemble : cotte d'anneaux du gladiateur assoiffé de sang"] = {
238814,
},
["Ensemble : armure du gladiateur assoiffé de sang en mailles annelées"] = {
238816,
},
["Ensemble : armure du gladiateur assoiffé de sang en écailles"] = {
238818,
},
["Ensemble : armure du gladiateur assoiffé de sang en plaques d'effroi"] = {
238820,
},
["Ensemble : armure de plaques du gladiateur assoiffé de sang"] = {
238822,
},
["Ensemble : armure du gladiateur courroucé en tisse-gangrène"] = {
238824,
},
["Ensemble : armure du gladiateur courroucé en satin"] = {
238826,
},
["Ensemble : armure du gladiateur courroucé en soie"] = {
238828,
},
["Ensemble : armure du gladiateur courroucé en cuir"] = {
238830,
},
["Ensemble : armure du gladiateur courroucé en peau de dragon"] = {
238832,
},
["Ensemble : cotte d'anneaux du gladiateur courroucé"] = {
238834,
},
["Ensemble : armure du gladiateur courroucé en mailles annelées"] = {
238836,
},
["Ensemble : armure du gladiateur courroucé en écailles"] = {
238838,
},
["Ensemble : armure du gladiateur courroucé en plaques d'effroi"] = {
238840,
},
["Ensemble : armure de plaques du gladiateur courroucé"] = {
238842,
},
["Ensemble : armure du gladiateur implacable en tisse-gangrène"] = {
238844,
},
["Ensemble : armure du gladiateur implacable en satin"] = {
238846,
},
["Ensemble : armure du gladiateur implacable en soie"] = {
238848,
},
["Ensemble : armure du gladiateur implacable en cuir"] = {
238850,
},
["Ensemble : armure du gladiateur implacable en peau de dragon"] = {
238852,
},
["Ensemble : cotte d'anneaux du gladiateur implacable"] = {
238854,
},
["Ensemble : armure du gladiateur implacable en mailles annelées"] = {
238856,
},
["Ensemble : armure du gladiateur implacable en écailles"] = {
238858,
},
["Ensemble : armure du gladiateur implacable en plaques d'effroi"] = {
238860,
},
["Ensemble : armure de plaques du gladiateur implacable"] = {
238862,
},
["Ensemble : armure du gladiateur furieux en tisse-gangrène"] = {
238864,
},
["Ensemble : armure du gladiateur furieux en satin"] = {
238866,
},
["Ensemble : armure du gladiateur furieux en soie"] = {
238868,
},
["Ensemble : armure du gladiateur furieux en cuir"] = {
238870,
},
["Ensemble : armure du gladiateur furieux en peau de dragon"] = {
238872,
},
["Ensemble : cotte d'anneaux du gladiateur furieux"] = {
238874,
},
["Ensemble : armure du gladiateur furieux en mailles annelées"] = {
238876,
},
["Ensemble : armure du gladiateur furieux en écailles"] = {
238878,
},
["Ensemble : armure du gladiateur furieux en plaques d'effroi"] = {
238880,
},
["Ensemble : armure de plaques du gladiateur furieux"] = {
238882,
},
["Ensemble : armure du gladiateur fatal en tisse-gangrène"] = {
238884,
},
["Ensemble : armure du gladiateur fatal en satin"] = {
238886,
},
["Ensemble : armure du gladiateur fatal en soie"] = {
238888,
},
["Ensemble : armure du gladiateur fatal en cuir"] = {
238890,
},
["Ensemble : armure du gladiateur fatal en peau de dragon"] = {
238892,
},
["Ensemble : cotte d'anneaux du gladiateur fatal"] = {
238894,
},
["Ensemble : armure du gladiateur fatal en mailles annelées"] = {
238896,
},
["Ensemble : armure du gladiateur fatal en écailles"] = {
238898,
},
["Ensemble : armure du gladiateur fatal en plaques d'effroi"] = {
238900,
},
["Ensemble : armure de plaques du gladiateur fatal"] = {
238902,
},
["Ensemble : armure du gladiateur haineux en tisse-gangrène"] = {
238904,
},
["Ensemble : armure du gladiateur haineux en satin"] = {
238906,
},
["Ensemble : armure du gladiateur haineux en soie"] = {
238908,
},
["Ensemble : armure du gladiateur haineux en cuir"] = {
238910,
},
["Ensemble : armure du gladiateur haineux en peau de dragon"] = {
238912,
},
["Ensemble : cotte d'anneaux du gladiateur haineux"] = {
238914,
},
["Ensemble : armure du gladiateur haineux en mailles annelées"] = {
238916,
},
["Ensemble : armure du gladiateur haineux en écailles"] = {
238918,
},
["Ensemble : armure du gladiateur haineux en plaques d'effroi"] = {
238920,
},
["Ensemble : armure de plaques du gladiateur haineux"] = {
238922,
},
["Ensemble : armure du gladiateur sauvage en tisse-gangrène"] = {
238924,
},
["Ensemble : armure du gladiateur sauvage en satin"] = {
238926,
},
["Ensemble : armure du gladiateur sauvage en soie"] = {
238928,
},
["Ensemble : armure du gladiateur sauvage en cuir"] = {
238930,
},
["Ensemble : armure du gladiateur sauvage en peau de dragon"] = {
238932,
},
["Ensemble : cotte d'anneaux du gladiateur sauvage"] = {
238934,
},
["Ensemble : armure du gladiateur sauvage en mailles annelées"] = {
238936,
},
["Ensemble : armure du gladiateur sauvage en écailles"] = {
238938,
},
["Ensemble : armure du gladiateur sauvage en plaques d'effroi"] = {
238940,
},
["Ensemble : armure de plaques du gladiateur sauvage"] = {
238942,
},
["Ensemble : armure du gladiateur brutal en tisse-gangrène"] = {
238944,
},
["Ensemble : armure du gladiateur brutal en satin"] = {
238945,
},
["Ensemble : armure du gladiateur brutal en soie"] = {
238946,
},
["Ensemble : armure du gladiateur brutal en cuir"] = {
238947,
},
["Ensemble : armure du gladiateur brutal en peau de dragon"] = {
238948,
},
["Ensemble : cotte d'anneaux du gladiateur brutal"] = {
238949,
},
["Ensemble : armure du gladiateur brutal en mailles annelées"] = {
238950,
},
["Ensemble : armure du gladiateur brutal en écailles"] = {
238951,
},
["Ensemble : armure du gladiateur brutal en plaques d'effroi"] = {
238952,
},
["Ensemble : armure du gladiateur vengeur en tisse-gangrène"] = {
238954,
},
["Ensemble : armure du gladiateur vengeur en satin"] = {
238955,
},
["Ensemble : armure du gladiateur vengeur en soie"] = {
238956,
},
["Ensemble : armure du gladiateur vengeur en cuir"] = {
238957,
},
["Ensemble : armure du gladiateur vengeur en peau de dragon"] = {
238958,
},
["Ensemble : cotte d'anneaux du gladiateur vengeur"] = {
238959,
},
["Ensemble : armure du gladiateur vengeur en mailles annelées"] = {
238960,
},
["Ensemble : armure du gladiateur vengeur en écailles"] = {
238961,
},
["Ensemble : armure du gladiateur vengeur en plaques d'effroi"] = {
238962,
},
["Ensemble : armure de plaques du gladiateur vengeur"] = {
238963,
},
["Ensemble : armure du gladiateur impitoyable en tisse-gangrène"] = {
238964,
},
["Ensemble : armure du gladiateur impitoyable en satin"] = {
238965,
},
["Ensemble : armure du gladiateur impitoyable en soie"] = {
238966,
},
["Ensemble : armure du gladiateur impitoyable en cuir"] = {
238967,
},
["Ensemble : armure du gladiateur impitoyable en peau de dragon"] = {
238968,
},
["Ensemble : cotte d'anneaux du gladiateur impitoyable"] = {
238969,
},
["Ensemble : armure du gladiateur impitoyable en mailles annelées"] = {
238970,
},
["Ensemble : armure du gladiateur impitoyable en écailles"] = {
238971,
},
["Ensemble : armure du gladiateur impitoyable en plaques d'effroi"] = {
238972,
},
["Ensemble : armure de plaques du gladiateur impitoyable"] = {
238973,
},
["Ensemble : armure de gladiateur en tisse-gangrène"] = {
238974,
},
["Ensemble : armure de gladiateur en satin"] = {
238975,
},
["Ensemble : armure de gladiateur en soie"] = {
238976,
},
["Ensemble : armure de gladiateur en cuir"] = {
238977,
},
["Ensemble : armure de gladiateur en peau de dragon"] = {
238978,
},
["Ensemble : cotte d'anneaux de gladiateur"] = {
238979,
},
["Ensemble : armure de gladiateur en mailles annelées"] = {
238980,
},
["Ensemble : armure de gladiateur en écailles"] = {
238981,
},
["Ensemble : armure de gladiateur en plaques d'effroi"] = {
238982,
},
["Ensemble : armure de plaques de gladiateur"] = {
238983,
},
["Exossature sancteforge"] = {
239013,
},
["Arsenal : armes du gladiateur"] = {
239038,
},
["Arsenal : armes du gladiateur impitoyable"] = {
239039,
},
["Arsenal : armes du gladiateur vengeur"] = {
239040,
},
["Arsenal : armes du gladiateur brutal"] = {
239041,
},
["Arsenal : armes du gladiateur sauvage"] = {
239043,
},
["Krolusk d’obsidienne"] = {
239049,
},
["Découdre"] = {
239184,
239186,
},
["Teinture"] = {
239185,
},
["Polissage"] = {
239188,
258630,
},
["Désassemblage"] = {
239190,
239194,
303378,
304000,
},
["Fabrication de marteaux"] = {
239191,
239192,
239193,
},
["Huilage"] = {
239196,
},
["Amélioration d'armure"] = {
239242,
},
["Refuge éternel de la sentinelle"] = {
241331,
},
["Perchoir de vigilance"] = {
241332,
},
["Courage perpétuel de Rethu"] = {
241330,
},
["Invocation d'un guide de vision"] = {
239466,
},
["Libérer votre esprit"] = {
239475,
},
["Ingrédients préparés"] = {
239550,
},
["Char de guerre qiraji bleu"] = {
239766,
},
["Char de guerre qiraji rouge"] = {
239767,
},
["Ailes de gangroptère en lambeaux"] = {
239826,
},
["Bâton de saut hozen"] = {
239905,
},
["Insigne du Déclin"] = {
240039,
},
["Loque"] = {
240064,
},
["Création de tissétoile et d'étoffe d'ombre"] = {
240094,
},
["Portail de domination"] = {
240123,
},
["Rejeter à l'eau"] = {
240138,
241501,
241504,
241515,
241516,
241517,
},
["Guérison des blessures"] = {
240165,
342600,
},
["Création d'une peau ancienne touchée par les feux follets"] = {
240220,
},
["Capturer la chouette"] = {
240257,
},
["Orbe de la tentatrice gangrenée"] = {
240268,
},
["Grimoire de la succube d’ombre"] = {
240271,
240272,
},
["Esprit capturé du père des chouettes"] = {
240284,
},
["Portail de domination supérieur"] = {
240297,
},
["Invocation de Than'otalion"] = {
240298,
},
["Portail de tempête de feu"] = {
240299,
},
["Portail de tempête de feu supérieur"] = {
240300,
},
["Invocation de Skulguloth"] = {
240301,
},
["Portail de carnage"] = {
240302,
},
["Portail de carnage supérieur"] = {
240303,
},
["Invocation du général Xillious"] = {
240304,
},
["Portail de bête de guerre"] = {
240305,
},
["Portail de bête de guerre supérieur"] = {
240306,
},
["Invocation d'An'thyna"] = {
240307,
},
["Portail d'ingénierie"] = {
240308,
},
["Portail d'ingénierie supérieur"] = {
240309,
},
["Invocation d'un oblitérateur gangrené"] = {
240310,
},
["Portail de tourment"] = {
240311,
},
["Portail de tourment supérieur"] = {
240312,
},
["Invocation d'Illisthyndria"] = {
240313,
},
["Création du marteau des héros oubliés"] = {
240353,
},
["Création d'écaille de gardien primordiale"] = {
240386,
},
["Etincellement"] = {
245987,
},
["Création d'épaulières"] = {
240416,
242863,
252893,
254637,
254638,
254639,
254773,
},
["Création d'anneau"] = {
240418,
242862,
252883,
254781,
},
["Identification d'objet légendaire"] = {
240485,
240487,
},
["Identifier un objet légendaire"] = {
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Grigri de Remugle"] = {
240713,
},
["Plastron du prédestiné"] = {
240716,
},
["Gants du prédestiné"] = {
240717,
},
["Heaume du prédestiné"] = {
240718,
},
["Jambières du prédestiné"] = {
240719,
},
["Epaulières du prédestiné"] = {
240720,
},
["Cape du prédestiné"] = {
240721,
},
["Ban Fu, petite de Ban Lu"] = {
240794,
},
["Flotteur enchanté"] = {
240800,
},
["Tête de démon"] = {
240801,
},
["Totem flottant"] = {
240802,
},
["Heaume en bois sculpté"] = {
240803,
},
["Reproduction de gondole"] = {
240804,
},
["Visage de la forêt"] = {
240806,
},
["Augmentation du niveau d'objet"] = {
240855,
240857,
240858,
},
["Applicateur de fléau"] = {
240856,
240863,
},
["Création d'amélioration d'armure"] = {
240860,
},
["Croissance gangrenée"] = {
240924,
},
["Dichotomie nocturne"] = {
241334,
},
["Suivi de quête"] = {
1221476,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["En route pour Argus !"] = {
241454,
},
["Arsenal : armes du gladiateur cataclysmique"] = {
241527,
},
["Arsenal : armes du gladiateur fatal"] = {
241528,
},
["Arsenal : armes du gladiateur furieux"] = {
241529,
},
["Arsenal : armes du gladiateur haineux"] = {
241530,
},
["Arsenal : armes du gladiateur implacable"] = {
241531,
},
["Arsenal : armes du gladiateur sans pitié"] = {
241532,
},
["Arsenal : armes du gladiateur vicieux"] = {
241533,
},
["Arsenal : armes du gladiateur courroucé"] = {
241534,
},
["Absorption du savoir antique"] = {
241567,
},
["Pierre d'eau"] = {
241710,
},
["Vision maudite"] = {
279058,
},
["Utilise le simulateur d'invasion démoniaque"] = {
241968,
},
["Torche de crémation"] = {
241992,
250353,
},
["Fils de Skum"] = {
242047,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
},
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Parenté hybride"] = {
242155,
},
["Peau infernale"] = {
242207,
},
["Cendres infernales"] = {
242215,
},
["Foule-ruines sable"] = {
242305,
},
["Mauvaise conscience"] = {
242325,
},
["Ensemble : armure du gladiateur cruel d'élite en plaques d'effroi"] = {
242408,
242409,
},
["Ensemble : armure du gladiateur cruel en plaques d'effroi"] = {
242410,
242411,
},
["Ensemble : armure du gladiateur cruel d'élite en gangrepeau"] = {
242412,
242413,
},
["Ensemble : armure du gladiateur cruel en gangrepeau"] = {
242414,
242415,
},
["Ensemble : armure du gladiateur cruel d'élite en peau de dragon"] = {
242416,
242417,
},
["Ensemble : armure du gladiateur cruel en peau de dragon"] = {
242418,
242419,
},
["Ensemble : cotte d'anneaux du gladiateur cruel d'élite"] = {
242420,
242421,
},
["Ensemble : cotte d'anneaux du gladiateur cruel"] = {
242422,
242423,
},
["Ensemble : armure du gladiateur cruel d'élite en soie"] = {
242424,
242425,
},
["Ensemble : armure du gladiateur cruel en soie"] = {
242426,
242427,
},
["Ensemble : armure du gladiateur cruel d'élite en peau-de-fer"] = {
242428,
242429,
},
["Ensemble : armure du gladiateur cruel en peau-de-fer"] = {
242430,
242431,
},
["Ensemble : armure du gladiateur cruel d'élite en écailles"] = {
242432,
242433,
},
["Ensemble : armure du gladiateur cruel en écailles"] = {
242434,
242435,
},
["Ensemble : armure du gladiateur cruel d'élite en satin"] = {
242436,
242437,
},
["Ensemble : armure du gladiateur cruel en satin"] = {
242438,
242439,
},
["Ensemble : armure du gladiateur cruel d'élite en cuir"] = {
242440,
242441,
},
["Ensemble : armure du gladiateur cruel en cuir"] = {
242442,
242443,
},
["Ensemble : armure du gladiateur cruel d'élite en mailles annelées"] = {
242444,
242445,
},
["Ensemble : armure du gladiateur cruel en mailles annelées"] = {
242446,
242447,
},
["Ensemble : armure du gladiateur cruel d'élite en tisse-gangrène"] = {
242448,
242449,
},
["Ensemble : armure du gladiateur cruel en tisse-gangrène"] = {
242450,
242451,
},
["Ensemble : armure de plaques du gladiateur cruel d'élite"] = {
242452,
242453,
},
["Ensemble : armure de plaques du gladiateur cruel"] = {
242454,
242455,
},
["Étreinte de l'océan"] = {
242459,
},
["Biscuit pour animaux"] = {
242473,
},
["Toxine persistante"] = {
242497,
},
["Ensemble : armure du combattant cruel en plaques d'effroi"] = {
242498,
242499,
},
["Ensemble : armure du combattant cruel en gangrepeau"] = {
242500,
242501,
},
["Ensemble : armure du combattant cruel en peau de dragon"] = {
242502,
242503,
},
["Ensemble : cotte d'anneaux du combattant cruel"] = {
242504,
242505,
},
["Ensemble : armure du combattant cruel en soie"] = {
242506,
242507,
},
["Ensemble : armure du combattant cruel en peau-de-fer"] = {
242508,
242509,
},
["Ensemble : armure du combattant cruel en écailles"] = {
242510,
242511,
},
["Ensemble : armure du combattant cruel en satin"] = {
242512,
242513,
},
["Ensemble : armure du combattant cruel en cuir"] = {
242514,
242515,
},
["Ensemble : armure du combattant cruel en mailles annelées"] = {
242516,
242517,
},
["Ensemble : armure du combattant cruel en tisse-gangrène"] = {
242518,
242519,
},
["Ensemble : armure de plaques du combattant cruel"] = {
242520,
242521,
},
["Terreur des profondeurs"] = {
242524,
1234398,
1234399,
1234400,
1234401,
},
["Au secours de jeunes traqueurs"] = {
242727,
},
["Fondu du Vide"] = {
242538,
},
["Calice du clair de lune"] = {
242541,
},
["Focalisation gangrenée"] = {
242551,
},
["Profusion de glaives ombreux"] = {
242553,
242561,
364271,
},
["Transfert dimensionnel partiel"] = {
242569,
},
["Chouette spectrale"] = {
242570,
},
["Amas de Néant"] = {
242598,
242627,
},
["Insigne supérieur du Déclin de la Légion"] = {
242603,
},
["Vigueur démoniaque"] = {
242611,
},
["Grâce des créateurs"] = {
242616,
},
["Matrice de purification"] = {
242619,
},
["Main directrice"] = {
242622,
248747,
},
["Ruse du Trompeur"] = {
242628,
242629,
},
["Force de la volonté"] = {
242640,
},
["Dissipation de manifestation"] = {
242689,
},
["Illusion : Tyrannie démoniaque"] = {
242806,
},
["Noble-bois de Haut-Roc"] = {
242874,
},
["Courserêve sauvage"] = {
242875,
},
["Hippogriffe nuelle"] = {
242881,
},
["Aile-tempête valarjar"] = {
242882,
},
["Renard de guerre vicieux"] = {
242896,
242897,
},
["Spores déviantes"] = {
242916,
},
["Déguisé"] = {
294043,
306920,
},
["Soucoupe magique"] = {
242975,
},
["Ver énigmatique de l'esprit"] = {
243025,
},
["Carapace durcie par le sel"] = {
243055,
},
["Création de relique"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Gangroptère orphelin"] = {
243136,
},
["Semblance de gardienne"] = {
243139,
},
["Dragon des tempêtes du gladiateur démoniaque"] = {
243201,
},
["Pierre de lune en croissant"] = {
243208,
},
["Balayeur chapardé"] = {
243209,
},
["Élixir de tueur de démon très supérieur"] = {
243227,
},
["Météorite gangrenée"] = {
243232,
},
["Bannière du Déclin de la Légion"] = {
243240,
},
["Éclat dimensionnel étrange"] = {
243246,
},
["Invocation d'un tonneau de couvre-œil"] = {
243248,
},
["Pierre du destin"] = {
243265,
},
["13e anniversaire de WoW"] = {
243305,
},
["Costume de trogg"] = {
243317,
},
["Costume de huran"] = {
243319,
},
["Costume de yéti mécanique paisible"] = {
243321,
},
["Affûtage d’arme"] = {
322749,
322762,
},
["Lancer le jeton"] = {
243325,
},
["Ralliement de guerre"] = {
243327,
},
["Portail : quartier général avancé"] = {
243338,
},
["Balise d'attaque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Arsenal : armes de la Lame d'ébène"] = {
243366,
},
["Arsenal : armes de la Main d'argent"] = {
243367,
},
["Test Spell 1"] = {
243394,
},
["Invocation de jeune navrecorne"] = {
274348,
},
["Cherchétoile lumineux"] = {
243512,
},
["Caillou"] = {
243631,
},
["Ur'zul entravé"] = {
243651,
},
["Vil indomptable"] = {
243652,
},
["Anges"] = {
243677,
},
["Compréhension des séléniens"] = {
243697,
},
["Arsenal : les glaives de guerre d'Azzinoth"] = {
243721,
},
["Cherche-veine sauteur"] = {
243795,
},
["Nourrissage…"] = {
243833,
},
["Larve de tique de l’effroi"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Corruption insidieuse"] = {
243941,
},
["Tome de la raison déclinante"] = {
243952,
250998,
},
["Un puissant pirate"] = {
243955,
},
["Médaillon Brasefurie"] = {
243988,
},
["Démolisseur empyréen"] = {
243994,
},
["Calming Wave Override"] = {
243997,
},
["Bâtons lumineux verts"] = {
244014,
246229,
},
["Bâtons lumineux violets"] = {
244015,
246228,
},
["Pierre-guide du Prophète"] = {
244018,
},
["Ombrecroc émeraude"] = {
244034,
},
["Proie marquée"] = {
1218405,
},
["Fabrication d'équipement"] = {
244052,
},
["Folie du traître"] = {
244066,
},
["Souvenir de Tyrande"] = {
244134,
},
["Largage aérien"] = {
244174,
},
["Nourrir le bébé sélénien"] = {
244188,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en plaques d'effroi"] = {
244210,
244211,
},
["Ensemble : armure du combattant opiniâtre en plaques d'effroi"] = {
244212,
244213,
},
["Ensemble : armure du gladiateur opiniâtre en plaques d'effroi"] = {
244214,
244215,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en gangrepeau"] = {
244216,
244217,
},
["Ensemble : armure du combattant opiniâtre en gangrepeau"] = {
244218,
244219,
},
["Ensemble : armure du gladiateur opiniâtre en gangrepeau"] = {
244220,
244221,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en peau de dragon"] = {
244222,
244223,
},
["Ensemble : armure du combattant opiniâtre en peau de dragon"] = {
244224,
244225,
},
["Ensemble : armure du gladiateur opiniâtre en peau de dragon"] = {
244226,
244227,
},
["Ensemble : cotte d'anneaux du gladiateur opiniâtre d'élite"] = {
244228,
244229,
},
["Ensemble : cotte d'anneaux du combattant opiniâtre"] = {
244230,
244231,
},
["Ensemble : cotte d'anneaux du gladiateur opiniâtre"] = {
244232,
244233,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en soie"] = {
244234,
244235,
},
["Ensemble : armure du combattant opiniâtre en soie"] = {
244236,
244237,
},
["Ensemble : armure du gladiateur opiniâtre en soie"] = {
244238,
244239,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en peau-de-fer"] = {
244240,
244241,
},
["Ensemble : armure du combattant opiniâtre en peau-de-fer"] = {
244242,
244243,
},
["Ensemble : armure du gladiateur opiniâtre en peau-de-fer"] = {
244244,
244245,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en écailles"] = {
244246,
244247,
},
["Ensemble : armure du combattant opiniâtre en écailles"] = {
244248,
244249,
},
["Ensemble : armure du gladiateur opiniâtre en écailles"] = {
244250,
244251,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en satin"] = {
244252,
244253,
},
["Ensemble : armure du combattant opiniâtre en satin"] = {
244254,
244255,
},
["Ensemble : armure du gladiateur opiniâtre en satin"] = {
244256,
244257,
},
["Ensemble : armure du combattant opiniâtre en cuir"] = {
244258,
244259,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en cuir"] = {
244260,
244261,
},
["Ensemble : armure du gladiateur opiniâtre en cuir"] = {
244262,
244263,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en mailles annelées"] = {
244264,
244265,
},
["Ensemble : armure du combattant opiniâtre en mailles annelées"] = {
244266,
244267,
},
["Ensemble : armure du gladiateur opiniâtre en mailles annelées"] = {
244268,
244269,
},
["Ensemble : armure du gladiateur opiniâtre d'élite en tisse-gangrène"] = {
244270,
244271,
},
["Ensemble : armure du combattant opiniâtre en tisse-gangrène"] = {
244272,
244273,
},
["Ensemble : armure du gladiateur opiniâtre en tisse-gangrène"] = {
244274,
244275,
},
["Ensemble : armure de plaques du combattant opiniâtre"] = {
244276,
244279,
},
["Ensemble : armure de plaques du gladiateur opiniâtre d'élite"] = {
244277,
244278,
},
["Ensemble : armure de plaques du gladiateur opiniâtre"] = {
244280,
244281,
},
["Attribution de ressources de domaine (4 000)"] = {
244301,
},
["Mines incendiaires"] = {
253310,
253322,
},
["Lancer un jouet"] = {
296983,
},
["Canon de poche"] = {
244345,
},
["Bénédiction de Karabor"] = {
244381,
},
["Tricorne"] = {
244440,
},
["Mascotte faucheur 50"] = {
244466,
},
["Antidote caressé par la lune"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Pterreurdaile spectral"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Torche flamboyante"] = {
244846,
},
["Gangrebouclier"] = {
253277,
256055,
},
["Peau de banane glissante"] = {
245012,
},
["Ame de la lame-de-l'ombre"] = {
245011,
247509,
},
["Feu cinglant"] = {
353513,
},
["Admirateur"] = {
281372,
},
["Portail : Temple noir"] = {
245173,
},
["Libération d'esprit"] = {
245096,
},
["Choc assourdissant"] = {
272824,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Lien d’âme - Gee’dae"] = {
245233,
},
["Récolte…"] = {
291485,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Désespoir croissant"] = {
336182,
},
["Récupérer un luisant"] = {
246096,
},
["Signal du navire"] = {
245437,
},
["Masque d’esprit"] = {
245469,
},
["Forgeage de cristal d'âme"] = {
245537,
},
["Pièces d'air"] = {
245616,
},
["Ensemble : tenue de parade gravée au mana"] = {
245680,
},
["Ensemble : atours de rôdeur d'obsidienne"] = {
245683,
},
["Ensemble : armure de Der'izu"] = {
245684,
},
["Ensemble : harnois de bataille vertueux"] = {
245685,
},
["A la mode !"] = {
245686,
},
["Traque-ciel de Hurlevent"] = {
245723,
},
["Intercepteur d’Orgrimmar"] = {
245725,
},
["Urgence vestimentaire"] = {
245730,
},
["En-cas de Nomi"] = {
245760,
},
["Parchemin d'implorateur du Vide"] = {
245805,
},
["Attrape-cauchemar"] = {
245863,
245865,
},
["Polir vigoureusement"] = {
245988,
},
["Éclat d'acier"] = {
245998,
},
["Application du baume"] = {
246085,
376906,
1226636,
},
["Ancrage en gangreschiste"] = {
246098,
247700,
},
["Fennombre"] = {
246105,
},
["Visions de la Défense d’or"] = {
263442,
},
["Riffs mortels résonnants"] = {
246193,
},
["Écho de la performance"] = {
246216,
},
["Costume exquis : « Xavius »"] = {
246237,
},
["Costume de croupe de cheval"] = {
246241,
},
["Costume de tête de cheval"] = {
246242,
},
["Agiter le grog"] = {
246282,
},
["Console Hearthstone"] = {
246289,
246351,
},
["Bâtons lumineux inusables"] = {
246327,
},
["Page du journal de Rakera"] = {
246378,
},
["Ensemble d'armure factice"] = {
246407,
246413,
},
["Lien du cœur gangrené"] = {
248011,
},
["Le cadeau parfait"] = {
246422,
},
["Lancer de baguette"] = {
246438,
},
["Invocation de reflet effroyable"] = {
246461,
},
["Reflets effroyables"] = {
246466,
},
["Musique"] = {
246479,
246750,
246767,
},
["Composant d'alchimie expérimental"] = {
246551,
},
["Capsule d'absorption de la foudre"] = {
246554,
},
["Explosifs militaires"] = {
246556,
},
["Jugement de la Lumière"] = {
247427,
},
["Breuvage sacrément corsé"] = {
246710,
},
["Propulseur de Cora"] = {
246716,
},
["Lancer de sphère"] = {
246809,
363403,
},
["Réputation auprès de Chromie"] = {
246819,
246827,
246828,
},
["Crocs du Vol de bronze"] = {
246830,
},
["Cuir du Vol de bronze"] = {
246831,
},
["Ailes du Vol de bronze"] = {
246832,
},
["Faveur du Vol de bronze"] = {
246835,
},
["Maudit"] = {
341767,
},
["Glyphe d'éclats flottants"] = {
246984,
},
["Glyphe d'éclats de braise"] = {
246982,
},
["Éclats de braise"] = {
246981,
},
["Éclats flottants"] = {
246983,
},
["Glyphe d'éclats touchés par la magie gangrenée"] = {
246999,
},
["Éclats touchés par la magie gangrenée"] = {
246998,
},
["Balise de soufre"] = {
247063,
},
["Marmotte sournoise"] = {
247123,
},
["Obtenir la clé"] = {
247151,
},
["Obtenir la balise"] = {
247152,
},
["Obtenir la pierre de lune"] = {
247153,
},
["Obtenir les documents"] = {
247154,
},
["Masque Mâchoire pendante de Sang-lié"] = {
247219,
},
["Masque Iroquois de Sang-lié"] = {
247220,
},
["Masque Romero de Sang-lié"] = {
247221,
},
["Masque Ruche électrique de Sang-lié"] = {
247222,
},
["Masque Sourire sinistre de Sang-lié"] = {
247223,
},
["Masque Blessures amères de Sang-lié"] = {
247224,
},
["Masque de Devlynn Styx"] = {
247225,
},
["Point de pression"] = {
278577,
},
["Cauchemar lucide"] = {
247402,
},
["Dirigeable de Sombrelune"] = {
247448,
},
["Singe mineur"] = {
247452,
},
["Rat fouisseur"] = {
247474,
},
["Ame de l'archidruide"] = {
247503,
247505,
247506,
247507,
247508,
},
["Ame du seigneur de la mort"] = {
247518,
247523,
247524,
247525,
},
["Ame du tueur"] = {
247520,
247521,
247786,
},
["Ame du maître chasseur"] = {
247529,
247530,
247531,
247533,
},
["Ame de l'archimage"] = {
247553,
247554,
247555,
247556,
},
["Ame du grand maître"] = {
247558,
247559,
247560,
247561,
},
["Ame du généralissime"] = {
247566,
247578,
247579,
247580,
},
["Ame du grand prêtre"] = {
247591,
247593,
247594,
247595,
},
["Ame du long-voyant"] = {
247598,
247600,
247601,
247602,
},
["Ame du seigneur du Néant"] = {
247603,
247605,
247607,
247608,
},
["Ame du seigneur de bataille"] = {
247610,
247611,
247612,
247618,
},
["Rune de Vantus : Antorus, le Trône ardent"] = {
247614,
247615,
247616,
247617,
},
["Élixir lumine-sang"] = {
247619,
247620,
247622,
247625,
},
["Ensemble : atours de chronovoyant"] = {
247627,
},
["Ensemble : habits marqués par la faille"] = {
247628,
},
["Ensemble : armure en mailles de sentinelle d’époques"] = {
247629,
},
["Ensemble : armure en plaques de garde temporel"] = {
247630,
},
["Déguisement corsandre"] = {
247642,
247648,
},
["Larmes des Naaru"] = {
247686,
247688,
247690,
247691,
},
["Pierre d'alchimiste astrale"] = {
247694,
247695,
247696,
},
["Transmutation primordiale : sargerite"] = {
247701,
},
["Cuirasse en empyrium"] = {
247710,
247713,
247714,
},
["Mules à gravité réduite"] = {
247717,
247732,
},
["Générateur de tunnel spatiotemporel : Argus"] = {
247744,
},
["Couronne cosmique en empyrium"] = {
247751,
247754,
247755,
},
["Couronne profonde en empyrium"] = {
247756,
247757,
247758,
},
["Prospection de masse d'empyrium"] = {
247761,
},
["Couronne élémentaire en empyrium"] = {
247762,
247763,
247764,
},
["Couronne des Titans en empyrium"] = {
247765,
247766,
247767,
},
["Chemirine profonde mortelle"] = {
247771,
},
["Lumisphène rapide"] = {
247772,
},
["Argulite magistrale"] = {
247773,
},
["Labradorite polyvalente"] = {
247774,
},
["Garde-épaules démoniques"] = {
247800,
247801,
247802,
},
["Spallières démoniques"] = {
247803,
247804,
247805,
},
["Braies en tisse-lumière"] = {
247807,
247808,
247809,
},
["Broyage de masse d'astralées"] = {
247861,
},
["Assembler une recette de cuisine"] = {
247875,
},
["Piège à crabes"] = {
247876,
},
["Sautoir enveloppé de mana"] = {
248012,
},
["Chaîne de mana clinquante"] = {
248013,
},
["Chaîne d'angoisse manaforgée"] = {
248014,
},
["Tresse de mana élégante"] = {
248015,
},
["Médaillon des souvenirs magiques"] = {
248016,
},
["Chronomètre subtil"] = {
248017,
},
["Carte managraphique"] = {
248018,
},
["Invocation d'un proto-dragonnet de bronze"] = {
248025,
},
["Coeur fumant"] = {
248029,
},
["Chant du caméléon"] = {
248034,
},
["Porte vers Nulle part"] = {
248035,
},
["Feu dans les profondeurs"] = {
248036,
},
["Souffle intérieur"] = {
248037,
},
["Dernier souffle de Brune d'Orage"] = {
248044,
},
["Corruption de l’écorcheur d’âmes"] = {
248066,
},
["Théorie du chaos"] = {
248072,
337551,
},
["Étreinte de l’oubli"] = {
248074,
},
["Coiffure de béhémoth"] = {
248081,
},
["Fourche-langue"] = {
248084,
},
["Célérité des Coursevent"] = {
248087,
281297,
},
["Cape du prédateur invisible"] = {
248089,
},
["Barrage des Arcanes peut projeter un orbe arcanique"] = {
248098,
},
["Noyau infernal contenu"] = {
248099,
},
["Fragments brisés de Sindragosa"] = {
248100,
},
["Le vent souffle"] = {
248101,
281452,
},
["Piliers de lumière intérieure"] = {
248102,
281291,
},
["Expurgation de l’inquisiteur écarlate"] = {
248103,
},
["La couronne vacante"] = {
248106,
281492,
},
["La malédiction des sans-repos"] = {
248107,
281493,
},
["Le premier des morts"] = {
248110,
},
["Le maître moissonneur"] = {
248113,
},
["Miroirs de sang d’Ararat"] = {
248117,
},
["L’œil du grand ouragan"] = {
248118,
},
["Berserkers valarjar"] = {
248120,
},
["Invocation de rôdeurs des crêtes"] = {
248136,
},
["Clair de lune radieux"] = {
248163,
},
["Force du magma"] = {
248168,
470647,
},
["Griffe fumante"] = {
248171,
},
["Bouchère drakecroc"] = {
248173,
},
["Parchemin d’ignescence"] = {
248193,
},
["Tueuse-de-pierre"] = {
248198,
},
["Cisaille démoniaque"] = {
248199,
},
["Anneau des grandes Arcanes"] = {
248200,
470627,
},
["Armes de maître-chien"] = {
248218,
470629,
},
["Coeur du Vide"] = {
248296,
},
["Plateforme de saut"] = {
361937,
},
["Invocation d’un drake bronze sans âge"] = {
248240,
},
["Souffle-feu"] = {
248256,
},
["Poing de sang"] = {
248257,
470637,
},
["Tesson de tavernier"] = {
248260,
470631,
},
["Déchireuse de Stratholme"] = {
248262,
},
["Keris de Zul'Serak"] = {
248264,
},
["La main cruelle de Timmy"] = {
248265,
},
["Poing des damnés"] = {
248266,
},
["Faux d'âme en peine"] = {
248267,
},
["Lame du misérable"] = {
248269,
},
["Invocation d'exossature sancteforge"] = {
250436,
},
["Marteau de feu de Galgann"] = {
248274,
},
["Crache-venin"] = {
248276,
},
["Crochet perforeur"] = {
248277,
},
["La dame d'albâtre"] = {
248295,
},
["Talisman du prophète"] = {
248345,
252295,
},
["Changement de niveau d'objet"] = {
248384,
248385,
248386,
248387,
254483,
},
["Parchemin d’illusion"] = {
248495,
},
["Forme de Gral"] = {
248527,
},
["Téléportation vers le Vindicaar"] = {
418549,
},
["Chant de la mer"] = {
289971,
1249457,
},
["Voile des échos arcaniques"] = {
248779,
},
["Appel à la Lumière"] = {
248851,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Potion de renforcement"] = {
248921,
},
["Huile de tannage d'Enstraa"] = {
248914,
},
["Troupe d'Argus - gangreroués"] = {
248970,
},
["Troupe d'Argus - Roué du Vide"] = {
248972,
},
["Troupe d'Argus - armée de la Lumière"] = {
248974,
},
["Expurgation"] = {
273473,
},
["Faible Dissipation"] = {
249115,
},
["Factionax"] = {
249870,
},
["Charme de contresort"] = {
250023,
},
["Arsenal : armes sancteforge"] = {
250032,
},
["Messager du boulet de canon"] = {
250091,
},
["Livre des morts"] = {
250092,
},
["Toucher de Krag’wa"] = {
250127,
},
["Grenade d’azérite"] = {
282553,
282894,
383675,
},
["Parchemin d’illusion : canaille"] = {
250337,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Brise-Terre"] = {
375685,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["Invocation de Sancteforge"] = {
250531,
},
["Baume du chef"] = {
250647,
},
["Sphère animée"] = {
255732,
},
["Relevé géographique"] = {
250734,
},
["Crogg gorgé de sang"] = {
250735,
},
["Appliquer le baume de tombelle"] = {
250736,
},
["Projecteur"] = {
467730,
},
["Vide sangsue"] = {
250765,
250896,
},
["Murmures de L'ura"] = {
250768,
},
["Utiliser la liaison matricielle"] = {
250779,
},
["Tentacule du Vide"] = {
250846,
},
["Potion de soins côtière"] = {
250870,
252384,
},
["Potion de mana côtière"] = {
250871,
252387,
},
["Potion de régénération côtière"] = {
250872,
252390,
},
["Potion de pied léger"] = {
250878,
252396,
},
["Appel du traqueur du Vide"] = {
250908,
250966,
},
["Potion de camouflage"] = {
250956,
252402,
},
["Cape des antoréens"] = {
251104,
},
["Torse des antoréens"] = {
251105,
},
["Epaulières des antoréens"] = {
251107,
},
["Heaume des antoréens"] = {
251108,
},
["Jambières des antoréens"] = {
251109,
},
["Gants des antoréens"] = {
251110,
},
["Potion des embruns"] = {
251143,
252399,
},
["Requin fantôme"] = {
251191,
},
["Totem chalutier"] = {
251211,
},
["Potion peau-d’acier"] = {
251231,
252336,
},
["Festin des poissons"] = {
251254,
251258,
},
["Sifflet à alpaga"] = {
251267,
},
["Fidèle arc rapace de Sezahjin"] = {
251288,
},
["Invocation de Corbyn"] = {
251291,
},
["Emeraude de Terradiance"] = {
251315,
},
["Potion de sang explosif"] = {
251316,
252343,
},
["Bâton du troglodyte givré"] = {
253085,
},
["Recrutement"] = {
472491,
472612,
472613,
472614,
},
["Ensemble : armure brunie du triumvirat"] = {
251449,
},
["Ensemble : tenue de parade tisse-lumière du triumvirat"] = {
251451,
},
["Ensemble : armure en anneaux d'argent du triumvirat"] = {
251453,
},
["Ensemble : harnois de bataille vénéré du triumvirat"] = {
251454,
},
["Imprégnation de Lumière"] = {
251479,
},
["Absorption de force vitale"] = {
268180,
},
["Grappin de Sur’jan"] = {
251559,
},
["Brûler le totem"] = {
251584,
},
["Imprégnation d'Ombre"] = {
251587,
},
["Potion de soins astrale"] = {
251645,
251646,
251651,
251658,
},
["Totem de Loti"] = {
251685,
},
["Insigne de la grande armée"] = {
251977,
},
["Déguisement de Troll de sang"] = {
251811,
},
["Flacon des courants"] = {
251836,
252350,
},
["Flacon des profondeurs infinies"] = {
251837,
252353,
},
["Flacon du vaste horizon"] = {
251838,
252356,
},
["Flacon du ressac"] = {
251839,
252359,
},
["Tir de bolas"] = {
251902,
},
["Portails instables"] = {
251925,
},
["Nova glaciale"] = {
251940,
},
["Rempart de flamme"] = {
251946,
255587,
},
["Forgé au marteau"] = {
251949,
251952,
},
["Œil des molosses"] = {
251963,
255768,
255769,
},
["Boulet de canon en azérite transporté"] = {
251982,
},
["Changement de molosse"] = {
252075,
255770,
255771,
},
["Feu purificateur"] = {
252066,
},
["Quintette artisanal"] = {
252089,
},
["Fracas du chaos"] = {
252106,
},
["Appel du feu"] = {
299391,
},
["Étourdir"] = {
308811,
},
["Créer un déguisement de Troll de sang"] = {
252296,
},
["Potion de requinquage"] = {
252340,
252753,
},
["Potion de mort fulgurante"] = {
252346,
269853,
},
["Teinture infinie du combat renouvelé"] = {
252363,
265477,
},
["Pierre d’alchimiste de sirène"] = {
252370,
},
["Teinture infinie de puissance fractionnée"] = {
252378,
},
["Pierre d’alchimiste déferlante"] = {
252381,
},
["Breuvage de tromperie de Demitri"] = {
252393,
},
["Remplissage de la gourde"] = {
252541,
276940,
},
["Châtaigne"] = {
374600,
},
["Brûler le monticule de squelettes"] = {
252718,
},
["Totem de Sumber"] = {
252754,
},
["Vaudou affaibli"] = {
252804,
},
["Concentration rayonnante"] = {
454558,
463108,
},
["Foule-ruines améthyste"] = {
253004,
},
["Foule-ruines béryl"] = {
253005,
},
["Foule-ruines brun-roux"] = {
253006,
},
["Foule-ruines céruléen"] = {
253007,
},
["Foule-ruines acajou"] = {
253008,
},
["Profaner le sanctuaire"] = {
253029,
},
["Foule-chaos affolé"] = {
253058,
},
["Molosse ombreux antoréen"] = {
253087,
},
["Molosse embrasé antoréen"] = {
253088,
},
["Raie de mana éclatante"] = {
253106,
},
["Raie de mana diaprée"] = {
253107,
},
["Raie de mana gangreluisante"] = {
253108,
},
["Raie de mana scintillante"] = {
253109,
},
["Plaques de sabots durcies en monélite"] = {
267558,
286016,
},
["Étriers durcis en monélite"] = {
267560,
},
["Bouclier tempête-d’acier"] = {
253118,
},
["Ceinturon renforcé"] = {
253119,
332618,
},
["Sorcelame du combattant honorable"] = {
253144,
253149,
},
["Marteau de forge khaz’gorien"] = {
253145,
},
["Régulateur de comportement de précision"] = {
253152,
},
["Dague tempête-d’acier"] = {
253158,
},
["Lance tempête-d’acier"] = {
253161,
},
["Garde-jambes tempête-d’acier imprégnés"] = {
253187,
},
["Garde-jambes tempête-d’acier blasonnés"] = {
253188,
},
["Ceinturon tempête-d’acier imprégné"] = {
253191,
},
["Ceinturon tempête-d’acier blasonné"] = {
253192,
},
["Télébombe gnome"] = {
253200,
},
["Marteau khaz’gorien - Réparation"] = {
253201,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
},
["Prototype de décimateur de personnel"] = {
253242,
},
["Éviscérer"] = {
1251228,
},
["Bombardement de la Légion"] = {
255724,
256325,
},
["Vitalité réverbérante"] = {
253258,
},
["Cycle de la Légion"] = {
253259,
},
["Boucle vertueuse"] = {
253268,
},
["Clé de Tarratus"] = {
255924,
},
["Agonie vivifiante"] = {
253284,
255980,
},
["Garde-temps du Patriarche"] = {
253285,
255932,
},
["Corruption de Shatug"] = {
253304,
},
["Flammes de F'harg"] = {
253305,
},
["Convulsion de foudre"] = {
256067,
},
["Écho de Gorshalach"] = {
253326,
},
["Construire un barrage de rocherouge"] = {
253373,
},
["Bop"] = {
446024,
},
["Système d’occultation gnome"] = {
253513,
},
["Aile-ensorcelée pourpre"] = {
253639,
},
["Grince-dents caustique"] = {
253660,
},
["Gueule-écumante cramoisie"] = {
253661,
},
["Crache-acide"] = {
253662,
},
["Ortie d'eau douce"] = {
253711,
},
["Lancer de caillou"] = {
462168,
},
["Déguisement de collectionneur langue-de-wyrm"] = {
253784,
},
["Minitron"] = {
253788,
},
["Expérience abandonnée"] = {
253790,
},
["Griffe du Vide"] = {
253793,
},
["Cliquemâchoire"] = {
253799,
},
["Chasseur du Vide"] = {
253802,
},
["Sœur du nid du Crépuscule"] = {
253805,
},
["Étreinte du Vide"] = {
253807,
295174,
},
["Courant lié"] = {
253809,
},
["Séide sans-visage"] = {
253813,
},
["Prince zéphyrien"] = {
253816,
},
["Raf'al"] = {
253818,
},
["Forme ombreuse"] = {
1290152,
},
["Décharge cuisante"] = {
269891,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Cor de bataille de la montagne"] = {
253855,
},
["Réparer le générateur de portail"] = {
253871,
},
["Insigne du Front argusséen"] = {
253894,
253895,
1249746,
},
["Insigne de l'armée de la Lumière"] = {
253896,
253897,
},
["Molosse du brasier"] = {
253916,
},
["Reclus braisetoile"] = {
253918,
},
["Surgisseur"] = {
253924,
},
["Griffebrasier infernal"] = {
253925,
},
["Fouette-esprit sans-visage"] = {
253926,
},
["Vrille instable"] = {
253928,
},
["Amalgame de destruction"] = {
253929,
},
["Signal krokul argusséen"] = {
253938,
},
["Emetteur de portail instable"] = {
253977,
},
["Nourrir le roi Miam-Miam"] = {
253998,
},
["Coup de poignard empoisonné"] = {
254011,
},
["Taille de bateau jouet vrykul"] = {
254050,
},
["Gangrebroyeur glorieux"] = {
254069,
},
["Flacon de mojo empoisonné"] = {
254104,
},
["Préparer un festin dégoûtant"] = {
254105,
},
["Boîte d'entités corrompues par le Vide"] = {
254107,
},
["Poser le festin dégoûtant"] = {
254108,
},
["Agent de l'Omnivoyant"] = {
254174,
},
["Parchemin de combustion"] = {
254180,
},
["Parchemin de purge"] = {
254185,
},
["Kilouche"] = {
254196,
},
["Marsuul orphelin"] = {
254197,
},
["Rejeton de Lumière"] = {
254226,
},
["Glyphe de rejeton de Lumière"] = {
254227,
},
["Engeance du Vide"] = {
254230,
254234,
},
["Glyphe d'engeance du Vide"] = {
254231,
},
["Glyphe de sombre absolution"] = {
254238,
},
["Sombre absolution"] = {
254237,
},
["Feu de camp cristallin"] = {
254240,
},
["Marsuul gangregriffe"] = {
254255,
},
["Gangrebroyeur béni"] = {
254258,
},
["Gangrebroyeur vengeur"] = {
254259,
},
["Foule-ruines sabot-morne"] = {
254260,
},
["Flagellant gangrené"] = {
254271,
},
["Ciaileron docile"] = {
254295,
},
["Ciaileron atteint par la corruption"] = {
254296,
},
["Manifestation avide"] = {
254297,
},
["Larve bilieuse fouisseuse"] = {
254298,
},
["Pierre d'âme de démon"] = {
254344,
},
["Tome de manipulation nathrezim"] = {
254346,
},
["Gemme de contrôle du Radinax fendue"] = {
254365,
},
["Flèche de mépris"] = {
254376,
},
["Parchemin d’éternel retour"] = {
254396,
},
["Micro-artillerie gangrenée"] = {
254397,
},
["Cube de découverte"] = {
254405,
},
["Amulette d'entraînement man'ari"] = {
254409,
},
["Bride de destrier valeureux"] = {
254466,
},
["Bride de destrier vengeur"] = {
254468,
},
["Bride de destrier vigilant"] = {
254470,
},
["Bride de destrier doré"] = {
254476,
},
["Rune de puissance rouge"] = {
254481,
},
["Rune de puissance bleue"] = {
254485,
},
["Rune de puissance jaune"] = {
254486,
},
["Lancer la sphère de Lumière"] = {
254503,
},
["Générateur de barrière"] = {
254513,
},
["Vision de l'Omnivoyant"] = {
254533,
},
["Bandage béni supérieur"] = {
254535,
},
["Lumépée brisée"] = {
254537,
},
["Soléclat"] = {
254544,
},
["Talbuk turbo"] = {
254545,
},
["Faveur de l'inébranlable"] = {
254584,
},
["Ligne de pêche antique"] = {
254607,
},
["Portail vers la position de l'observateur"] = {
254667,
},
["Œil démoniaque écrabouillé"] = {
254670,
},
["Faveur du Porte-Lumière"] = {
254706,
},
["Viande de talbuk fraîche"] = {
254742,
},
["Diablotin rebelle"] = {
254749,
},
["Intercepteur M.G.U."] = {
254752,
},
["Orbe de communication de la Légion"] = {
254756,
},
["Uuna"] = {
254763,
},
["Pioche de mineur krokul"] = {
254767,
},
["Caquet"] = {
254811,
},
["Plumocéan royal"] = {
254812,
},
["Invocation de Jacasse"] = {
254813,
},
["Recrue des Lamineurs"] = {
254873,
},
["Effigie en feu"] = {
255030,
},
["Herboristerie de Kul Tiras"] = {
255035,
},
["Minage de Kul Tiras"] = {
255040,
},
["Dépeçage de Kul Tiras"] = {
255065,
},
["Archéologie de Kul Tiras"] = {
255066,
},
["Pierre de foyer rapide"] = {
255068,
267495,
},
["Artisanat de Kul Tiras"] = {
255070,
},
["Sceau de Coup critique"] = {
255071,
255094,
},
["Sceau de Hâte"] = {
255072,
255095,
},
["Sceau de Maîtrise"] = {
255073,
255096,
},
["Sceau de Polyvalence"] = {
255074,
255097,
},
["Pacte de Coup critique"] = {
255075,
255098,
309612,
},
["Pacte de Hâte"] = {
255076,
255099,
309613,
},
["Pacte de Maîtrise"] = {
255077,
255100,
309614,
},
["Pacte de Polyvalence"] = {
255078,
255101,
309615,
},
["Vague côtière"] = {
255103,
255105,
},
["Torrent des éléments"] = {
255129,
255131,
},
["Frappe de grand vent"] = {
255141,
255143,
},
["Don de la reine"] = {
374546,
},
["C.R.A.M.E."] = {
255252,
255394,
},
["Répandeur de peste accéléré"] = {
255319,
},
["Propulseur de Ferrini"] = {
255388,
},
["Répandeur de peste thermoaccéléré"] = {
255397,
},
["Grenade de discombobulation organique"] = {
255409,
},
["Destructeur tempête-d’acier réglé avec précision"] = {
255459,
},
["Dépôt interdimensionnel de compagnons"] = {
255473,
256084,
},
["Rase-surface XA-1000"] = {
255491,
256075,
},
["Administrer le tonique"] = {
255525,
},
["Crâne siffleur rastari"] = {
255588,
},
["Tonnerre condensé"] = {
255631,
},
["Étalon crin-de-mer"] = {
255695,
},
["Ravasaure doré"] = {
255696,
},
["Tortois"] = {
255702,
},
["Vision élémentaire"] = {
255825,
},
["Totem d’annulation"] = {
255876,
},
["Bannir le Vide"] = {
255879,
},
["Utiliser l’antidote"] = {
255911,
},
["Enchantement de ceinture (Projecteur d’horreur holographique)"] = {
255936,
},
["Enchantement de ceinture (Amplificateur d’espace personnel)"] = {
255940,
},
["Poison de chasse-sang"] = {
256003,
},
["Stimulateur de monture à électrochocs"] = {
256008,
256072,
},
["Tout-terrain Xiwyllag"] = {
256123,
},
["Moteur suralimenté"] = {
256132,
},
["Potion de célérité spectrale"] = {
307501,
},
["Potion de pureté d’âme"] = {
307199,
},
["Réorganisateur d’atours dépliable"] = {
256153,
256156,
},
["Bière du Mort"] = {
256190,
},
["Lait de chèvre"] = {
256192,
},
["Chope-crâne de lait"] = {
256195,
},
["Codex de l’esprit apaisé"] = {
256230,
256234,
},
["Tome de l’esprit apaisé"] = {
256237,
},
["Carte de Sombrelune de Bataille"] = {
256246,
},
["Calice mystique gravé"] = {
256249,
},
["Bâton d’empressement en laribole"] = {
256257,
},
["Bâton d’intuition en diamant écarlate"] = {
256260,
},
["Contrat avec l’Amirauté des Portvaillant"] = {
256276,
256277,
256434,
},
["Contrat avec l’Ordre des Braises"] = {
256279,
256280,
256451,
},
["Contrat avec le Sillage des tempêtes"] = {
256282,
256283,
256452,
},
["Contrat avec l’Empire zandalari"] = {
256285,
256286,
256453,
},
["Contrat avec l’Expédition de Talanji"] = {
256288,
256289,
256455,
},
["Contrat avec les Volduni"] = {
256291,
256293,
256456,
},
["Contrat avec les Chercheurs tortollans"] = {
256295,
256296,
256459,
},
["Contrat avec les Champions d’Azeroth"] = {
256298,
256299,
256460,
},
["Rune de Vantus : Uldir"] = {
256302,
256303,
256304,
256305,
},
["Parchemin de naufrage"] = {
256310,
},
["Tonte"] = {
256323,
389123,
},
["Lance-corde"] = {
256465,
262101,
},
["Jonc d’ambraisine"] = {
256515,
},
["Jonc en strigolite"] = {
256517,
},
["Jonc en améthyste des marées"] = {
256519,
},
["Jonc en quartz royal"] = {
256521,
},
["Totem attrape-âme"] = {
256659,
},
["Focalisateur du Martel-Gemme"] = {
256703,
},
["Aiguillonner"] = {
256738,
279508,
},
["Barde en cuir rêche"] = {
256739,
286019,
286021,
},
["Tambours du Maelström"] = {
256740,
},
["Tenue de plongée en scintécaille"] = {
256742,
},
["Casque de plongée en scintécaille"] = {
256745,
},
["Bottes des tempêtes imprégnées"] = {
256766,
},
["Bottes des tempêtes blasonnées"] = {
256767,
},
["Jambières des tempêtes imprégnées"] = {
256769,
},
["Jambières des tempêtes blasonnées"] = {
256770,
},
["Bottes en brumécaille imprégnées"] = {
256772,
},
["Bottes en brumécaille blasonnées"] = {
256773,
},
["Jambières en brumécaille imprégnées"] = {
256775,
},
["Jambières en brumécaille blasonnées"] = {
256776,
},
["Coup de poing en brumécaille"] = {
256781,
},
["Coup de poing des tempêtes durci"] = {
256784,
},
["Arc à double courbure de la grève"] = {
256789,
},
["Marque du Panthéon"] = {
256814,
},
["Marque d’Aggramar"] = {
256815,
},
["Marque d’Aman’Thul"] = {
256817,
},
["Marque de Golganneth"] = {
256819,
},
["Marque d’Eonar"] = {
256822,
},
["Marque de Khaz’goroth"] = {
256825,
},
["Éclair ruineux"] = {
273150,
},
["Parchemin des disparus"] = {
256886,
},
["Nourrir le krolusk"] = {
256943,
},
["Ablation de l’estomac"] = {
257035,
},
["Cape des abysses brodée"] = {
257116,
},
["Gants des abysses imprégnés"] = {
257120,
},
["Gants des abysses blasonnés"] = {
257121,
},
["Braies des abysses imprégnées"] = {
257123,
},
["Braies des abysses blasonnées"] = {
257124,
},
["Sac des abysses"] = {
257127,
},
["Sac des abysses brodé"] = {
257128,
257129,
257130,
},
["Bannière de combat : esprit de liberté"] = {
257133,
274827,
},
["Bannière de combat : défense de phalange"] = {
257136,
274836,
},
["Bannière de combat : rapidité de ralliement"] = {
257139,
},
["Nourrir l’ara"] = {
257294,
},
["Essence éveillée"] = {
257327,
},
["Garde-âme"] = {
274458,
},
["Jet de lance chargé"] = {
257490,
},
["Perroquet particulier de Perculia"] = {
257603,
},
["Appareil photo P.R.O.F.I.L. emprunté"] = {
257750,
262333,
},
["Hydratation"] = {
1280336,
},
["Gangrebroyeur sancteforge"] = {
258022,
},
["Mignonisé"] = {
258053,
},
["Sabot-Tonnerre de Haut-Roc"] = {
258060,
},
["Piquant-fléchette hypodermique"] = {
258235,
},
["Au pied !"] = {
258242,
},
["Bombe de piquants"] = {
258257,
},
["Répulsif visqueux anti-piquant"] = {
258278,
},
["Invocation de P’tit Tika"] = {
274202,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Boule de neige gelée"] = {
258342,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Clé en primordium"] = {
258417,
},
["Eau de mer revigorante"] = {
258638,
},
["Sifflet militaire"] = {
258737,
},
["Sabre-de-mana sacrenuit"] = {
258845,
},
["Croc de Gahz’rilla"] = {
258885,
},
["Écrabouiller"] = {
313033,
},
["Morsure de Serra’kis"] = {
258896,
},
["Ponte"] = {
258904,
},
["Jang’thraze"] = {
258907,
},
["Sul’thraze"] = {
258933,
472302,
},
["La main d’Antu’sul"] = {
258942,
},
["Fendrescie"] = {
258946,
},
["Tulwar des eaux sombres"] = {
258954,
},
["Fendoir de Glouton"] = {
258969,
},
["Vipère cinglante"] = {
258972,
},
["Grand coustil diabolique"] = {
258976,
},
["Gangrelame du sang maudit"] = {
258981,
},
["Mission spéciale"] = {
258982,
259025,
259077,
259079,
},
["Gantelets-rasoirs"] = {
258984,
},
["Hache du saurien"] = {
258989,
},
["Griffe de Celebras"] = {
259003,
},
["Sceptre de la princesse Theradras"] = {
259004,
},
["Lame des ténèbres éternelles"] = {
259005,
},
["Frappe-venin"] = {
259006,
},
["Dague de Froiderage"] = {
259007,
},
["Fouet de Satyre"] = {
259008,
},
["Frappe de l’hydre"] = {
259009,
},
["Placer le totem vaudou de Jangalar"] = {
259041,
},
["Glas lugubre"] = {
259044,
259575,
270149,
279223,
},
["Allumage…"] = {
275677,
},
["Rapetissement…"] = {
259144,
},
["Absorption de mojo de feu"] = {
259194,
},
["Trotteur du Vide astral"] = {
259202,
},
["Étalon de l’amirauté"] = {
259213,
},
["Mise à jour des auras de zone"] = {
305124,
},
["Étendard de bataille des Portvaillant"] = {
259357,
},
["Penne sanguine de Lana’thel - amélioration d’inventaire"] = {
259358,
},
["Étreintes de Yogg-Saron vaincu"] = {
259384,
282121,
},
["Shu Zen, la sentinelle divine"] = {
259395,
},
["Banquet de coquerie"] = {
259409,
259420,
},
["Festin abondant du capitaine"] = {
259410,
259422,
259423,
},
["Kultiramisu"] = {
259413,
},
["Cuissots laqués au miel"] = {
259416,
},
["Tartes aux busseroles"] = {
259426,
},
["Poisson-frites du marais"] = {
259429,
},
["Poisson-chat grillé"] = {
259432,
},
["Filets assaisonnés"] = {
259435,
},
["Pain des Loas"] = {
259438,
},
["Tourte du marin"] = {
259441,
},
["Mon’Dazi"] = {
259444,
},
["Vivaneau épicé"] = {
259447,
},
["Kriss des marées"] = {
265333,
},
["Fanal abyssal"] = {
264859,
},
["Remise des tenues de parade"] = {
259502,
278549,
},
["Offrande…"] = {
259546,
},
["Écrit de sacrifice"] = {
259612,
},
["Avatar de sacrifice"] = {
259664,
},
["Bondisseuse des marais verte"] = {
259740,
},
["Butineuse dos-de-miel"] = {
259741,
},
["Fonceur"] = {
259758,
},
["Flacon de feu vulpérin"] = {
259806,
},
["Invocation de balayeur"] = {
263033,
},
["Invocation de Winston"] = {
259937,
},
["Rapport d’espionnage du SI:7"] = {
260012,
},
["Fumigène à tiques de l’effroi"] = {
260060,
},
["Gris truité"] = {
260172,
},
["Destrier anthracite"] = {
260173,
},
["Mule de bât terrifiée"] = {
260174,
},
["Crin d’or"] = {
260175,
},
["Frénésie de M.O.J.O."] = {
260277,
},
["Pointe de la lance"] = {
381653,
},
["Tir désintégrant"] = {
289391,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Sphère de transmutation de Silas"] = {
260403,
},
["Instincts primaux"] = {
279806,
},
["Invocation de totem d’invulnérabilité"] = {
260482,
},
["Invocation d’une protection anti-sauride"] = {
260485,
},
["Invocation de flamme éternelle"] = {
260486,
},
["Invocation de feux follets murmurants"] = {
260487,
},
["C’est pas de l’azérite !"] = {
260490,
},
["Prise"] = {
317224,
},
["Amulette à effigie zandalari"] = {
260593,
},
["Lancer le feu liquide"] = {
260728,
},
["Disparition du globe"] = {
260774,
},
["Cacher le buisson"] = {
260776,
},
["Essaim d’abeilles"] = {
260787,
},
["Sort de couverture - asperger"] = {
260851,
},
["Postier-lémentaire"] = {
260887,
},
["Tempête d’acier"] = {
273452,
},
["Credit - Chest Looted"] = {
267259,
},
["Conscience collective"] = {
261395,
},
["Sac de pierres de transmutation"] = {
261416,
261594,
},
["Potion de régénération spirituelle"] = {
307194,
354568,
},
["Basilic de guerre vicieux"] = {
261433,
261434,
},
["Méca-nabab Mod. II"] = {
261437,
274621,
},
["Sorcicide"] = {
261479,
},
["Prélèvement de gelée"] = {
335123,
},
["Activation de prélèvement de gelée"] = {
261546,
},
["Essence amalgamée"] = {
278224,
},
["Siffletimbre"] = {
261602,
},
["Miel stimulant"] = {
261620,
},
["Lancer de grenade fumigène"] = {
261695,
},
["Chariot à viande"] = {
281554,
},
["Char miniature silithide"] = {
261755,
},
["Fulmination vaudou…"] = {
261926,
},
["Piste de danse de l’épreuve du style"] = {
261935,
},
["Projecteur de l’épreuve du style"] = {
261938,
},
["Flammes de l’épreuve du style"] = {
261939,
},
["Poison de crogg"] = {
261951,
},
["Proto-drake du gladiateur menaçant"] = {
262022,
},
["Proto-drake du gladiateur sinistre"] = {
262023,
},
["Proto-drake violet du gladiateur notoire"] = {
262024,
},
["Proto-drake pâle du gladiateur"] = {
262025,
},
["Proto-drake vert du gladiateur"] = {
262026,
},
["Proto-drake du gladiateur corrompu"] = {
262027,
},
["Proto-drake doré du gladiateur"] = {
262028,
},
["Credit - Gun Looted"] = {
262037,
},
["Poudre d’illusion riche"] = {
262119,
},
["Poudre d’illusion légère"] = {
262120,
},
["Parchemin de soins"] = {
262194,
},
["Bottes de vitesse"] = {
262195,
},
["Téléportation à l’avant-poste des Chercheurs"] = {
262312,
},
["Invocateur de tempête à temps partiel"] = {
262324,
},
["Marteleur terrestre"] = {
262420,
},
["Ensemble : grande tenue de souffrance mentale"] = {
262431,
},
["Ensemble : armure de la toundra ombrageuse"] = {
262432,
},
["Ensemble : atours de sentinelle cramoisie"] = {
262433,
},
["Ensemble : armure de plaques d’aurépine"] = {
262434,
},
["Annihilateur de bestioles"] = {
269305,
},
["Purger la corruption"] = {
262558,
},
["Synthèse d’objet légendaire"] = {
262946,
},
["Baiser aile-de-bile"] = {
262960,
},
["Barrière de sang"] = {
329840,
329852,
},
["Dynamite imprégnée d’azérite"] = {
262990,
},
["Torche ardente"] = {
268808,
},
["Manipulateur des Titans"] = {
263088,
},
["Fauconnerie"] = {
263343,
},
["Bâton de feu"] = {
263401,
},
["Collecte de l’encre"] = {
263538,
},
["Restauration de gemme de mandeciel"] = {
263619,
},
["Navrecorne zandalari"] = {
263707,
},
["Fléchette d’inoculation"] = {
263762,
},
["Présence intimidante"] = {
288641,
},
["Peau d’obsidienne"] = {
316651,
},
["Lame couverte d’azérite"] = {
263909,
},
["Coalescence"] = {
393995,
},
["Tourbillon élémentaire"] = {
263984,
},
["Entendez mon appel"] = {
263987,
},
["François"] = {
264001,
},
["Stabilisation d’élémentaire de magma"] = {
264046,
},
["Brutosaure de caravane puissant"] = {
264058,
},
["Parchemin mystérieux"] = {
265708,
},
["Lunettes corgi suroptimisées"] = {
264091,
},
["Parchemin de transcription"] = {
264149,
},
["En rythme"] = {
264198,
},
["Potion affaiblissante"] = {
264217,
},
["Potion d’habileté martiale"] = {
264276,
},
["Anabolisation"] = {
286027,
},
["Fléchette empoisonnée"] = {
264402,
},
["Nourrir le bébé"] = {
264559,
},
["Parchemin de bataille d’Intelligence"] = {
264760,
},
["Parchemin de bataille de Cri de guerre"] = {
264761,
},
["Parchemin de bataille de Robustesse"] = {
264764,
},
["Ensemble : armure en plaques de défenseur sha’tari"] = {
264826,
},
["Ensemble : tenue de combat des Loups-de-Givre"] = {
264835,
},
["Ensemble : atours de cérémonie de Karabor"] = {
264837,
},
["Lunette du Nid-de-pie"] = {
264877,
264962,
},
["Détecteur de pièces aimanté"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Mojo de vision de Talanji"] = {
264922,
},
["Lunette d’empressement en monélite"] = {
264959,
264967,
},
["Hache de guerre embrasée"] = {
265000,
},
["Bâton du bois de la Pénombre"] = {
265003,
},
["Archeus"] = {
265025,
},
["Phytolame"] = {
265027,
},
["Sombrelame runique"] = {
265034,
},
["Griffe du ténébromancien"] = {
265036,
},
["Croissant sanglant"] = {
265057,
},
["Griffe-sinistre"] = {
265066,
},
["Menace noire"] = {
265071,
},
["Le Ziggler"] = {
265072,
},
["Eventreur silithide"] = {
265073,
},
["Murmures des profondeurs"] = {
458863,
},
["Outil de désarmement de Shoni"] = {
265078,
},
["Marteau-tempête de chevaucheur de griffon"] = {
265079,
},
["Epée de légende de Linken"] = {
265082,
},
["Munitions givrées"] = {
265095,
265102,
},
["Sceptre ensorceleur d’enchanteur"] = {
265112,
},
["Déphaseur temporel instable"] = {
265116,
283915,
283916,
},
["Investigation de Morph-E"] = {
265141,
},
["Vengeresse d’argent"] = {
265167,
},
["Pointe-de-Darrow"] = {
265174,
},
["Marteau os-transis"] = {
265176,
},
["Utiliser le remède"] = {
265199,
},
["Marteau de guerre en platine chatoyant"] = {
265230,
},
["Trucideur"] = {
265233,
},
["Tueuse d’Hameya"] = {
265234,
},
["Cracheur d’ichor"] = {
265238,
},
["Quel’Serrar"] = {
265255,
},
["Epée de coureur"] = {
265266,
},
["Main d’ébène"] = {
265270,
},
["Lame d’infini"] = {
265285,
},
["Vis’kag le Saigneur noirci"] = {
265310,
},
["Quel’Serrar resplendissante"] = {
265317,
},
["Quel’Serrar brunie"] = {
265327,
},
["Vis’kag le Saigneur trempé"] = {
265331,
},
["Sacrifice rituel"] = {
279966,
},
["Saule pétrifié"] = {
292824,
},
["Tranche-destin de Main-Noire"] = {
292975,
},
["Dolescie de Main-Noire"] = {
265416,
},
["Mornelame de Shahram"] = {
292991,
},
["Saule dégoulinant"] = {
265421,
},
["Teinture de puissance fractionnée"] = {
265440,
},
["Charmeur de serpent"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Vapeurs de rage caustique"] = {
265508,
},
["Administrer l’antivenin"] = {
265510,
},
["Peinture pour cible"] = {
265593,
},
["Déverrouillage de cage de fortune"] = {
265784,
},
["Herboristerie de Zandalar"] = {
267458,
},
["Minage de Zandalar"] = {
267482,
},
["Dépeçage de Zandalar"] = {
267486,
},
["Planter une bannière"] = {
272019,
292178,
375846,
1218068,
},
["Création d’un tout-terrain Xiwyllag"] = {
265935,
},
["Châssis renforcé en monélite"] = {
265937,
},
["Bandelettes rituelles"] = {
265946,
},
["Toucher d’or"] = {
265954,
},
["Toucher du vaudou"] = {
266018,
},
["Hurlement de motivation"] = {
266047,
},
["Traqueur des tombes"] = {
266058,
},
["Scission d’essence"] = {
278501,
},
["Raptor zombifié zinzin"] = {
266229,
},
["Lance-flammes de Baille-Fonds breveté"] = {
266310,
},
["Albatros bourbeux"] = {
266925,
},
["Globules d’azérite"] = {
266936,
},
["Fiole odorante"] = {
266966,
},
["Suite de Marées"] = {
267081,
276135,
},
["Suite de Bourrasques"] = {
267083,
276123,
},
["Suite de Fonds"] = {
267085,
276176,
},
["Suite de Blocus"] = {
267087,
276202,
},
["Petit élémentaire en bouteille"] = {
267177,
},
["Explosion de baril rouge"] = {
267193,
},
["Charme apaisant"] = {
267224,
},
["Kua’fon"] = {
267270,
},
["Murmure de Jani"] = {
267272,
},
["Loup redoutable mag’har"] = {
267274,
},
["Dé équilibré de Sweete"] = {
274835,
},
["Pierre de foyer zuldazari"] = {
267381,
},
["Glande à venin nocif"] = {
267402,
},
["Archéologie de Zandalar"] = {
267490,
},
["Artisanat de Zandalar"] = {
267498,
},
["Téléportation : Silithus"] = {
267619,
},
["Vitesse vitale"] = {
267665,
},
["Vents de la guerre"] = {
267671,
},
["Veines d’azérite"] = {
267683,
},
["Lier la clé mythique au donjon Fourré Sombrecœur"] = {
267835,
},
["Lier la clé mythique au donjon Bastion du Freux"] = {
267846,
},
["Lier la clé mythique au donjon Cathédrale de la Nuit éternelle"] = {
267847,
},
["Lier la clé mythique au donjon La cour des Étoiles"] = {
267848,
},
["Lier la clé mythique au donjon L’Œil d’Azshara"] = {
267849,
},
["Lier la clé mythique au donjon Salles des Valeureux"] = {
267850,
},
["Lier la clé mythique au donjon La Gueule des âmes"] = {
267851,
},
["Lier la clé mythique au donjon Karazhan : bas"] = {
267852,
},
["Lier la clé mythique au donjon Karazhan : sommet"] = {
267853,
},
["Lier la clé mythique au donjon Siège du triumvirat"] = {
267854,
},
["Lier la clé mythique au donjon L’Arcavia"] = {
267855,
},
["Lier la clé mythique au donjon Caveau des Gardiennes"] = {
267856,
},
["Régler le niveau de la clé mythique sur 15"] = {
267857,
},
["Régler le niveau de la clé mythique sur 16"] = {
267858,
},
["Régler le niveau de la clé mythique sur 17"] = {
267860,
},
["Régler le niveau de la clé mythique sur 18"] = {
267861,
},
["Régler le niveau de la clé mythique sur 19"] = {
267862,
},
["Régler le niveau de la clé mythique sur 20"] = {
267863,
},
["Régler le niveau de la clé mythique sur 21"] = {
267864,
},
["Régler le niveau de la clé mythique sur 22"] = {
267865,
},
["Régler le niveau de la clé mythique sur 23"] = {
267866,
},
["Régler le niveau de la clé mythique sur 24"] = {
267867,
},
["Régler le niveau de la clé mythique sur 25"] = {
267868,
},
["Régler le niveau de la clé mythique sur 26"] = {
267869,
},
["Régler le niveau de la clé mythique sur 27"] = {
267870,
},
["Régler le niveau de la clé mythique sur 28"] = {
267871,
},
["Régler le niveau de la clé mythique sur 29"] = {
267872,
},
["Régler le niveau de la clé mythique sur 30"] = {
267873,
},
["En route"] = {
267879,
},
["Ferme-blessures"] = {
267880,
},
["Guérison concentrée"] = {
267882,
},
["Sauveur"] = {
267883,
441150,
441151,
},
["Frisson tonifiant"] = {
267884,
},
["Récupération éphémère"] = {
267886,
},
["Présages bénis"] = {
267889,
},
["Croissance synergiste"] = {
267892,
},
["Jeter la dynamite"] = {
267895,
273385,
},
["Cœur d’Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Bogues de spores persistantes"] = {
268035,
},
["Ajouter l’affixe Tyrannique à la clé mythique"] = {
268036,
},
["Ajouter l’affixe Fortifié à la clé mythique"] = {
268037,
},
["Ajouter l’affixe Grouillant à la clé mythique"] = {
268038,
},
["Ajouter l’affixe Volcanique à la clé mythique"] = {
268039,
},
["Ajouter l’affixe Fébrile à la clé mythique"] = {
268040,
},
["Ajouter l’affixe Déchaîné à la clé mythique"] = {
268041,
},
["Ajouter l’affixe Nécrotique à la clé mythique"] = {
268042,
},
["Ajouter l’affixe Galvanisant à la clé mythique"] = {
268049,
},
["Ajouter l’affixe Aggravé à la clé mythique"] = {
268051,
},
["Ajouter l’affixe Sanguin à la clé mythique"] = {
268052,
},
["Ajouter l’affixe Sismique à la clé mythique"] = {
268053,
},
["Ajouter l’affixe Explosif à la clé mythique"] = {
268055,
},
["Ajouter l’affixe Détonant à la clé mythique"] = {
268056,
},
["X-P100Z"] = {
268128,
},
["Bigorneau saumâtre"] = {
268191,
},
["Faveur de mande-trombe"] = {
268314,
281651,
},
["Pêche sur sable"] = {
268395,
},
["Cœur de résonance élémentaire"] = {
268441,
},
["Potion volatile"] = {
284059,
},
["Graine-orage d’ancien"] = {
268503,
},
["L’heure du thé !"] = {
268504,
},
["Carillon du grand vent"] = {
268506,
},
["Négocier de la puissance"] = {
268507,
},
["Relique des Faiseurs"] = {
268508,
},
["Plongeon dans la boue"] = {
268526,
},
["Mélodie de la sirène"] = {
268512,
},
["Service public"] = {
268514,
},
["Spore d’effroi"] = {
268516,
},
["Alguelin de primaliste"] = {
325687,
},
["Mur de son"] = {
268531,
},
["Besoins comblés"] = {
268533,
},
["Clou du spectacle"] = {
268535,
},
["Éclairs en bouteille"] = {
268544,
},
["Exposition"] = {
268546,
},
["Fierté du griffon"] = {
268550,
},
["Ampoule d’huile bouillonnante"] = {
268553,
},
["Pot de miel lumineux"] = {
268557,
},
["Perles rituelles de Rikal"] = {
268566,
},
["Rempart des multitudes"] = {
268595,
},
["Vision du maître"] = {
268603,
},
["Affolé par le sang"] = {
268605,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulateur de toute-puissance"] = {
268610,
},
["Houle du vaudou"] = {
268617,
},
["Frénésie de dimeurtrodon"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Morsure du requin"] = {
268624,
},
["Donner une friandise"] = {
417648,
},
["Angle presque mort"] = {
268758,
},
["Longue-vue de capitaine de l’effroi"] = {
268771,
},
["Sang de mes ennemis"] = {
268828,
},
["Navigation polyvalente"] = {
268852,
268879,
},
["Navigation rapide"] = {
268894,
268897,
},
["Navigation magistrale"] = {
268901,
268903,
},
["Navigation meurtrière"] = {
268907,
268909,
},
["Navigation assurée"] = {
268913,
268915,
},
["Bond sismique"] = {
435454,
435510,
435729,
435757,
},
["Planter"] = {
430927,
},
["Filet en lin battu par les marées"] = {
268965,
},
["Filet lesté de haute mer"] = {
268966,
},
["Potion de viandification"] = {
268985,
},
["Branche de bûcher"] = {
268999,
},
["Passe-partout en monélite"] = {
269062,
},
["Parchemin de déverrouillage"] = {
280493,
},
["Bombe de mojo de Bombe-samdi"] = {
269068,
},
["Enchantement de ceinture (Bouclier plasma miniaturisé)"] = {
269123,
},
["Mousse étoilée fumante"] = {
269229,
271196,
},
["Gantelets du combattant honorable en plaques"] = {
269422,
269423,
},
["Bottes du combattant honorable en plaques"] = {
269425,
269426,
},
["Grèves du combattant honorable en plaques"] = {
269446,
269447,
},
["Sangle du combattant honorable en plaques"] = {
269449,
269450,
},
["Garde-bras du combattant honorable en plaques"] = {
269452,
269453,
},
["Bouclier du combattant honorable"] = {
269459,
269460,
},
["Sabre d’abordage du combattant honorable"] = {
269465,
269466,
},
["Fracasseur du combattant honorable"] = {
269471,
269472,
},
["Perforeuse du combattant honorable"] = {
269477,
269478,
},
["Arme d’hast du combattant honorable"] = {
269480,
269481,
},
["Filet à voletins"] = {
277396,
},
["Métamorphose : plante"] = {
269485,
271013,
},
["Bottines du combattant honorable en cuir"] = {
269517,
269518,
},
["Gantelets du combattant honorable en cuir"] = {
269520,
269521,
},
["Jambières du combattant honorable en cuir"] = {
269523,
269524,
},
["Sangle du combattant honorable en cuir"] = {
269526,
269527,
},
["Garde-bras du combattant honorable en cuir"] = {
269529,
269530,
},
["Bottines du combattant honorable en mailles"] = {
269532,
269533,
},
["Gantelets du combattant honorable en mailles"] = {
269535,
269536,
},
["Jambières du combattant honorable en mailles"] = {
269538,
269539,
},
["Sangle du combattant honorable en mailles"] = {
269541,
269542,
},
["Garde-bras du combattant honorable en mailles"] = {
269544,
269545,
},
["Arc du combattant honorable"] = {
269553,
269554,
},
["Fil ensorcelé plumeux"] = {
269558,
},
["Cape du combattant honorable en satin"] = {
269597,
269598,
},
["Bottes du combattant honorable en satin"] = {
269600,
269601,
},
["Mitaines du combattant honorable en satin"] = {
269603,
269604,
},
["Pantalon du combattant honorable en satin"] = {
269606,
269607,
},
["Ceinture du combattant honorable en satin"] = {
269609,
269610,
},
["Brassards du combattant honorable en satin"] = {
269612,
269613,
},
["Breuvage revigorant"] = {
269621,
374203,
375881,
},
["Ping Golems"] = {
269705,
},
["Sceptre ensorceleur du combattant honorable"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Discombobulateur du combattant honorable"] = {
269725,
269726,
},
["Destructeur tempête-d’acier du combattant honorable"] = {
269728,
269729,
},
["Bâton intuitif du combattant honorable"] = {
269735,
269736,
},
["Calice du combattant honorable ciselé"] = {
269741,
269742,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Lier la clé mythique au donjon Repaire de Neltharion"] = {
269876,
},
["Pouvoir de Zem’lan déchaîné"] = {
269884,
},
["Acharnement résiduel"] = {
269886,
},
["Temps d’ébullition"] = {
269888,
},
["Hut C Credit"] = {
269962,
},
["Assemblage du télescope"] = {
269971,
},
["Bombe de farine"] = {
270020,
},
["Rune d’amélioration de bataille"] = {
270058,
317065,
},
["Libération des rats"] = {
270163,
},
["Miniaturiseur"] = {
428792,
},
["Frappe purificatrice"] = {
279078,
},
["Pizza à l’ananas"] = {
270372,
},
["Roncebaie"] = {
270395,
},
["Miroir sombre"] = {
270413,
},
["Miroir arcanique"] = {
270417,
},
["Sabot-fourchu de guerre vicieux"] = {
270560,
},
["Champion d’Azeroth"] = {
280710,
},
["Planter un arbrisseau"] = {
270585,
},
["Sillage des tempêtes"] = {
289354,
},
["Correction arcanique"] = {
270669,
},
["Téléportation à Xibala"] = {
270721,
},
["Gemme d’âme de tissetoile"] = {
270809,
},
["Nautile de Hadal"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Ro’bombe à fragmentation"] = {
271011,
},
["Mort subite de Nathanos"] = {
271012,
279403,
},
["Conque des sombres murmures"] = {
271072,
},
["Œil du boucher"] = {
271104,
},
["Lustre doré"] = {
271107,
},
["Mèche de la mageflamme"] = {
271117,
},
["Canon mobile kultirassien"] = {
271190,
},
["Maîtrise du maléfice"] = {
271249,
},
["Pierre de foyer sûre"] = {
271366,
},
["Gros bouton rouge de Razzbam"] = {
271374,
286603,
358833,
},
["Jeu des carapaces"] = {
290618,
},
["Pierre de foyer refroidie"] = {
271433,
},
["Poupée vaudou couverte de moisissures"] = {
271462,
},
["Tir au canon à main"] = {
271480,
},
["Carapace cristalline"] = {
271536,
},
["Blindage ablatif"] = {
271540,
},
["Havre scintillant"] = {
271557,
},
["Boîte à musique de dame Malvoie"] = {
271631,
271683,
},
["Chien du magma sombrefer"] = {
271646,
},
["Glaive de Vol’jin"] = {
271795,
275713,
},
["Fonte du foudrargent"] = {
271802,
},
["Bésicles synthétiques AZ3-R1-T3"] = {
272057,
272058,
},
["Lunettes à engrenages AZ3-R1-T3"] = {
272060,
272061,
},
["Verres bifocaux bioniques AZ3-R1-T3"] = {
272063,
272064,
},
["Binocles orthogonaux AZ3-R1-T3"] = {
272066,
272067,
},
["Rugissement de Rezan"] = {
272071,
},
["Atténuateur d’intrusion magique"] = {
272126,
},
["Sphère d’oubli"] = {
435313,
435854,
436724,
},
["Déverrouiller"] = {
363810,
},
["Tête de Tongo"] = {
272310,
},
["Sceau du destin implacable"] = {
363804,
},
["Ire de Zul"] = {
363806,
},
["Lancer l’oignon"] = {
272442,
},
["Chauve-souris pestiférée de Fossoyeuse"] = {
272472,
},
["Parchemin de purification"] = {
272476,
},
["Potamodonte de guerre vicieux"] = {
272481,
},
["Tranche-pétale"] = {
278880,
},
["Coupures profondes"] = {
272684,
},
["Mâchoire dentelée"] = {
272717,
},
["Citadelle glacée"] = {
272718,
},
["Destin purulent"] = {
272738,
},
["Amas de feux de brousse"] = {
272742,
336895,
},
["Le Noirsillage"] = {
272770,
},
["Invocation de Mini Abominus"] = {
272771,
},
["Invocation de cap’taine Ti’Biscuit"] = {
272772,
},
["Moment de repos"] = {
272775,
},
["Lueur pénétrante"] = {
272780,
},
["Dialogue brûlant"] = {
272788,
},
["Breuvage bouillant"] = {
272792,
},
["Essence fongique"] = {
272802,
},
["Poings de fer"] = {
272804,
},
["Piétiner les faibles"] = {
272836,
},
["Voie étoilée"] = {
272871,
},
["Illumination insupportable"] = {
272891,
},
["Puissance du vengeur"] = {
272898,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Ping Slain Hunter"] = {
272926,
},
["Flammes d’empressement"] = {
272932,
},
["Morsure d’ombre"] = {
272944,
},
["Combustion accélérée"] = {
272955,
},
["Glace compactée"] = {
272968,
},
["Rempart de lumière"] = {
272976,
},
["Foudre volcanique"] = {
272978,
},
["Douleur délectable"] = {
272983,
},
["Amorce primordiale"] = {
272992,
},
["Souffle de martyr"] = {
273027,
},
["Marche de l’esprit"] = {
441577,
441578,
},
["Cimetière de pointes d’os"] = {
273088,
},
["Froid latent"] = {
273093,
},
["Abjecte création"] = {
273095,
},
["Fureur de Rezan"] = {
273790,
429228,
},
["Invocation d’un rejeton de Merephta"] = {
273159,
},
["Invocation d’une gelée sale"] = {
273184,
},
["Invocation de Poda"] = {
273195,
},
["Invocation de Poutou"] = {
273215,
},
["Armure infernale"] = {
273236,
},
["Totem bouillonnant"] = {
273256,
},
["Cor val’kyr"] = {
273258,
},
["Brouillard de rage"] = {
273262,
},
["Poison latent"] = {
273283,
},
["Technique du lever de soleil"] = {
273291,
},
["Huile de poisson aromatique"] = {
273293,
},
["Protéger et sévir"] = {
273307,
},
["Sanctuaire béni"] = {
273313,
},
["Moissonneur de pensées"] = {
273319,
288340,
},
["Tempête mentale"] = {
273326,
},
["Brumes débordantes"] = {
273328,
},
["Préchauffage"] = {
273331,
},
["Férocité indomptée"] = {
273338,
},
["Instincts magistraux"] = {
273344,
},
["Hiver sans fin"] = {
273346,
},
["Pouvoir de la lune"] = {
273367,
},
["Vengeance de la nuit"] = {
273418,
},
["Frappes chancelantes"] = {
273464,
},
["Invocation de grenouilles"] = {
273478,
},
["Tourner la lame"] = {
273488,
},
["Invocation d’une sorcière dansante"] = {
273491,
},
["Accès de compassion"] = {
273513,
},
["Trépas inévitable"] = {
273521,
},
["Brûlure ombreuse"] = {
273523,
},
["Crogg des tréfonds Putrides"] = {
273541,
},
["Divinité déterminée"] = {
273553,
},
["Doute de l’esprit"] = {
273559,
},
["Flux et reflux"] = {
273597,
},
["Invocation d’un jeune cobra gardien"] = {
273839,
},
["Cadavre"] = {
388370,
},
["Invocation d’un crogg"] = {
274790,
},
["Planification méticuleuse"] = {
273682,
},
["Téléportation : Boralus"] = {
289284,
},
["Gravure de Maokka"] = {
273799,
},
["Infusion chancre-née"] = {
273823,
},
["Secrets des profondeurs"] = {
273829,
},
["Transfusion contaminée"] = {
273834,
},
["Invocation d’un poulet vengeur"] = {
273869,
},
["Nord géographique"] = {
273935,
},
["Esprits galvanisés"] = {
273942,
},
["Lunette de longue-vue"] = {
273955,
},
["Volonté du Loa"] = {
273975,
},
["Vitesse des esprits"] = {
273991,
},
["Sang médullaire"] = {
274057,
},
["Contagion glaciale"] = {
274070,
},
["Supérulence"] = {
274081,
},
["Anneau de Brasse-Gueule"] = {
274086,
},
["Assimilation complète"] = {
274106,
},
["Invocation de Bec-Galant"] = {
274145,
},
["Ceinture de navrecorne cloutée"] = {
274155,
},
["Invocation de Taptaf"] = {
274353,
},
["Gâteaux sortis du four de Marie"] = {
276214,
},
["Invocation d’un revenant restauré"] = {
274380,
},
["Brasier solaire"] = {
274397,
},
["Fureur de la jungle"] = {
274424,
},
["Tic-tac incessant"] = {
274429,
},
["Reverdissement"] = {
274432,
},
["Danse de mort"] = {
274441,
},
["Vision infaillible"] = {
274444,
},
["Frénésie du berserker"] = {
274472,
},
["Invocation d’un raptor squelette"] = {
274477,
},
["Banane kajafiée"] = {
274484,
},
["Lancement de quête"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279477,
279521,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Roulé-boulé"] = {
337294,
},
["Pression des Arcanes"] = {
274594,
},
["Maître du feu"] = {
274596,
},
["Hippogriffe de Teldrassil"] = {
274610,
},
["Inspir-1-génieur"] = {
274644,
},
["Bombe explose-tonneau"] = {
274754,
},
["Invocation d’un masque tiki enchanté"] = {
274760,
},
["Invocation de Momie"] = {
274776,
},
["Rapidité de ralliement"] = {
274847,
},
["Fil ensorcelé résistant"] = {
274973,
},
["Lance des marées zeth’jir"] = {
275042,
},
["Lasso à alpaga électrifié sans danger"] = {
275066,
},
["Gemme d’acquiescement"] = {
275089,
},
["Combiner les fragments abyssaux"] = {
275121,
},
["Flacon d’invisibilité"] = {
275122,
},
["Jeter dans le Vide"] = {
275265,
},
["Carapace rigide"] = {
275350,
},
["Minuscule masque vaudou"] = {
275369,
},
["Calamité en cascade"] = {
275372,
},
["Écho des élémentaires"] = {
275381,
},
["Potentiel explosif"] = {
275395,
},
["Poudrière"] = {
275425,
},
["Minuscule casque de plongée"] = {
275446,
},
["Révélations divines"] = {
275463,
},
["Lumière intérieure"] = {
275477,
},
["Guérison croissante"] = {
275488,
},
["Justice indomptable"] = {
275496,
},
["Epreuve de puissance"] = {
275529,
},
["Profondeur des ombres"] = {
275541,
},
["Litanie dévote"] = {
275602,
},
["Serpent de sang de Nazjatar"] = {
275623,
},
["Coups pulvérisants"] = {
275632,
},
["Murmures des Damnés"] = {
275722,
},
["Oculaire révélateur portable"] = {
275755,
},
["Pterreurdactyle cobalt"] = {
275837,
},
["Traqueur des marais capturé"] = {
275838,
},
["Rase-dunes volduni"] = {
275840,
},
["Grouillante de sang de l’Expédition"] = {
275841,
},
["Griffon sombre des Malvoie"] = {
275859,
},
["Blindage renforcé"] = {
275860,
},
["Garde-côte chantorage"] = {
275866,
},
["Éclaireur des mers des Portvaillant"] = {
275868,
},
["Lame des ombres"] = {
275896,
},
["Groin de cochon"] = {
275903,
},
["Griffes tordues"] = {
275906,
},
["Marché de Bwonsamdi"] = {
288186,
},
["Hurlement résonnant"] = {
275917,
},
["Étreinte des Ténébrants"] = {
275924,
},
["Décomposition lancinante"] = {
275929,
},
["Puissance tumultueuse"] = {
275934,
},
["Pics brumeux"] = {
275975,
},
["Mâchoires de fer"] = {
276021,
},
["Truffe violette"] = {
276024,
},
["Truffe délicieuse"] = {
276041,
},
["Marque du dauphin"] = {
276058,
},
["Glyphe du dauphin"] = {
276059,
},
["Fil empoisonné"] = {
276072,
},
["Marque du saute-vagues"] = {
276087,
},
["Glyphe du saute-vagues"] = {
276088,
},
["Marque de l’humble voltigeur"] = {
276120,
},
["Glyphe de l’humble voltigeur"] = {
276121,
},
["Point du jour"] = {
276152,
},
["Écorce crevassée"] = {
276155,
},
["Application d’équipement"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["Bénédiction des eaux"] = {
276226,
},
["Bottes de saut de Kelsey"] = {
276421,
},
["Bottes de marche sur l’eau de Kelsey"] = {
276442,
},
["Suppression de Résidu abyssal"] = {
276654,
},
["Récolter la tempête"] = {
276674,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Création de faille du Vide"] = {
276689,
},
["Démolir la barrière"] = {
276769,
},
["Flacon mystique"] = {
276970,
},
["Chaudron mystique"] = {
276972,
276976,
276977,
},
["Offrir l’essence abjecte"] = {
277122,
},
["Rapport de reconnaissance"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Insigne de gladiateur"] = {
277182,
345229,
},
["Écusson de gladiateur"] = {
277185,
345228,
},
["Emblème de gladiateur"] = {
277187,
345231,
357596,
},
["Âme tourmentée"] = {
1306916,
},
["Ancre personnelle"] = {
277425,
},
["Baa’l"] = {
277461,
},
["Administrer le remède"] = {
277546,
},
["Ensemble : habit des eaugures"] = {
277554,
311272,
},
["Chili de Haw’li"] = {
277572,
},
["Résistance à l’épreuve"] = {
277636,
},
["Fureur infinie"] = {
277638,
},
["Onde sismique"] = {
277639,
},
["Chaos absolu"] = {
277644,
},
["Visée précise"] = {
277651,
},
["Bestialité"] = {
277653,
},
["Sillon de braises"] = {
277656,
},
["Crues bienfaisantes"] = {
277658,
},
["Tunnel de glace"] = {
277663,
},
["Bénédiction de Niuzao"] = {
277665,
},
["Résonance ancestrale"] = {
277666,
},
["Afflux de vie"] = {
277667,
},
["Coup de pied circulaire fulgurant"] = {
277669,
},
["Choc synaptique"] = {
277671,
},
["Incandescence rayonnante"] = {
277674,
},
["Défense judicieuse"] = {
277675,
},
["Incursion expéditive"] = {
277676,
},
["Droit divin"] = {
277678,
},
["Don d’absolution"] = {
277680,
},
["Lumière éternelle"] = {
277681,
},
["Apparitions malveillantes"] = {
277682,
},
["14e anniversaire de WoW"] = {
277952,
},
["Ensemble : armure jouet"] = {
277955,
277956,
},
["Porte un harpon"] = {
277962,
},
["Sculpte-sang"] = {
278053,
},
["Bottes-fusées"] = {
456028,
},
["Élan titanesque"] = {
278067,
},
["Surcharge titanesque"] = {
382822,
},
["Inoculation d’anticorps mutants"] = {
278081,
},
["Prouesse critique"] = {
278109,
},
["Seringue d’infirmité consanguine"] = {
278112,
},
["Sabre tempête-d’acier"] = {
278133,
},
["Corpuscule frénétique"] = {
278140,
},
["Régression systématique"] = {
278152,
},
["Puissance rémanente"] = {
278154,
},
["Regard de Xalzaix"] = {
278158,
},
["Tentacule de G’huun vaincu"] = {
278161,
},
["Bâton de foudre"] = {
443471,
443498,
},
["Aiguillons d’écorce"] = {
278227,
},
["Fureur du seigneur de la forêt"] = {
278231,
},
["La pomme croquée"] = {
278234,
},
["Pierre de foyer de Grandpère Hiver"] = {
278244,
},
["Tempête de tranchefeuille"] = {
278248,
},
["Tempête aviaire"] = {
278251,
},
["Vibro-amélioré"] = {
278260,
},
["Sagesse du seigneur de la forêt"] = {
278267,
},
["Force de Kraulok"] = {
278287,
},
["Pomme pourrie"] = {
317252,
},
["Sillage du malheur"] = {
278317,
},
["Haine sanglante"] = {
278356,
},
["Fureur hérissée"] = {
278364,
},
["Torche imbibée de poix"] = {
278367,
},
["Aiguisé"] = {
278376,
},
["Cruauté augmentée"] = {
278831,
},
["Sombre intensité"] = {
278378,
},
["Tempête aquatique"] = {
278382,
},
["Tempête roussie"] = {
278383,
},
["Appel de la trombe"] = {
278385,
},
["Instincts au cœur gelé"] = {
278389,
},
["Détecteur d’azérite de fortune"] = {
278411,
},
["Arme runique éternelle"] = {
278479,
},
["Givre funeste"] = {
278480,
},
["Ulcérations"] = {
278482,
},
["Ossements des damnés"] = {
278484,
},
["Ultime surprise"] = {
278489,
},
["Lames assoiffées"] = {
278493,
},
["Planeur de tempête"] = {
278499,
},
["Rayon de rage pure"] = {
278500,
},
["Cycle de liens"] = {
278502,
},
["Soleil de plomb"] = {
278505,
},
["Fragments lunaires"] = {
278507,
},
["Lacérations frénétiques"] = {
278509,
},
["Régénération sanglante"] = {
278510,
},
["Courroux du gardien"] = {
278511,
},
["Saumon de minuit"] = {
278512,
},
["Chef de meute"] = {
278528,
},
["Frénésie dévorante"] = {
278529,
},
["Rechargement rapide"] = {
278530,
},
["Survie en terre hostile"] = {
278532,
},
["Combat singulier"] = {
278533,
},
["Étincelle galvanisante"] = {
278536,
},
["Écho explosif"] = {
278537,
},
["Propagation enflammée"] = {
278538,
},
["Esprit avivé"] = {
278539,
},
["Étreinte algide"] = {
278542,
},
["Pierre de foyer du Cavalier sans tête"] = {
278559,
},
["Enseignements de Niuzao"] = {
278569,
},
["Actions insaisissables"] = {
278571,
},
["Elévation spirituelle"] = {
278576,
},
["Frappes méridiennes"] = {
278580,
},
["Grâce du justicier"] = {
278593,
},
["Éveil de l’aube"] = {
278594,
},
["Poussée de bouclier"] = {
278605,
},
["Détermination de l’avant-garde"] = {
278609,
},
["Inquisiteur implacable"] = {
278617,
337297,
},
["Sermon condescendant"] = {
278629,
},
["Luminescence rémanente"] = {
278643,
},
["Mot de guérison"] = {
278645,
},
["Flamme sacrée"] = {
278655,
},
["Phénix spectral"] = {
278656,
},
["Chœur dément"] = {
278661,
},
["Asphyxie sournoise"] = {
278666,
},
["Paradis perdu"] = {
278675,
},
["Botte secrète"] = {
278676,
},
["Prélude à la danse"] = {
278681,
},
["Fatalité inexorable"] = {
278683,
},
["Harmonie naturelle"] = {
278697,
},
["Appel de Wa’mundi"] = {
278712,
},
["Esprits jaillissants"] = {
278715,
},
["Tempête fracassante"] = {
278719,
},
["Soubresaut fébrile"] = {
278721,
},
["Appel effroyable"] = {
278727,
},
["Météore démoniaque"] = {
278737,
},
["Savoir interdit"] = {
278738,
},
["Tumulte retentissant"] = {
278747,
},
["Enfer chaotique"] = {
278748,
},
["Rage débordante"] = {
278757,
},
["Déluge intrépide"] = {
278758,
},
["Représailles cruelles"] = {
278760,
},
["Forteresse inébranlable"] = {
278765,
},
["Raie de la Grande mer"] = {
278803,
},
["Ruse du Lion"] = {
278806,
},
["Grâce du Lion"] = {
278815,
},
["Gelure des runes"] = {
278859,
},
["Turbo-chargé"] = {
278864,
},
["Pylône électrique mécanique"] = {
278869,
},
["Lancer de verre tiki"] = {
278872,
278879,
},
["Voile spectral"] = {
278873,
},
["Antennes conductrices"] = {
278874,
},
["Tentacule venimeux"] = {
278876,
},
["Rosée bourdonnante"] = {
278878,
},
["Grain en bouteille"] = {
278897,
},
["Abdomen de luisant"] = {
278903,
},
["Écaille brise-pierres"] = {
278907,
},
["Empennage infaillible"] = {
278908,
},
["Dent finement crantée"] = {
278911,
},
["Lancer de poisson-globe luminescent"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Désamorçage"] = {
278927,
},
["Deckstrier flamboyant"] = {
278966,
},
["Méduse des vagues"] = {
278979,
},
["Tonneau cible gnolle"] = {
279063,
},
["Biscuit pour familier spectral"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Invocation de totem de fête"] = {
279072,
},
["Méduse disco"] = {
279073,
},
["Foyer d’Akunda"] = {
279076,
},
["Crâne de voyageur"] = {
279083,
},
["Combustion des bestioles"] = {
279092,
},
["Lancer un engin explosif"] = {
279100,
},
["Lamotte"] = {
279129,
},
["Potion de bataille d’Intelligence"] = {
279151,
279164,
},
["Potion de bataille d’Agilité"] = {
279152,
279161,
},
["Potion de bataille de Force"] = {
279153,
279170,
},
["Potion de bataille d’Endurance"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Combat à mort"] = {
279172,
},
["Anguille abyssale"] = {
279205,
},
["Bourdon des alizés"] = {
279206,
},
["Épervier de Corlain"] = {
279207,
},
["Porcelet de Drustvar"] = {
279208,
},
["Queue-de-coton frénétique"] = {
279209,
},
["Glisseuse croc-de-fiel"] = {
279210,
},
["Ara à grandes ailes"] = {
279211,
},
["Chien de prairie mécanique"] = {
279212,
},
["Jeune maccarbre"] = {
279213,
},
["Petit navrecorne"] = {
279214,
},
["Croque-mollets zandalari"] = {
279215,
},
["Larve de sanguivore"] = {
279216,
},
["Tragg le Curieux"] = {
279217,
},
["Mini Ben’fon"] = {
279218,
},
["Avorton ranishu"] = {
279219,
},
["Petit de Jani"] = {
279220,
},
["Crapaud des marécages"] = {
279221,
},
["Maléficieur maudit"] = {
279224,
},
["Bébé saurolisque"] = {
279225,
},
["Papillonneur bleu"] = {
279226,
},
["Pinceur d’eau douce"] = {
279227,
},
["Grenouille cramoisie"] = {
279228,
},
["Bernard-l’hermite spiralé"] = {
279230,
},
["Guêpe aiguillon des sables"] = {
279231,
},
["Cou’pa"] = {
279232,
},
["Flagellant carnivore"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Flancs argentés"] = {
279266,
},
["Requiné"] = {
279268,
},
["Charmeur"] = {
279270,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Donner un gâteau aux fruits secs au brutosaure"] = {
279312,
},
["+20 à l’ingénierie de Kul Tiras"] = {
279347,
},
["Assistant numérique"] = {
279359,
},
["Gantelet obstiné"] = {
279361,
},
["Sporobombe"] = {
279367,
},
["Goutte d’azérite"] = {
279365,
},
["Ensorcelant"] = {
279366,
},
["Gobeuse mécanique"] = {
279368,
},
["Tarentule géante"] = {
279371,
},
["Reine cobra"] = {
279372,
},
["Armure de ferrailleur vulpérin"] = {
279407,
},
["Bannière de bataille volduni"] = {
279408,
},
["Pièce du boucher"] = {
279426,
},
["Ornithosaure perdu"] = {
279433,
},
["Bébé crogg"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
},
["Falcilusk du conquérant"] = {
279454,
},
["Mustang des hautes-terres"] = {
279456,
},
["Mustang des hautes-terres dressé"] = {
279457,
},
["Vengeur du Crépuscule"] = {
279466,
},
["Bondisseur rochecorne"] = {
279467,
},
["Molosse éternel de Qinsho"] = {
279469,
},
["Navrecorne pâle"] = {
279474,
},
["Souvenir"] = {
279486,
},
["Lance-filet automatique 5000"] = {
279490,
},
["Brume de sang"] = {
279524,
},
["Taillade sauvage"] = {
279527,
},
["Crinière épaisse"] = {
279552,
},
["Raptor albinos véloce"] = {
279569,
},
["Tique de l’effroi buveuse de sang"] = {
279576,
},
["Lames tournoyantes"] = {
279581,
},
["P’tit âne"] = {
279608,
},
["Arrache-Crâne"] = {
279611,
},
["Arachnée duveteuse"] = {
279631,
},
["Jeune pousse aldrusienne"] = {
279638,
},
["Esprit décidé"] = {
279642,
},
["Effluence du Vide"] = {
279643,
},
["Minuscule orbe de Titan"] = {
279657,
},
["Galeux"] = {
279686,
},
["Pointeur laser"] = {
279704,
},
["Ragepépie"] = {
279723,
},
["Vileplume"] = {
279724,
},
["Essence d’invocation"] = {
279740,
279758,
279764,
279792,
},
["Parchemin de rappel somptueux"] = {
279741,
},
["Vérité profonde"] = {
279742,
},
["Souris mécanique"] = {
279765,
},
["Soins du bosquet"] = {
279778,
},
["Jet d’ossement"] = {
279786,
},
["Potentiel igné"] = {
279829,
},
["Assaut glacial"] = {
279854,
},
["Impact anormal"] = {
279867,
},
["Redoutaile fanécorce"] = {
279868,
},
["Commandant suprême"] = {
279878,
},
["Rapidité de Torga"] = {
279882,
},
["Fusée détonante"] = {
279909,
},
["Frappes de la paume"] = {
279918,
},
["Lien de terre"] = {
279926,
},
["Fozlin"] = {
279929,
},
["Gazouillis"] = {
279930,
340067,
},
["Amorce de brasero"] = {
279934,
},
["Souillebedon"] = {
279963,
},
["Visage spectral"] = {
279977,
},
["Masque du Syndicat"] = {
279983,
},
["Lancer de caillou magique rigolo"] = {
279989,
},
["Malédiction malecarde"] = {
279997,
},
["Attrape-âme drust"] = {
280007,
},
["Donner une pastèque primitive au brutosaure"] = {
280050,
},
["Donner une brochette de serpent au brutosaure"] = {
280051,
},
["Glacière de Froiderage"] = {
280053,
},
["Plaque forge-profonde"] = {
280058,
},
["Plaque de Rochenoire"] = {
280059,
},
["Moustache de rat grigri"] = {
280064,
},
["Charme de lapin"] = {
280065,
},
["Cola Pieds-Légers"] = {
280070,
},
["Barre Pif Paf"] = {
280071,
},
["Boule de gomme à la menthe verte"] = {
280073,
},
["Chips « saines »"] = {
280074,
},
["Dislocation d’armure"] = {
280080,
},
["Gong fanécorce"] = {
280084,
},
["Longue-vue bricolée"] = {
280091,
},
["Drapeau de suivi"] = {
280114,
},
["Kostume de Kovork"] = {
280121,
},
["Morion de Molok"] = {
280133,
},
["Boisson Flamméclair"] = {
280134,
},
["Buzz"] = {
280157,
},
["Mini tour de siège"] = {
280185,
},
["Mini machine de guerre"] = {
280188,
},
["Tour de siège miniature"] = {
280190,
},
["Machine de guerre miniature"] = {
280196,
},
["Sorcisson"] = {
280276,
},
["Sorcisson malecarde"] = {
280282,
},
["Dague surprise"] = {
280284,
},
["Tambour rituel oomgot"] = {
280308,
},
["Tressage de jeune maccarbre"] = {
280310,
},
["Jeune solécaille"] = {
280331,
},
["Tunnelier pierre-de-sang"] = {
280332,
},
["Rodéo"] = {
280333,
},
["Bufflon croupe-musquée"] = {
280334,
},
["Jeune saumécaille"] = {
280335,
},
["Jeune kunchong"] = {
280336,
},
["Glisseur froide-lumière"] = {
280337,
},
["Tique voru’kar"] = {
280338,
},
["Étourdissement"] = {
1222735,
},
["Explosion tonitruante"] = {
280380,
},
["Reflux des marées"] = {
280402,
},
["Rite de sang"] = {
280407,
},
["Provoquer la meute"] = {
280410,
},
["Sables tourbillonnants"] = {
280429,
},
["Archive des Titans"] = {
280555,
},
["Matrice laser"] = {
280559,
},
["Gloire au combat"] = {
280577,
},
["Fureur de représailles"] = {
280579,
},
["Puissance combinée"] = {
280580,
},
["Volonté collective"] = {
280581,
},
["Concentration du combattant"] = {
280582,
},
["Résolution de Sylvanas"] = {
280598,
},
["Vérification de l’unicité"] = {
280608,
352230,
},
["Rainette gyro-ressort"] = {
280617,
},
["Sanguivore boursouflé"] = {
280618,
},
["Poulpi"] = {
280619,
},
["Puissance du libérateur"] = {
280623,
},
["Dernière offrande"] = {
280624,
},
["Front uni"] = {
280626,
},
["Précision du champ de bataille"] = {
280627,
},
["Dévouement à Anduin"] = {
280628,
},
["Bougie cire-moustache"] = {
280632,
},
["Carapasseau"] = {
280727,
},
["Sire Pinceur"] = {
280728,
},
["Gangreserre frénétique"] = {
280729,
},
["Coursier purecœur"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Bannière de guerre de héros d’Orgrimmar"] = {
280827,
},
["Bannière de guerre de champion de Hurlevent"] = {
280828,
},
["Coursier sangreforge prestigieux"] = {
281044,
},
["Pennon glorieux"] = {
281194,
},
["Bouée"] = {
409286,
},
["Ambassadeur ogre"] = {
281266,
},
["Déguisement de Trogg"] = {
281298,
},
["Hozenifié"] = {
281302,
},
["Masque de singe squelette"] = {
281303,
},
["Téléportation : Dazar’alor"] = {
289283,
},
["[DNT]"] = {
1271534,
1271535,
},
["Sceller"] = {
281423,
},
["Kam Xi’raff"] = {
281457,
},
["Loyauté de l’éveilleur"] = {
281495,
},
["Leçons de l’espace-temps"] = {
281496,
},
["Amélioration du processus"] = {
281543,
281797,
},
["Regard scrutateur de Landoi"] = {
281544,
},
["Compilation ambitieuse du choc tellurique"] = {
281547,
},
["Ajout"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["La tour à ciel ouvert"] = {
281613,
},
["Tranchant de la mort"] = {
281712,
},
["Bile vile"] = {
281720,
},
["Brise-Marine"] = {
281723,
},
["Inspecte-poussière du capitaine"] = {
281725,
},
["Ceinturon en chaîne d’ancre"] = {
281726,
},
["Alizés"] = {
281841,
},
["Test Pet"] = {
281878,
},
["Sabre de guerre noir vicieux"] = {
281887,
},
["Sabre de guerre blanc vicieux"] = {
281888,
},
["Cheval d’os blanc vicieux"] = {
281889,
},
["Cheval d’os noir vicieux"] = {
281890,
},
["Poisson secret"] = {
281910,
},
["BOUM-O-MATIC 9000"] = {
377680,
},
["Don du vent"] = {
288304,
},
["Infiltration"] = {
282119,
},
["Brassards du combattant sinistre en satin"] = {
282165,
282166,
},
["Ceinture du combattant sinistre en satin"] = {
282169,
282170,
},
["Pantalon du combattant sinistre en satin"] = {
282176,
282177,
},
["Mitaines du combattant sinistre en satin"] = {
282192,
282193,
},
["Bottes du combattant sinistre en satin"] = {
282195,
282196,
},
["Cape du combattant sinistre en satin"] = {
282275,
282276,
},
["Arc du combattant sinistre"] = {
282278,
282281,
},
["Garde-bras du combattant sinistre en mailles"] = {
282288,
282289,
},
["Sangle du combattant sinistre en mailles"] = {
282291,
282292,
},
["Jambières du combattant sinistre en mailles"] = {
282303,
282305,
},
["Gantelets du combattant sinistre en mailles"] = {
282307,
282308,
},
["Bottines du combattant sinistre en mailles"] = {
282310,
282311,
},
["Garde-bras du combattant sinistre en cuir"] = {
282313,
282314,
},
["Sangle du combattant sinistre en cuir"] = {
282319,
282320,
},
["Jambières du combattant sinistre en cuir"] = {
282322,
282323,
},
["Gantelets du combattant sinistre en cuir"] = {
282325,
282326,
},
["Bottines du combattant sinistre en cuir"] = {
282328,
282329,
},
["Bâton intuitif du combattant sinistre"] = {
282344,
282345,
},
["Invocation de robo-bombes à mèche courte"] = {
282460,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Réparation du temps"] = {
282473,
},
["Invocation de leurre sup3r puissant"] = {
282485,
},
["Invocation de Sup3r c4b0t mod. X8.0"] = {
282519,
},
["Inventez !"] = {
298196,
298221,
},
["Destrier de Kul Tiras"] = {
282682,
},
["Carapace ombreuse"] = {
295271,
},
["Baguette d’enchantement d’Iwen"] = {
282748,
287494,
},
["Protection des océans"] = {
292650,
},
["Étreinte océanique"] = {
282788,
},
["Peau de Naga"] = {
298441,
298442,
300789,
},
["Placage en platine"] = {
299869,
},
["Calice du combattant sinistre ciselé"] = {
282804,
282805,
},
["Discombobulateur du combattant sinistre"] = {
282807,
282808,
},
["Destructeur tempête-d’acier du combattant sinistre"] = {
282810,
282811,
},
["Invocation d’un orphelin"] = {
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Sceptre ensorceleur du combattant sinistre"] = {
282855,
282857,
},
["Arme d’hast du combattant sinistre"] = {
282860,
282861,
},
["Perforeuse du combattant sinistre"] = {
282863,
282864,
},
["Sorcelame du combattant sinistre"] = {
282866,
282867,
},
["Fracasseur du combattant sinistre"] = {
282869,
282870,
},
["Sabre d’abordage du combattant sinistre"] = {
282872,
282873,
},
["Bouclier du combattant sinistre"] = {
282878,
282879,
},
["Garde-bras du combattant sinistre en plaques"] = {
283237,
283238,
},
["Exemple"] = {
282930,
},
["Sup3r module : mannequin d’entraînement"] = {
283094,
},
["Sup3r module : robo-bombes à mèche courte"] = {
283098,
},
["Sup3r module : c4b0t mod. X8.0"] = {
283100,
},
["Pointe de trident"] = {
283101,
},
["Manche de trident"] = {
283102,
},
["Lecture de parchemin"] = {
430024,
},
["Sangle du combattant sinistre en plaques"] = {
283240,
283241,
},
["Grèves du combattant sinistre en plaques"] = {
283243,
283244,
},
["Gantelets du combattant sinistre en plaques"] = {
283247,
283248,
},
["Bottes du combattant sinistre en plaques"] = {
283250,
283251,
},
["Invocation d’un panneau"] = {
283455,
291486,
},
["Lancer un petit pain aux ambregraines"] = {
283511,
},
["Ballon en forme de cheval"] = {
283740,
},
["Ballon en forme de Murloc"] = {
283741,
},
["Ballon en forme de loup"] = {
283744,
},
["Plan d’évasion de Rhan’ka"] = {
283910,
},
["Vol à l’étalage"] = {
353208,
},
["Contrat : 7e Légion"] = {
284275,
284293,
284294,
},
["Contrat : Brigade de l’Honneur"] = {
284277,
284296,
284297,
},
["Paroles d’Akunda"] = {
284357,
},
["Collecter les âmes"] = {
284447,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Reprise de l’avant-poste"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Don de N’Zoth"] = {
295689,
},
["Braies des abysses fortifiées"] = {
285085,
},
["Gants des abysses fortifiés"] = {
285086,
},
["Bottes en brumécaille fortifiées"] = {
285087,
},
["Grèves en brumécaille fortifiées"] = {
285088,
},
["Ceinturon tempête-d’acier fortifié"] = {
285089,
},
["Garde-jambes tempête-d’acier fortifiés"] = {
285090,
},
["Bottes des tempêtes fortifiées"] = {
285091,
},
["Jambières des tempêtes fortifiées"] = {
285092,
},
["Braies des abysses trempées"] = {
285093,
},
["Gants des abysses trempés"] = {
285094,
},
["Bottes en brumécaille trempées"] = {
285095,
},
["Grèves en brumécaille trempées"] = {
285096,
},
["Ceinturon tempête-d’acier trempé"] = {
285097,
},
["Garde-jambes tempête-d’acier trempés"] = {
285098,
},
["Bottes des tempêtes trempées"] = {
285099,
},
["Jambières des tempêtes trempées"] = {
285100,
},
["Potion humanisante"] = {
285343,
},
["Amateur de chemises"] = {
285357,
},
["Pierre de foyer d’ancien lunaire"] = {
285362,
},
["Pierre de foyer ravissante de Colportecœur"] = {
285424,
},
["Fabrication d’équipement"] = {
285433,
},
["Flux glacé"] = {
285471,
},
["Éruption de kaja’mite"] = {
285475,
},
["Férocité des Skrogs"] = {
285482,
},
["Puissance des Noiregueules"] = {
285489,
},
["Touché par la lune"] = {
285495,
},
["Fierté des Gurubashi"] = {
285499,
},
["Costume de tête de dragon bleu"] = {
285519,
},
["Costume de tête de dragon vert"] = {
285520,
},
["Costume de corps de dragon bleu"] = {
285521,
},
["Costume de corps de dragon vert"] = {
285522,
},
["Costume de queue de dragon bleu"] = {
285523,
},
["Costume de queue de dragon vert"] = {
285524,
},
["Bile corrosive"] = {
1292185,
},
["Rune de Vantus : bataille de Dazal’alor"] = {
285591,
285639,
285640,
285641,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Masque tiki enchanté"] = {
285644,
},
["Leurre hareng écarlate"] = {
285706,
},
["Éclat de Vesara"] = {
285730,
},
["Invocation d’un hippogriffe"] = {
311750,
},
["Apply Equipment"] = {
285842,
},
["Tarentule des Carmines"] = {
285843,
},
["Amélioration de l’avant-poste"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Rune de Vantus : Creuset des Tempêtes"] = {
285902,
285925,
285926,
285927,
},
["Riche en fer"] = {
285958,
},
["Pierre de foyer du noble jardinier"] = {
286031,
},
["Festin sanguicellaire"] = {
286050,
287110,
287112,
},
["Ombres réplicantes"] = {
286121,
},
["Calibrage"] = {
286178,
},
["Grandification"] = {
286559,
},
["Décret de la Lumière"] = {
286229,
},
["Cape usée"] = {
286277,
},
["Pierre de foyer de cracheur de feu"] = {
286331,
},
["Sauvegarde du gladiateur"] = {
286341,
},
["Bijou maudit du gladiateur"] = {
286349,
305251,
305252,
},
["Pierre de foyer de fêtard de la fête des Brasseurs"] = {
286353,
},
["Puissance empyréenne"] = {
286390,
},
["Portail interdimensionnel pour mascottes"] = {
286438,
},
["Mécantule"] = {
286472,
286478,
286514,
},
["Petit lézard-tonnerre"] = {
286482,
},
["Petit de Pa’ku"] = {
286483,
},
["Rejeton de Krag’wa"] = {
286484,
},
["Rien de personnel"] = {
286573,
},
["Cafard mécanique"] = {
286574,
},
["Rat lépreux"] = {
286576,
},
["Chien d’alarme"] = {
286582,
},
["Danse de Chi Ji"] = {
286585,
},
["Minichar araignée"] = {
286790,
},
["Chaînes infernales"] = {
286832,
},
["Âme en peine maccarbre"] = {
286837,
},
["Verres bifocaux bioniques V1V-4C-1T3"] = {
286865,
},
["Verres bifocaux bioniques V1V-4C-1T3 chargés"] = {
286866,
},
["Lunettes à engrenages V1V-4C-1T3"] = {
286868,
},
["Lunettes à engrenages V1V-4C-1T3 chargées"] = {
286869,
},
["Binocles orthogonaux V1V-4C-1T3"] = {
286871,
},
["Binocles orthogonaux V1V-4C-1T3 chargés"] = {
286872,
},
["Bésicles synthétiques V1V-4C-1T3"] = {
286874,
},
["Bésicles synthétiques V1V-4C-1T3 chargées"] = {
286875,
},
["Pierre d’alchimiste robuste"] = {
286922,
},
["Pierre d’alchimiste éternelle"] = {
286923,
},
["Tonnerre tectonique"] = {
286949,
},
["Contrebandier"] = {
287028,
287113,
},
["Re-discombobulateur"] = {
287052,
},
["Fureur de Xuen"] = {
287055,
440837,
},
["Invocation maléfique"] = {
287059,
},
["Or liquide"] = {
401246,
},
["Sifflet de la brigade de citoyens"] = {
287080,
},
["Conséquences féroces"] = {
287093,
},
["Réparations d’urgence"] = {
291077,
449036,
},
["Conviction vertueuse"] = {
287126,
},
["Récolte précoce"] = {
287251,
},
["Lueur de lumière"] = {
287268,
},
["Indignation de dragonnet de givre"] = {
287283,
},
["Cristal de mana récupéré"] = {
287287,
},
["Marée montante"] = {
287300,
},
["Promesse de délivrance"] = {
287336,
},
["Révélation soudaine"] = {
287355,
},
["Potion de l’œil révélateur"] = {
287443,
287448,
287449,
},
["Ombre d’Élune"] = {
287467,
},
["Sac d’explosifs"] = {
290190,
},
["Protection enveloppante"] = {
287568,
287603,
},
["Rempart des anciens"] = {
287604,
},
["Aspirateur à azérite"] = {
287634,
},
["Décoctions d’apothicaire"] = {
287631,
},
["Éclats de chaos"] = {
287637,
},
["Lames résonnantes"] = {
287649,
},
["Faim sans fin"] = {
287662,
},
["Pour le Dieu du sang !"] = {
287688,
},
["Stratagème supérieur"] = {
287699,
},
["Déferlante de tirs"] = {
287707,
336867,
},
["Mort refusée"] = {
287717,
},
["Bonté de l’Empyrée"] = {
287729,
},
["Fureur de Tonneraan"] = {
287768,
},
["Pulsar arcanique"] = {
287773,
},
["Ankh ancien"] = {
287774,
},
["Faculté d‘adaptation"] = {
287803,
},
["Utilisation du canon à main improvisé"] = {
287816,
},
["Repli tactique"] = {
287818,
304116,
},
["Terreur de l’esprit"] = {
287822,
},
["Infusion secrète"] = {
287829,
},
["Pacte de Bwonsamdi"] = {
364915,
},
["A.G.I.L. activé"] = {
287915,
},
["Surcharge intensive"] = {
287917,
},
["Remède de la nature"] = {
287938,
},
["Courvite"] = {
287997,
},
["Miroir de destin lié"] = {
287999,
},
["Grimpeur"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Barrière de diamant"] = {
288034,
},
["Pain aux fruits rouges"] = {
288029,
},
["Steak assaisonné avec des patates"] = {
288033,
},
["Élémentaire déferlant"] = {
288046,
},
["Véritable perroquet"] = {
288054,
},
["Férocité déchaînée"] = {
288056,
},
["À l’affût"] = {
288079,
},
["Lame froide, sang chaud"] = {
288080,
},
["Présence d’esprit"] = {
288121,
},
["R.A.G.E."] = {
288173,
},
["Régler le niveau de la clé mythique sur 14"] = {
288227,
},
["Régler le niveau de la clé mythique sur 13"] = {
288228,
},
["Régler le niveau de la clé mythique sur 12"] = {
288229,
},
["Régler le niveau de la clé mythique sur 11"] = {
288230,
},
["Régler le niveau de la clé mythique sur 10"] = {
288231,
},
["Lier la clé mythique au donjon Atal’Dazar"] = {
288235,
},
["Lier la clé mythique au donjon Port-Liberté"] = {
288237,
},
["Lier la clé mythique au donjon Repos des rois"] = {
288239,
},
["Lier la clé mythique au donjon Sanctuaire des Tempêtes"] = {
288241,
},
["Lier la clé mythique au donjon Siège de Boralus"] = {
288242,
},
["Lier la clé mythique au donjon Temple de Sephraliss"] = {
288243,
},
["Lier la clé mythique au donjon Le Filon"] = {
288244,
},
["Lier la clé mythique au donjon Tréfonds Putrides"] = {
288246,
},
["Lier la clé mythique au donjon Tol Dagor"] = {
288247,
},
["Lier la clé mythique au donjon Manoir Malvoie"] = {
288248,
},
["Ajouter l’affixe Infesté à la clé mythique"] = {
288250,
},
["Invocation de Yu’lon"] = {
289521,
},
["Griffe rasoir de Kimbul"] = {
288328,
},
["Magus de la mort"] = {
288417,
},
["Patte-Noire"] = {
288438,
},
["Frappe de l’enclume"] = {
288452,
},
["Sentinelle de Sombrivage"] = {
288486,
},
["Chimère d’Orneval"] = {
288495,
},
["Kodo effrayé"] = {
288499,
},
["Sabre-de-nuit acajou"] = {
288503,
},
["Sabre-de-nuit kaldorei"] = {
288505,
},
["Sabre-de-nuit sable"] = {
288506,
},
["Nourriture pour ravasaure"] = {
288515,
},
["Vie féerique"] = {
288555,
},
["Intuition primitive"] = {
288570,
},
["Bourrasque de Cyclarus"] = {
288582,
},
["Bondisseuse des marais bleue"] = {
288587,
},
["Bondisseuse des marais jaune"] = {
288589,
},
["Détective Ray"] = {
288592,
},
["Goutte d’eau d’Hydrath"] = {
288595,
},
["Tréant semperardent"] = {
288597,
},
["Méduse du Vide"] = {
288598,
},
["Zur’aj le Fourbu"] = {
288600,
},
["Carte de reconnaissance de la 7e Légion"] = {
288601,
},
["Carte de reconnaissance de la Brigade de l’Honneur"] = {
288602,
},
["Gloire de l’aube"] = {
288634,
},
["Hippocampe marin"] = {
288711,
},
["Noble-bois peau-roche"] = {
288712,
},
["Aile de l’effroi assoiffée de sang"] = {
288714,
},
["Chasseuse gorgée de sang"] = {
288720,
},
["Écailles-de-tonnerre insulaire"] = {
288721,
},
["Jument ressuscitée"] = {
288722,
},
["Krolusk rubécaille"] = {
288735,
},
["Krolusk azurécaille"] = {
288736,
},
["Sabre-de-lune de prêtresse"] = {
288740,
},
["Pouvoir de séduction"] = {
288749,
},
["Transformation chaotique"] = {
288754,
},
["Planche de surf en bois noueux"] = {
288758,
},
["Lame runique sanglante"] = {
289339,
},
["Juke-box de Meera"] = {
288851,
},
["Bébé peau-roche"] = {
288867,
},
["Hurleuse aile-de-cuir"] = {
288868,
},
["Goule pourrissante"] = {
288870,
},
["Bébé dos-épineux"] = {
288875,
},
["Heure de la moisson"] = {
288878,
},
["Jeune ombreplume"] = {
288889,
},
["Guette-brune albinos"] = {
288890,
},
["Bourdonneur piquefeu"] = {
288895,
},
["Seigneur Jappington"] = {
288901,
},
["Fouette-Langue"] = {
288910,
},
["Griffouille"] = {
288914,
},
["Jeune dragonnet écailles-de-tonnerre"] = {
288916,
},
["Octopode cramoisi"] = {
288919,
},
["Accord perfide"] = {
288953,
},
["Tome des sombres murmures imprégné de sang"] = {
288956,
},
["Plénitude du chaos"] = {
288973,
},
["Sur le qui-vive"] = {
288979,
},
["M.E.G.A."] = {
289083,
},
["Saccage-vent de Dazar’alor"] = {
289101,
},
["Jonc orné d’un œil du kraken imprégné"] = {
289174,
},
["Jonc orné d’un œil du kraken blasonné"] = {
289175,
},
["Jonc orné d’un œil du kraken fougueux"] = {
289180,
},
["Jonc orné d’un œil du kraken éternel"] = {
289181,
},
["Capuche de rechange de forestier-sombre"] = {
291148,
},
["Gaz de Varech’thar"] = {
289209,
},
["Gardienne des âmes : Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glyphe des marées"] = {
289312,
289313,
},
["Accès de sauvagerie"] = {
289314,
},
["Stratégie de désengagement"] = {
289322,
},
["Crabe teigneux"] = {
289330,
},
["Ancre à main"] = {
289337,
},
["Glyphe du Sillage des tempêtes"] = {
289356,
},
["Chouette mornenuit"] = {
289359,
},
["Invocation pandémique"] = {
289364,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Écho d’Élune"] = {
289474,
},
["Lustre incandescent"] = {
289522,
},
["Froidure éternelle"] = {
289525,
},
["Boîte à musique de Portvaillant"] = {
289531,
},
["Buffet de petit-déjeuner de la Défense d’or"] = {
289533,
},
["Bol de poisson-globe luminescent"] = {
289536,
},
["Vaguerage glaciaire"] = {
289555,
},
["Robot gorille reconstruit"] = {
289604,
},
["Araignée mécanique reconstruite"] = {
289605,
},
["Jeune albatros"] = {
289606,
},
["Chauve-souriceau cramoisi"] = {
289622,
},
["Corbeau cobalt"] = {
289629,
},
["Anguille abyssale violette"] = {
289633,
},
["Bruce"] = {
289639,
},
["Fabriquer une araignée mécanique"] = {
289815,
},
["Fabriquer un gorille mécanique"] = {
289816,
},
["Marche des esprits"] = {
289849,
},
["Bombardier de peste"] = {
289887,
},
["Lanceur de glaive"] = {
289888,
},
["Breuvage des dix terres"] = {
289982,
},
["Enchantement primordial"] = {
290028,
},
["Poudre de la tombée du jour"] = {
290031,
},
["Hymne de zèle"] = {
290032,
},
["Beuglement galvanisant"] = {
290033,
},
["Siphon d’encre"] = {
290118,
},
["Extraction de joyau"] = {
290119,
},
["Focalisation de Lumière"] = {
290120,
},
["Sup3r-construction"] = {
290121,
},
["Rêveur sylvestre"] = {
290132,
},
["Familier vulpin"] = {
290133,
},
["Gorus, cochon porte-bonheur"] = {
290134,
},
["Feu d’artifice Puissance de la Horde"] = {
290151,
},
["Feu d’artifice Fierté du lion"] = {
290152,
},
["Transmorphoseur éthérien"] = {
290154,
},
["Grenade de peste décontaminée"] = {
290225,
},
["Frappe de monnaie"] = {
290234,
},
["Expertise du Grand Bricoleur"] = {
290240,
},
["Voie dorée"] = {
290243,
},
["Lumière de la Mer"] = {
290249,
},
["Jockey mécanique"] = {
290255,
},
["Souvenir de Bien-née"] = {
290280,
},
["Mervaile 2.0"] = {
290328,
},
["Retirer une gemme"] = {
290333,
},
["Goût de la victoire"] = {
292137,
},
["Ambre du couchant"] = {
290364,
},
["Saphir d’illumination"] = {
290365,
},
["Émeraude de vigueur"] = {
290367,
},
["Diamant de subsistance"] = {
290370,
},
["Topaze étoilée"] = {
290371,
},
["Tourmaline crépitante"] = {
290372,
},
["Boudin de Boralus"] = {
290472,
290473,
},
["Service à thé ensorcelant"] = {
290483,
},
["Lanceur de feux d’artifice azéritique"] = {
290627,
},
["Recevoir l’épée"] = {
292237,
},
["Bannière de guerre de ralliement"] = {
290636,
},
["Lueur dorée"] = {
455486,
},
["Unité aérienne R-21/X"] = {
290718,
},
["Pierre d’alchimiste imprégnée"] = {
291085,
},
["Pierre d’alchimiste ornée"] = {
291086,
},
["Bésicles synthétiques ornées"] = {
291090,
},
["Lunettes à engrenages ornées"] = {
291092,
},
["Verres bifocaux bioniques ornés"] = {
291094,
},
["Binocles orthogonaux ornés"] = {
291096,
},
["M. Lapince"] = {
291203,
},
["Carabec"] = {
291214,
},
["Crapette"] = {
291215,
},
["Dracco"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Salinite rougeoyante"] = {
291301,
},
["Salinite ambre"] = {
291304,
},
["Salinite jade"] = {
291305,
},
["Salinite azur"] = {
291309,
},
["Salinite pourpre"] = {
291310,
},
["Calice sanctifié de marcheur des esprits"] = {
291371,
},
["Warlords Timewalking Marker"] = {
295950,
},
["Mécaraignée rouillée"] = {
291492,
},
["Griffe-de-Pierre"] = {
291513,
},
["Esprit incontrôlable"] = {
291515,
},
["Comète"] = {
291517,
},
["Piège à ferraille"] = {
291552,
378041,
},
["Baoh Xi"] = {
291533,
},
["Cherche-vent azur"] = {
291537,
},
["Raie des vagues des Affranchis"] = {
291538,
},
["Esprit de la source"] = {
291547,
},
["Couvelin kor’thik"] = {
291548,
},
["Aiguillonneur de Luisambre"] = {
291549,
},
["Rejeton de Garalon"] = {
291553,
},
["Orgueillin vorace"] = {
291560,
},
["Bonheur"] = {
291561,
},
["Réenchantement"] = {
291620,
},
["Retrait de menottes"] = {
291851,
},
["Lancer une mécano-friandise"] = {
291863,
},
["Déflagration d’IEM"] = {
291961,
},
["Transporteur ultra-sécurisé : Mécagone"] = {
291981,
},
["Piège à graisse"] = {
292061,
},
["Varech tigré"] = {
292187,
},
["Maillet des peaux tempétueuses"] = {
292677,
292686,
293076,
},
["Raie des vagues ankoïenne"] = {
292407,
},
["Hygrophyte de roche"] = {
292408,
},
["Baiser du serpent"] = {
292409,
},
["Fleur du roi"] = {
292410,
},
["Raie boursouflée azshari"] = {
292419,
},
["Racine de vase"] = {
292423,
},
["Feuille de mer"] = {
292424,
},
["Fleur des marées"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Nimbus de la tempête"] = {
295812,
},
["Raccommodage temporel - Fil synchrone de Delormi"] = {
292767,
},
["Fil synchrone"] = {
292946,
},
["Don éternel d’Azeroth"] = {
294951,
298278,
298279,
298280,
},
["Endurance d’Obléron"] = {
293025,
298370,
298383,
},
["Endurance d’Obléron x2"] = {
293026,
},
["Protection inébranlable"] = {
299538,
299539,
299540,
299541,
},
["Invocation de la Lieuse-de-Vie"] = {
299510,
299511,
299512,
299513,
},
["Jugement de Mécagone"] = {
301013,
},
["Hypnose prismatique"] = {
293404,
},
["Odeur de poisson"] = {
293511,
},
["Pierre de transport de Silas"] = {
293642,
},
["Lunettes à poissons secrets"] = {
293671,
},
["Fiole de guérison perpétuelle de Silas"] = {
293795,
},
["Glyphe d’illumination de Dalaran"] = {
293801,
},
["Planeur de l’Alliance"] = {
294383,
},
["Potion de prospérité de Silas"] = {
293945,
293946,
},
["Boîte à musique des Chercheurs"] = {
294001,
},
["Mordragon royal"] = {
294038,
},
["Carapateur claquedos"] = {
294039,
},
["Pierre d’éléments"] = {
294117,
},
["Mécanotigre X-995"] = {
294143,
},
["Brise-monde d’obsidienne"] = {
294197,
},
["Fiole détoxifiante"] = {
294202,
},
["Mini Nefarian"] = {
294206,
},
["Grelot"] = {
294211,
},
["Dottie"] = {
294231,
},
["Viande séchée électrique"] = {
294253,
},
["Étincepierre chargée"] = {
294254,
},
["Protocole échine-de-fer"] = {
294255,
},
["Balle en caoutchouc"] = {
294256,
},
["Fez tissevolt"] = {
294257,
},
["Limace de mer visqueuse"] = {
294274,
},
["Loutre visqueuse"] = {
294275,
},
["Octopode visqueux"] = {
294276,
},
["Long-croc visqueux"] = {
294277,
},
["Anguille visqueuse"] = {
294278,
},
["Chasseur sombre visqueux"] = {
294279,
},
["Bernard-l’hermite visqueux"] = {
294280,
},
["Épices secrètes"] = {
295694,
298397,
},
["Submerger les éclats"] = {
294350,
},
["Ancien talisman tauren"] = {
294378,
},
["Planeur de la Horde"] = {
294384,
},
["Requin terrestre G99.99"] = {
302861,
},
["Fourrage ballonnant"] = {
294422,
298372,
},
["Détérioration en plongée"] = {
294462,
},
["Lame de scie équipée"] = {
294703,
},
["Ensemble : atours de bastonneur"] = {
294522,
294523,
},
["Défense-de-Fer de seigneur des bêtes"] = {
294568,
},
["Loup de guerre de seigneur des bêtes"] = {
294569,
},
["Pointes d’Obléron"] = {
294578,
298363,
298379,
},
["Pointes d’Obléron x2"] = {
294587,
},
["Pointes d’Obléron x3"] = {
294588,
},
["Vents d’Obléron"] = {
294592,
298368,
298381,
},
["Vents d’Obléron x2"] = {
294593,
},
["Vents d’Obléron x3"] = {
294594,
},
["Talisman d’Obléron"] = {
294597,
298369,
298382,
},
["Talisman d’Obléron x2"] = {
294600,
},
["Talisman d’Obléron x3"] = {
294601,
},
["Éphémères d’Obléron"] = {
294602,
298371,
298384,
},
["Éphémères d’Obléron x2"] = {
294603,
},
["Venin d’Obléron"] = {
294609,
298365,
298380,
},
["Venin d’Obléron x2"] = {
294610,
},
["Potion de soins côtière de bastonneur"] = {
294622,
},
["Potion de bataille d’Agilité de bastonneur"] = {
294625,
},
["Potion de bataille de Force de bastonneur"] = {
294626,
},
["Potion de bataille d’Intelligence de bastonneur"] = {
294627,
},
["Avatar de l’effusion de sang"] = {
294632,
},
["Avatar de l’oubli"] = {
294633,
},
["Avatar du garde de sang"] = {
294634,
},
["Recommandation des parias arakkoa"] = {
294666,
},
["Recommandation de l’ordre des Éveillés"] = {
294671,
},
["Recommandation de la Société de Conservation de Gentepression"] = {
294675,
},
["Recommandation des Traquesabres"] = {
294678,
},
["Recommandation des Orcs loups-de-givre"] = {
294680,
},
["Lavage de chaussette"] = {
294692,
},
["Recommandation du Conseil des exarques"] = {
294702,
},
["Recommandation des Orcs du Crâne-Ricanant"] = {
294704,
},
["Recommandation de la Défense sha’tari"] = {
294705,
},
["Pet"] = {
294717,
},
["Imprégnation du Cœur d’Azeroth"] = {
300948,
},
["Bottes du combattant notoire en plaques"] = {
294749,
294750,
},
["Gantelets du combattant notoire en plaques"] = {
294752,
294753,
},
["Grèves du combattant notoire en plaques"] = {
294755,
294756,
},
["Bouclier du combattant notoire"] = {
294758,
294759,
},
["Sangle du combattant notoire en plaques"] = {
294761,
294762,
},
["Garde-bras du combattant notoire en plaques"] = {
294764,
294765,
},
["Sabre d’abordage du combattant notoire"] = {
294767,
294768,
},
["Fracasseur du combattant notoire"] = {
294770,
294771,
},
["Sorcelame du combattant notoire"] = {
294773,
294774,
},
["Perforeuse du combattant notoire"] = {
294776,
294777,
},
["Arme d’hast du combattant notoire"] = {
294779,
294780,
},
["Sceptre ensorceleur du combattant notoire"] = {
294782,
294783,
},
["Discombobulateur du combattant notoire"] = {
294785,
294786,
},
["Destructeur tempête-d’acier du combattant notoire"] = {
294788,
294789,
},
["Calice du combattant notoire ciselé"] = {
294791,
294792,
},
["Bâton intuitif du combattant notoire"] = {
294794,
294795,
},
["Bottines du combattant notoire en cuir"] = {
294797,
294798,
},
["Gantelets du combattant notoire en cuir"] = {
294800,
294801,
},
["Jambières du combattant notoire en cuir"] = {
294803,
294804,
},
["Sangle du combattant notoire en cuir"] = {
294806,
294807,
},
["Garde-bras du combattant notoire en cuir"] = {
294809,
294810,
},
["Bottines du combattant notoire en mailles"] = {
294812,
294813,
},
["Gantelets du combattant notoire en mailles"] = {
294815,
294816,
},
["Jambières du combattant notoire en mailles"] = {
294818,
294819,
},
["Sangle du combattant notoire en mailles"] = {
294821,
294822,
},
["Garde-bras du combattant notoire en mailles"] = {
294824,
294825,
},
["Arc du combattant notoire"] = {
294827,
294828,
},
["Cape du combattant notoire en satin"] = {
294830,
294831,
},
["Bottes du combattant notoire en satin"] = {
294833,
294834,
},
["Mitaines du combattant notoire en satin"] = {
294836,
294837,
},
["Pantalon du combattant notoire en satin"] = {
294839,
294840,
},
["Ceinture du combattant notoire en satin"] = {
294842,
294843,
},
["Brassards du combattant notoire en satin"] = {
294845,
294846,
},
["Déclencheur de conversation"] = {
294854,
},
["Sphère incapacitante"] = {
298292,
298418,
298419,
298420,
},
["Perle de mana instable"] = {
294930,
},
["Engin à propulsion submersible"] = {
294985,
},
["Gelée à méduse"] = {
294994,
},
["Éclat de focalisation apogide"] = {
295017,
},
["Calice gangrené"] = {
295042,
},
["Invocation d’océan hyper-comprimé"] = {
295044,
},
["Toucher de l’éternité"] = {
298412,
298414,
298415,
298416,
},
["Fantasmes accrus"] = {
295070,
},
["Fantasmes considérables"] = {
295071,
},
["Potion de vision d’ombre"] = {
307196,
},
["Recommandation des Chasseurs de têtes de Vol’jin"] = {
295101,
},
["Recommandation de la Main du prophète"] = {
295102,
},
["Vitalité de l’abîme"] = {
295131,
},
["Sillage décapant"] = {
295133,
},
["Arpenteur des profondeurs"] = {
295154,
},
["Résonance de la veine du monde"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Lien malveillant"] = {
295175,
},
["Harnais de rat de l’Antre"] = {
342780,
},
["Pacte éternel"] = {
295193,
295198,
},
["Essence de l’iris de focalisation"] = {
298618,
298620,
298621,
298623,
},
["Vague déferlante"] = {
295254,
},
["Grenade à ferraille"] = {
295294,
},
["Détresse psychique"] = {
344662,
},
["Griffe-de-givre cuirassé"] = {
295386,
},
["Destrier robe-sanglante"] = {
295387,
},
["Lance d’oubli"] = {
295391,
},
["Brochette d’unagi"] = {
295402,
303788,
},
["Don insidieux"] = {
295501,
295508,
295513,
},
["Protection du marin"] = {
295411,
296456,
},
["Angoisse déliée"] = {
295427,
},
["Vigueur éphémère"] = {
295430,
},
["Dévoration aveugle"] = {
295440,
295962,
},
["Douleur fantôme"] = {
295446,
},
["Ensemble : armure de la voie amarante"] = {
295447,
},
["Ensemble : cotte de mailles de la chasse intemporelle"] = {
295464,
},
["Ensemble : tenue de combat du Rêve sans repos"] = {
295471,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Chiffon de Hati"] = {
295523,
},
["Ensemble : tenue de parade de lien d’esprit paisible"] = {
295589,
},
["Tégument de corail d’eau froide"] = {
295610,
},
["S’équiper du bouclier"] = {
295646,
},
["Porter les gants"] = {
295662,
},
["Idole dorée"] = {
295732,
},
["Énergie nulle"] = {
297384,
298281,
298282,
298284,
},
["Lance d’eau"] = {
430811,
},
["Force vitale condensée"] = {
299312,
299313,
299314,
299315,
},
["Exuvie"] = {
295858,
},
["Leçon du long-voyant"] = {
295948,
},
["Égide croulante"] = {
295963,
298391,
},
["Miasme étrange"] = {
295965,
298393,
},
["Écho d’Azeroth"] = {
295978,
},
["Kill Credit: Chum collected"] = {
295996,
},
["L’Éternelle Marée montante"] = {
299514,
299515,
299516,
299517,
},
["Artifice du temps"] = {
299506,
299507,
299508,
299509,
},
["Renforcement d’émeraude"] = {
296126,
},
["Le Puits d’existence"] = {
299524,
299526,
299527,
299528,
},
["Collecteur de métaux rares"] = {
296137,
},
["Veine d’osménite"] = {
296144,
},
["Gisement d’osménite"] = {
296148,
},
["Lancer de baies"] = {
1249627,
},
["Scintillement d’écaille d’ange"] = {
296206,
},
["Conduit de vitalité"] = {
299550,
299551,
299552,
299554,
},
["Débris prismatique"] = {
296307,
},
["Âme prismatique"] = {
296309,
},
["Cellule d’anima pillée"] = {
296316,
},
["Vision de perfection"] = {
298084,
299296,
299297,
299298,
299299,
},
["Héritage du grand prêtre"] = {
296485,
},
["Héritage de Lame-de-l’ombre"] = {
296499,
},
["Héritage du généralissime"] = {
296502,
},
["Héritage du seigneur de bataille"] = {
296503,
},
["Héritage du tueur"] = {
296504,
},
["Héritage du seigneur de la mort"] = {
296507,
},
["ARGOS-371"] = {
296597,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
297205,
},
["Crochet pélagique"] = {
296623,
},
["Assemblage"] = {
296635,
298060,
299619,
307281,
359607,
359716,
366956,
370298,
401085,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Démontage du poisson"] = {
296750,
},
["Faucon solegrâce"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mécacycle modèle W"] = {
296788,
},
["Fers à monture gonflables"] = {
299971,
},
["Étendard de bataille de Ramkahen"] = {
296806,
},
["Arcana latent"] = {
296971,
305190,
},
["Encre conductrice"] = {
296963,
},
["Téléportation vers Silithus"] = {
460271,
},
["Chaîne de souffrance"] = {
297104,
305188,
},
["Formidable Étancheur de Soif et Terrasseur d’Inanition Normalisé"] = {
297048,
297106,
297107,
},
["Œil de Theras"] = {
297061,
},
["Kakavia parfumée"] = {
297074,
},
["« Big Mec » de Méca-Nodal"] = {
297080,
},
["Tielle de pomme de terre"] = {
297083,
},
["Rissole frite des abysses"] = {
297086,
},
["Biltong"] = {
297089,
},
["Parachute de selle"] = {
300031,
},
["Sang de l’ennemi"] = {
297969,
297970,
297971,
299039,
},
["Dériveur de la Décharge"] = {
297157,
},
["Anima de vie et de mort"] = {
297365,
298286,
298287,
298288,
},
["Esprit de préservation"] = {
297961,
297964,
297965,
299149,
},
["Petit de Torcali"] = {
297560,
},
["Peine ajournée"] = {
302645,
},
["Plaques de sabots de pas léger"] = {
299712,
},
["Fusée d’appoint de Mécarouille"] = {
1299345,
},
["Trotteurs aquatiques des Hameçonneurs"] = {
299583,
},
["Crystallum orbis"] = {
297849,
},
["Boumeur de Fourbidubas"] = {
297860,
},
["Rejet d’éponge"] = {
297894,
},
["Baguette de délugion"] = {
297977,
},
["Accord de Hâte"] = {
297989,
298016,
},
["Accord de Polyvalence"] = {
297993,
297999,
},
["Accord de Maîtrise"] = {
297995,
298002,
},
["Accord de Coup critique"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Pierre de foyer à numérisation holographique"] = {
298068,
},
["Enduit benthique"] = {
298109,
},
["Poulet-fusée de secours"] = {
299099,
},
["Coffre de combat"] = {
437770,
},
["Insigne de la Résistance de Mécarouille"] = {
298151,
420222,
},
["Zin’anthide"] = {
298143,
},
["Potion de bataille d’Agilité excellente"] = {
298146,
298731,
},
["Potion de bataille d’Intelligence excellente"] = {
298152,
298743,
},
["Potion de bataille d’Endurance excellente"] = {
298153,
298749,
},
["Potion de bataille de Force excellente"] = {
298154,
298752,
},
["Potion peau-d’acier excellente"] = {
298155,
298736,
},
["Potion de reconstitution"] = {
298157,
298740,
},
["Égide des profondeurs"] = {
299237,
299238,
299239,
299240,
},
["Sup3r module : P.O.G.O."] = {
298188,
298255,
},
["Sup3r module : sup3r-bobine"] = {
298189,
298257,
},
["Sup3r module : recycleur"] = {
298191,
298256,
},
["Protocole de transfert"] = {
298208,
},
["Jet de venin"] = {
298209,
},
["Compression de venin"] = {
298210,
},
["Potion de proximité renforcée"] = {
298225,
298728,
},
["Potion de détermination inflexible"] = {
298317,
298746,
},
["Souvenir des rêves lucides"] = {
299300,
299302,
299304,
299305,
},
["Lumière bioluminescente"] = {
298358,
},
["Mollie"] = {
298367,
},
["Ajouter l’affixe Revenant à la clé mythique"] = {
298378,
},
["Sève vivante"] = {
298429,
},
["Illumination de machiniste"] = {
298431,
298433,
300770,
},
["Restauration océanique"] = {
298438,
298515,
},
["Multiplicateur de force"] = {
298439,
298440,
300788,
},
["La Force libérée"] = {
299321,
299322,
299323,
299324,
},
["Réverbérations rémanentes"] = {
298561,
},
["Fissure cassante"] = {
298562,
},
["Tremblements violents"] = {
298563,
},
["Puissance du Pourfendeur"] = {
298564,
},
["Repoussement"] = {
435286,
435292,
435296,
435298,
},
["Le Creuset des flammes"] = {
298601,
298603,
298604,
298605,
},
["Rune de Vantus : Palais Éternel"] = {
298625,
298639,
298647,
298648,
},
["Beuglement vivifiant"] = {
298719,
},
["Poudre du Crépuscule"] = {
298721,
},
["Enchantement des marées"] = {
298722,
},
["Flacon supérieur des courants"] = {
298836,
298845,
},
["Flacon supérieur des profondeurs infinies"] = {
298837,
298848,
},
["Flacon supérieur du vaste horizon"] = {
298839,
298852,
},
["Flacon supérieur du ressac"] = {
298841,
298855,
},
["Flacon mystique supérieur"] = {
298859,
},
["Chaudron mystique supérieur"] = {
298861,
298864,
},
["Simulateur d’océan"] = {
298869,
},
["Don du long-voyant"] = {
298884,
},
["Brasier dévorant"] = {
298891,
},
["Déguisement nécrotique"] = {
306095,
},
["Bling-o-tron 7000"] = {
298926,
298930,
},
["Déguisement k’thir bon marché"] = {
298948,
},
["Oblation ignée"] = {
298952,
},
["Plongeur de faille"] = {
298955,
},
["Pierre d’alchimiste écrasante"] = {
298996,
},
["Pierre d’alchimiste sublimée"] = {
298997,
},
["Garde-jambes renforcés en osménite"] = {
298999,
},
["Garde-jambes cerclés en osménite"] = {
299000,
},
["Ceinturon renforcé en osménite"] = {
299002,
},
["Ceinturon cerclé en osménite"] = {
299003,
},
["Bésicles synthétiques 5UB-L1-M35"] = {
299005,
},
["Bésicles synthétiques 5UB-L1-M35 chargées"] = {
299006,
},
["Lunettes à engrenages 5UB-L1-M35"] = {
299008,
},
["Lunettes à engrenages 5UB-L1-M35 chargées"] = {
299009,
},
["Verres bifocaux bioniques 5UB-L1-M35"] = {
299011,
},
["Verres bifocaux bioniques 5UB-L1-M35 chargés"] = {
299012,
},
["Binocles orthogonaux 5UB-L1-M35"] = {
299014,
},
["Binocles orthogonaux 5UB-L1-M35 chargés"] = {
299015,
},
["Jonc orné d’un œil de léviathan écrasant"] = {
299017,
},
["Jonc orné d’un œil de léviathan sublimé"] = {
299018,
},
["Bottes renforcées des tourbières"] = {
299020,
},
["Bottes cerclées des tourbières"] = {
299021,
},
["Jambières renforcées des tourbières"] = {
299023,
},
["Jambières cerclées des tourbières"] = {
299024,
},
["Bottes renforcées en écailles rocheuses"] = {
299026,
},
["Bottes cerclées en écailles rocheuses"] = {
299027,
},
["Grèves renforcées en écailles rocheuses"] = {
299029,
},
["Grèves cerclées en écailles rocheuses"] = {
299030,
},
["Gants renforcés en tissemer"] = {
299032,
},
["Gants cerclés en tissemer"] = {
299033,
},
["Braies renforcées en tissemer"] = {
299035,
},
["Braies cerclées en tissemer"] = {
299036,
},
["Incroyablement efficace"] = {
299087,
},
["Baguette d’absorption"] = {
299101,
},
["Radio cryptée du marché noir"] = {
299127,
},
["Analyse des banques de données"] = {
299140,
},
["Garde-paix de Mécagone"] = {
299158,
},
["Mécaraignée forgeferraille"] = {
299159,
},
["Assemblage de Mécarouille"] = {
299170,
},
["Ondulation dans l’espace"] = {
299306,
299307,
299309,
299310,
},
["Nimbus galvanisant"] = {
299388,
},
["Appel de la foudre"] = {
299392,
},
["Lunettes d’apiculteur"] = {
299445,
},
["Parchemin de puissance débordante"] = {
300366,
300384,
},
["Contrat : Ankoïens"] = {
299661,
299665,
},
["Contrat : Affranchis"] = {
299662,
299668,
},
["Contrat : Résistance de Mécarouille"] = {
299664,
299671,
},
["Contrat : Les Rajani"] = {
299672,
308188,
},
["Contrat : Accord d’Uldum"] = {
299673,
308189,
},
["Bannière de Mécarouille"] = {
299846,
},
["Aimant à gelée"] = {
299858,
},
["Fusion ardente"] = {
299906,
},
["Boucle logique de maintenance"] = {
299909,
},
["Bague de redémarrage connectée"] = {
299910,
},
["Actionner"] = {
299945,
},
["Poche remplie d’air"] = {
303326,
},
["Résistance acide"] = {
300025,
},
["Caparaçon confortable"] = {
300027,
},
["Cape de charlatan colorée"] = {
300047,
},
["Bannière de guerre de l’Alliance"] = {
300104,
},
["Étendard de guerre de l’Alliance"] = {
300108,
},
["Boucle logique de synergie"] = {
300123,
},
["Boucle logique de division"] = {
300124,
},
["Boucle logique de récurrence"] = {
300125,
},
["Bague de suralimentation connectée"] = {
300126,
},
["Bague de court-circuitage connectée"] = {
300127,
},
["Bague de protection connectée"] = {
300128,
},
["Maître des déchets"] = {
300134,
},
["Pierre de vision"] = {
300539,
},
["Déflecteurs anodisés"] = {
300140,
},
["Étendard de guerre de la Horde"] = {
300141,
},
["Bandelettes hyperconductrices"] = {
300142,
301564,
},
["Supraconducteurs plaqués or"] = {
300143,
},
["Bannière de guerre de la Horde"] = {
300144,
},
["Induction électrostatique"] = {
300145,
},
["Mordragon de varech"] = {
300146,
},
["Mordragon des fonds coralliens"] = {
300147,
},
["Onduleuse silencieuse"] = {
300149,
},
["Fabulicieux"] = {
300150,
},
["Traqueur obscur des profondeurs"] = {
300151,
},
["Étalon des marées cramoisi"] = {
300153,
},
["Étalon des marées argenté"] = {
300154,
},
["Mécanogriffe-outil"] = {
301054,
},
["Microbot XD"] = {
301055,
},
["Sac à dos anti-gravité"] = {
302677,
},
["Tourelle de poche de Mécarouille"] = {
302841,
},
["Gang d’Ennuy-o-trons"] = {
302882,
378032,
},
["Jeune dragonnet fantomatique"] = {
300367,
},
["Aller en Tiragarde"] = {
300372,
},
["Minimancien"] = {
300387,
},
["Renforçant"] = {
336010,
},
["Voile de détermination"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
},
["Amélioration synaptique"] = {
300612,
},
["Création d’une belle-de-l’aube"] = {
300692,
},
["Âme résistante"] = {
300695,
},
["Potion de fureur débridée"] = {
300714,
300751,
},
["Porte des ombres"] = {
441570,
441571,
},
["Potion de guérison sauvage"] = {
300741,
300754,
},
["Balise de suivi de quête"] = {
346867,
},
["Création d’une courgineuse"] = {
300798,
},
["Flots tourbillonnants"] = {
300805,
},
["Rempart mystique"] = {
300813,
},
["Compendium bien-né de la fracture"] = {
300830,
},
["Force débordante"] = {
300835,
},
["Compendium bien-né des tempêtes"] = {
300913,
},
["Sautillon aventureux"] = {
300934,
},
["Batterie de mana ingénieuse"] = {
300969,
},
["Piqueur zanj’ir"] = {
301015,
},
["Nagalgue"] = {
301020,
},
["Carapace-diamant lumineux"] = {
301021,
},
["Cherche-nid pince-sable"] = {
301022,
},
["Carapace-luisante perlescent"] = {
301023,
},
["Carapace-luisante lustré"] = {
301024,
},
["Carapace-luisante brillant"] = {
301025,
},
["Piqueur craquépine"] = {
301026,
},
["Cauchemar de la grotte sombre"] = {
301027,
},
["Dévoreur craquépine"] = {
301028,
},
["Embusqué enténébré"] = {
301029,
},
["Rejeton de Nalaada"] = {
301030,
},
["Frénésang dérangé"] = {
301031,
},
["Furie daguedent"] = {
301032,
},
["Octopode sans nom"] = {
301033,
},
["Escargot à carapace molle améthyste"] = {
301034,
},
["Escargot à carapace molle prismatique"] = {
301035,
},
["Limace du clair-obscur"] = {
301036,
},
["Calimaçon"] = {
301037,
},
["Furamar"] = {
301038,
},
["Rage-Tempête"] = {
301039,
},
["Garde-Sable"] = {
301040,
},
["Hydre couvécaille"] = {
301041,
},
["Murgl"] = {
301042,
},
["Têtard nécro-nageoire"] = {
301043,
},
["Varoc de salinite"] = {
301044,
},
["Varoc bourgeonnant"] = {
301045,
},
["Flagellin corail"] = {
301046,
},
["Anguille insaisissable"] = {
301047,
},
["Jeune hippogriffe noyé"] = {
301048,
},
["Snorf doré"] = {
301049,
},
["Grignoteur douceneige"] = {
301050,
},
["Renifleur poil-moisi"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Robopoing perdu"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Mordos"] = {
301136,
},
["Glisseuse arachnobot"] = {
301137,
},
["Zéphyr du sommet"] = {
301157,
},
["Suinteux résonnant"] = {
301162,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Potion de soins abyssale"] = {
301308,
301312,
},
["Ferraille nappée de rouille"] = {
301358,
},
["Tapis de selle des alizés"] = {
301367,
},
["Mécasnack"] = {
301392,
},
["Barbelure perforante"] = {
379983,
},
["Récupération d’écaille chargée"] = {
301522,
},
["Venin convulsif"] = {
301576,
},
["Potion de soins spirituels"] = {
307192,
},
["Relique de l’Empire noir"] = {
301628,
},
["Échos gladiatoriaux"] = {
301641,
},
["Longe de l’âme"] = {
444666,
444667,
},
["Potion de mana spirituel"] = {
307193,
},
["Foudre mosaïque"] = {
301753,
},
["Convulsions venimeuses"] = {
301834,
},
["Robot à peinture orange"] = {
301892,
},
["Robot à peinture bleue"] = {
301893,
},
["Robot à peinture verte"] = {
301894,
},
["Potion de clarté mentale"] = {
301981,
},
["Poche remplie d’eau"] = {
301984,
},
["Crache-vase répugnant"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Démon des cryptes"] = {
301996,
},
["Hurleuse"] = {
302003,
},
["Cuir des tourbières"] = {
302010,
},
["Écaille rocheuse"] = {
302015,
},
["BOUM-TASTIQUE 3000"] = {
302021,
},
["Aile-du-Vide non corrompue"] = {
302143,
},
["Carte au trésor perdu de Zem’lan"] = {
302150,
302933,
},
["Compendium bien-né des flots tourbillonnants"] = {
302187,
},
["Bouclier de mécacycle récupéré"] = {
302258,
},
["Cœur de champion"] = {
302273,
},
["Appareil de guidage à distance"] = {
302307,
302308,
},
["Boîte de vitesses ultra-perfectionnée"] = {
302348,
},
["Poissons perfides"] = {
302358,
},
["Acrobaties au fond de l’eau"] = {
302359,
},
["Navigation inter-océans"] = {
302360,
},
["Serre-tempête d’albâtre"] = {
302361,
},
["Aile-tonnerre d’albâtre"] = {
302362,
},
["Gueule du Vide"] = {
1235531,
},
["Réserve de marchand"] = {
302380,
},
["Instincts élémentaires"] = {
302381,
},
["Dégâts aux aberrations"] = {
302382,
},
["Coureur des fonds marins"] = {
302383,
},
["Résurrection améliorée"] = {
302385,
},
["Figurine d’Azeroth : Bondo Grosbloc"] = {
303058,
},
["Vision aveugle"] = {
328141,
},
["Figurine d’Azeroth : Troggeur"] = {
303035,
},
["Socle de présentation pour figurine d’Azeroth : Mécagone"] = {
302445,
},
["Figurine d’Azeroth : Suprétincelle"] = {
303054,
},
["Figurine d’Azeroth : Gazleu"] = {
303053,
},
["Figurine d’Azeroth : CT-8"] = {
303057,
},
["Figurine d’Azeroth : roi Mécagone"] = {
303055,
},
["Figurine d’Azeroth : Erazmin"] = {
303056,
},
["Figurine d’Azeroth : Kolmatt Baragarde"] = {
303060,
},
["Figurine d’Azeroth : Clétoile"] = {
303062,
},
["Jambes de nageur"] = {
302459,
},
["Navigation intra-océan"] = {
302467,
},
["Scanner quasi-multifonction"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Reliquaire aqueux"] = {
304545,
},
["Sang coagulé du vaincu"] = {
302498,
},
["Environnementaliste benthique"] = {
302502,
},
["Figurine d’Azeroth : Naeno Mégavroum"] = {
303059,
},
["Flots déferlants"] = {
302579,
306146,
},
["Figurine d’Azeroth : Explosotron"] = {
303061,
},
["Négociation du Vide"] = {
302696,
},
["Trophée du gueulethon de la fête des Brasseurs"] = {
362988,
},
["Mâchouille de léviathan"] = {
302773,
},
["Algues lumineuses"] = {
302776,
},
["Figurine d’Azeroth : Sapphronetta"] = {
303063,
303144,
},
["Fleur attirante"] = {
302906,
},
["Invocation de zoatroïde"] = {
302918,
},
["Siphon"] = {
324003,
},
["Toute-puissance du prodige"] = {
302986,
302988,
},
["Régénération instable"] = {
302987,
},
["Sous-couche irradiée"] = {
303003,
},
["Cœur des Arcanes"] = {
303006,
},
["Fidèle jusqu’au bout"] = {
303007,
},
["Flots ondulants"] = {
303008,
},
["Corail d’eau froide en bourgeon"] = {
303020,
},
["Pulvérobot 0D"] = {
303023,
},
["Proclamation d’édit"] = {
303028,
},
["Édits des Infidèles"] = {
303036,
},
["Figurine d’Azeorth : Izira Ligécrou"] = {
303052,
},
["Étaler les pièces détachées"] = {
303112,
},
["Explosion de poisson-globe"] = {
303133,
},
["Chasseur de cauchemars"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Figurine d’Azeroth : Pascal-R01"] = {
303169,
},
["Figurine d’Azeroth : robot-bête"] = {
303172,
},
["Vision de trépas"] = {
303277,
303455,
},
["Fourreau de cérémonie ankoïen"] = {
303325,
},
["Fleur de mer éclatante"] = {
303334,
},
["Élégance"] = {
303346,
},
["Aiguillons paralysants"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Charge bioélectrique"] = {
303353,
},
["Frénésie délirante"] = {
303356,
},
["Éclair venimeux"] = {
303358,
},
["Lance convulsive"] = {
303361,
},
["Expérience des gardiens des Affranchis"] = {
303362,
},
["Expérience des gardiens ankoïens"] = {
303426,
},
["Masque sans-visage du trompe-la-mort"] = {
303459,
},
["Corail sanguinaire"] = {
303499,
444435,
444455,
},
["Désenchevêtrement"] = {
303515,
428913,
428974,
428977,
428979,
},
["Bernard-l’hermite étrangement sage"] = {
303541,
},
["Corail rasoir"] = {
303564,
303573,
304877,
},
["Masque sans-visage du souffrant"] = {
303600,
},
["Elémentalin irradié"] = {
303608,
},
["Remplissage…"] = {
303688,
},
["Algue gélatineuse luisante"] = {
303696,
},
["Tempête de l’éternelle"] = {
303718,
303732,
303733,
303734,
303735,
},
["Bourdon dos-de-miel"] = {
303766,
},
["Reine de l'essaim dos-de-miel"] = {
303767,
},
["Robot-coffre blindé"] = {
303784,
},
["Conflit et discorde"] = {
303834,
303835,
303836,
303837,
},
["Anneau d’amant maudit"] = {
303854,
304922,
},
["Conque abyssale"] = {
303856,
303857,
},
["Haine de Sa cour"] = {
303872,
},
["Récompense rare achetée"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Carnivore des profondeurs"] = {
303893,
},
["Barbecue"] = {
303899,
},
["Défenses gymnotiques"] = {
303919,
},
["Influence de sorceleuse"] = {
303937,
},
["Morsure électrisante"] = {
303953,
},
["Carte de la dernière veine du monde"] = {
303988,
303989,
},
["Une petite clé mécanique"] = {
303990,
},
["Livre des Affranchis"] = {
303994,
},
["Charme ankoïen sculpté"] = {
303995,
},
["Passer au crible"] = {
303998,
},
["Glyphe des sombres profondeurs"] = {
304029,
304030,
},
["Glyphe de furie de vapeur"] = {
304032,
304033,
},
["Glyphe des vagues glaciales"] = {
304035,
304036,
},
["Poisson déviant fermenté"] = {
304037,
},
["Glyphe d’abeilles féroces"] = {
304042,
},
["Abeilles féroces"] = {
304041,
},
["Poche remplie de peinture"] = {
304102,
},
["Plaie-des-mers"] = {
304108,
},
["Vigueur du champ d’honneur"] = {
304109,
},
["Ferraille rouillée"] = {
304110,
},
["Étincelle des éléments"] = {
304112,
},
["Spores gangreneuses"] = {
304114,
},
["Brume stimulante"] = {
304115,
},
["Pierre à aiguiser empoisonnée"] = {
304117,
},
["Foreuse améliorée"] = {
304118,
},
["Garde-brassards"] = {
304119,
},
["Vitesse liquide"] = {
304120,
},
["Abattage naturel"] = {
304122,
},
["Équilibrage de la nature"] = {
304124,
},
["Phytothérapie"] = {
304126,
},
["Défenseur de la Pandarie"] = {
304134,
},
["Repos de la Nature"] = {
304139,
},
["Insigne de chasseur de mages"] = {
304146,
},
["Tourne-sort"] = {
304151,
},
["Souvenirs des profondeurs"] = {
304550,
},
["Bottes du combattant remarquable en plaques"] = {
306086,
306087,
},
["Gantelets du combattant remarquable en plaques"] = {
306084,
306085,
},
["Grèves du combattant remarquable en plaques"] = {
306082,
306083,
},
["Bouclier du combattant remarquable"] = {
306310,
306312,
},
["Sangle du combattant remarquable en plaques"] = {
306080,
306081,
},
["Garde-bras du combattant remarquable en plaques"] = {
306078,
306079,
},
["Sabre d’abordage du combattant remarquable"] = {
305852,
305853,
},
["Fracasseur du combattant remarquable"] = {
305850,
305851,
},
["Sorcelame du combattant remarquable"] = {
305848,
305849,
},
["Perforeuse du combattant remarquable"] = {
305846,
305847,
},
["Arme d’hast du combattant remarquable"] = {
305844,
305845,
},
["Sable réchauffé par le soleil"] = {
304369,
},
["Ombrécaille"] = {
304370,
},
["Symbole de Gral"] = {
304372,
},
["Service de table du palais Éternel"] = {
304373,
},
["Bottines du combattant remarquable en cuir"] = {
304413,
304414,
},
["Gantelets du combattant remarquable en cuir"] = {
304416,
304417,
},
["Jambières du combattant remarquable en cuir"] = {
304419,
304420,
},
["Sangle du combattant remarquable en cuir"] = {
304422,
304423,
},
["Garde-bras du combattant remarquable en cuir"] = {
304425,
304426,
},
["Bottines du combattant remarquable en mailles"] = {
304428,
304429,
},
["Gantelets du combattant remarquable en mailles"] = {
304431,
304432,
},
["Jambières du combattant remarquable en mailles"] = {
304434,
304435,
},
["Sangle du combattant remarquable en mailles"] = {
304437,
304438,
},
["Garde-bras du combattant remarquable en mailles"] = {
304440,
304441,
},
["Arc du combattant remarquable"] = {
304443,
304444,
},
["Poisson suffocant"] = {
304502,
},
["Râtelier d’armes zanj’ir"] = {
304504,
},
["Panneau d’avertissement shirakess"] = {
304505,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Gants troublants en tissemer"] = {
304559,
},
["Gants aliénants en tissemer"] = {
304560,
},
["Gants indicibles en tissemer"] = {
304561,
},
["Braies troublantes en tissemer"] = {
304562,
},
["Braies aliénantes en tissemer"] = {
304563,
},
["Braies indicibles en tissemer"] = {
304564,
},
["Cape du combattant remarquable en satin"] = {
304566,
304567,
},
["Bottes du combattant remarquable en satin"] = {
304569,
304570,
},
["Mitaines du combattant remarquable en satin"] = {
304572,
304573,
},
["Pantalon du combattant remarquable en satin"] = {
304575,
304576,
},
["Ceinture du combattant remarquable en satin"] = {
304578,
304579,
},
["Brassards du combattant remarquable en satin"] = {
304581,
304582,
},
["Lampe marine de Terradiance"] = {
304620,
},
["Discipline du Brisant"] = {
304628,
},
["Chasseur pélagique"] = {
304637,
},
["Emprunter l’ascenseur : niveau 05"] = {
304641,
},
["Clé de l’ascenseur : niveau 10"] = {
304642,
},
["Clé de l’ascenseur : niveau 15"] = {
304643,
},
["Clé de l’ascenseur : niveau 20"] = {
304644,
},
["Carapace brillepointe"] = {
304660,
},
["Enveloppe de boue"] = {
304662,
},
["Gelée boueuse"] = {
304663,
},
["Bouclier écaille-de-foudre"] = {
304665,
},
["Bouclier des marées"] = {
304668,
},
["Totem de la mer"] = {
304672,
},
["Totem des tempêtes marines"] = {
304675,
},
["Glande odorante de mordragon"] = {
304692,
},
["Aileron alpha"] = {
304696,
},
["Coup de la conque"] = {
304697,
},
["Perle abyssale"] = {
304699,
},
["Carapace-rasoir"] = {
304701,
},
["Ailerons acérés"] = {
304711,
},
["Gouttelette de marée"] = {
304715,
305271,
},
["Cellule d’anima vorace"] = {
304898,
},
["Harnais de molosse âme-morte"] = {
343635,
},
["Harnais de limier de l’Antre"] = {
343632,
},
["Glas divin"] = {
440337,
},
["Trans-mogu-fication"] = {
305123,
},
["Orbe de réhabilitation mentale"] = {
307870,
},
["Bâton intuitif du combattant remarquable"] = {
305170,
305171,
},
["Serpent noir de N’Zoth"] = {
305182,
},
["Création d’objet"] = {
449788,
},
["Traque d’âme"] = {
305453,
},
["Création d’une endeuillée"] = {
305580,
},
["Mécanotrotteur de Mécagone"] = {
305592,
},
["Redimensionneur"] = {
305716,
325346,
},
["Création d’une plante-torche du veilleur"] = {
305761,
},
["Création d’une fatalée"] = {
305764,
},
["Bottes aliénantes en cuir des tourbières"] = {
305795,
},
["Bottes troublantes en cuir des tourbières"] = {
305796,
},
["Jambières aliénantes en cuir des tourbières"] = {
305798,
},
["Jambières indicibles en cuir des tourbières"] = {
305799,
},
["Grèves troublantes en écailles rocheuses"] = {
305800,
},
["Bottes indicibles en écailles rocheuses"] = {
305801,
},
["Bottes aliénantes en écailles rocheuses"] = {
305802,
},
["Bottes troublantes en écailles rocheuses"] = {
305803,
},
["Jambières troublantes en cuir des tourbières"] = {
305804,
},
["Bottes indicibles en cuir des tourbières"] = {
305805,
},
["Grèves aliénantes en écailles rocheuses"] = {
305806,
},
["Grèves indicibles en écailles rocheuses"] = {
305807,
},
["Garde-mort nécrotique"] = {
305824,
306200,
},
["Ceinturon indicible en osménite"] = {
305838,
},
["Ceinturon aliénant en osménite"] = {
305839,
},
["Ceinturon troublant en osménite"] = {
305840,
},
["Garde-jambes indicibles en osménite"] = {
305841,
},
["Garde-jambes aliénants en osménite"] = {
305842,
},
["Garde-jambes troublants en osménite"] = {
305843,
},
["Destructeur tempête-d’acier du combattant remarquable"] = {
305858,
305859,
},
["Discombobulateur du combattant remarquable"] = {
305861,
305862,
},
["Sceptre ensorceleur du combattant remarquable"] = {
305937,
305938,
},
["Lunettes à engrenages essentielles"] = {
305940,
},
["Lunettes à engrenages supérieures"] = {
305941,
},
["Lunettes à engrenages 4-N0M-4-L13"] = {
305942,
},
["Bésicles synthétiques essentielles"] = {
305943,
},
["Bésicles synthétiques supérieures"] = {
305944,
},
["Bésicles synthétiques 4-N0M-4-L13"] = {
305945,
},
["Binocles orthogonaux essentiels"] = {
305946,
},
["Binocles orthogonaux supérieurs"] = {
305947,
},
["Binocles orthogonaux 4-N0M-4-L13"] = {
305948,
},
["Verres bifocaux bioniques essentiels"] = {
305949,
},
["Verres bifocaux bioniques supérieurs"] = {
305950,
},
["Verres bifocaux bioniques 4-N0M-4-L13"] = {
305951,
},
["Calice du combattant remarquable ciselé"] = {
305953,
305954,
},
["Jonc orné d’un œil de léviathan sans pareil"] = {
305980,
},
["Jonc orné d’un œil de léviathan éveillé"] = {
305981,
},
["Jonc orné d’un œil de léviathan délié"] = {
305982,
},
["Pierre d’alchimiste sans pareille"] = {
305992,
},
["Pierre d’alchimiste éveillée"] = {
305993,
},
["Pierre d’alchimiste déliée"] = {
305994,
},
["Lecture de stèle du vice"] = {
306069,
},
["Armure tactique X-52"] = {
306131,
313633,
},
["Orbe d’animatière"] = {
306318,
},
["Grogneur loup-de-givre"] = {
306421,
},
["Hyène de caravane"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Friandise éthérienne"] = {
306426,
},
["Élixir d’Ouko Doukacque"] = {
306464,
},
["Rune de Vantus : Ny’alotha, la cité en éveil"] = {
306481,
306482,
306483,
306506,
},
["Frénésie écumante"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Décret élyséen"] = {
440341,
},
["Drain d’anima"] = {
310984,
},
["Renforcement d’Ashjra’kamas"] = {
307026,
},
["Chaudron éternel"] = {
307087,
307151,
307153,
307154,
307157,
},
["Potion d’Agilité spectrale"] = {
307159,
},
["Potion d’ombres endurcies"] = {
307160,
},
["Potion de clarté spirituelle"] = {
307161,
},
["Potion d’Intelligence spectrale"] = {
307162,
},
["Potion d’Endurance spectrale"] = {
307163,
},
["Potion de Force spectrale"] = {
307164,
},
["Sérum antivenin spirituel"] = {
307165,
},
["Flacon spectral de puissance"] = {
307185,
},
["Huile du cœur d’ombre"] = {
320798,
},
["Huile d’embaumeur"] = {
321389,
},
["Apprendre les secrets de N’Zoth"] = {
315104,
},
["Pierre d’ombre"] = {
307143,
},
["Pierres en minerai"] = {
307144,
},
["Flacon éternel"] = {
307166,
},
["Flacon d’Endurance spectrale"] = {
307187,
},
["Vide résonnant"] = {
318280,
318485,
318486,
1225880,
},
["Gyrocoptère de safari d’explorateur"] = {
307256,
},
["Marcheur des dunes d’explorateur"] = {
307263,
},
["Rikki"] = {
307264,
},
["Totem agrandisseur"] = {
307378,
},
["Potion d’exorcismes renforcés"] = {
307494,
},
["Potion de feu fantomatique"] = {
307495,
},
["Potion d’éveil divin"] = {
307496,
},
["Potion de fixation mortelle"] = {
307497,
},
["Assemblage du maillet tonal"] = {
307426,
},
["Étincelle radieuse"] = {
440336,
},
["Sonnaille de purification"] = {
307486,
},
["Sylvanage"] = {
307654,
},
["Andouïe"] = {
307655,
},
["Passe-partout en læstrite"] = {
346245,
},
["Affichage"] = {
1266346,
},
["Fidèle de N’Zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Lance du Bastion"] = {
440331,
},
["Wyrm éternel ensorcelé"] = {
307932,
},
["Ensemble : tenue de combat de vaillance"] = {
308006,
},
["Ensemble : grande tenue de Brume-funeste"] = {
308007,
},
["Ensemble : les éléments"] = {
308008,
},
["Ensemble : armure Sombreruse"] = {
308009,
},
["Ensemble : habits du dévot"] = {
308010,
},
["Ensemble : armure de Sancteforge"] = {
308011,
},
["Ensemble : tenue de parade de magistère"] = {
308012,
},
["Ensemble : armure de bestiaire"] = {
308013,
},
["Ensemble : grande tenue du Cœur-sauvage"] = {
308014,
},
["Documents saisis"] = {
308022,
},
["Localisateur de résonance"] = {
308023,
},
["Wyrmelin d’anima"] = {
308067,
},
["Dispersion des spores"] = {
308071,
},
["Couineur l’entourloupeur"] = {
308078,
},
["Yun porte-bonheur"] = {
308087,
},
["Feu d’artifice de célébration"] = {
308211,
},
["15e anniversaire de WoW"] = {
308212,
},
["Ballons d'anniversaire rouges"] = {
308217,
},
["Ballons d'anniversaire bleus"] = {
308218,
},
["Épingle très pointue"] = {
308219,
},
["Bélier de combat foudrepique"] = {
308250,
},
["Daisy"] = {
308369,
},
["Festin étonnamment savoureux"] = {
308458,
},
["Festin de fine gueule"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Illusion : sables piquants"] = {
308594,
},
["Illusion : froid éthéré"] = {
308706,
},
["Pierre de foyer du voyageur éternel"] = {
308742,
},
["Omnivoyant de Ny’alotha"] = {
308814,
},
["Abeille en bouteille"] = {
308817,
},
["Foyer à Tranquillien"] = {
308841,
},
["Ajouter l’affixe Envoûtant à la clé mythique"] = {
308844,
},
["Formation d’un assemblage"] = {
308879,
},
["Peau cruelle lourde"] = {
308897,
},
["Toucher de Therazane"] = {
308911,
},
["Toucher du Seigneur des glaces"] = {
308912,
},
["Arcane ardente"] = {
308913,
},
["Force d’ombre"] = {
308914,
},
["Lei du Donneur de vie"] = {
308917,
},
["Écumeur Cogn'Baff"] = {
308921,
},
["Cuirassé Cogn'Baff"] = {
308922,
},
["Houx sauvage"] = {
308923,
},
["Bombe d’anima"] = {
329037,
},
["Tambours de férocité mortelle"] = {
309658,
},
["Ceinture desserrée"] = {
309222,
},
["Appliquer l’argile"] = {
309343,
},
["Doigts collants"] = {
309429,
},
["Glyphe de portions somptueuses"] = {
309443,
},
["Portions somptueuses"] = {
309441,
},
["Papi"] = {
309516,
},
["Papillonneur héliotrope"] = {
309519,
},
["Voleteur cramoisi"] = {
309522,
},
["Récolte d’Ombreterre"] = {
309524,
},
["Force éternelle"] = {
309526,
},
["Évitement augmenté"] = {
309530,
},
["Ponction augmentée"] = {
309531,
},
["Pas léger"] = {
309532,
},
["Agilité éternelle"] = {
309534,
},
["Rempart éternel"] = {
309535,
},
["Meurtrissure noire"] = {
309563,
},
["Âme illuminée"] = {
309608,
},
["Intelligence éternelle"] = {
309609,
},
["Pierre de foyer d’ombre"] = {
309610,
},
["Doctrine de Coup critique"] = {
309616,
},
["Doctrine de Hâte"] = {
309617,
},
["Doctrine de Maîtrise"] = {
309618,
},
["Doctrine de Polyvalence"] = {
309619,
},
["Force enténébrée"] = {
309620,
},
["Grâce éternelle"] = {
309621,
},
["Vigueur transcendée"] = {
309622,
},
["Révélation vicieuse"] = {
309623,
},
["Direction céleste"] = {
309627,
},
["Barre d’éléthium enchanté"] = {
309636,
},
["Éclat sacré"] = {
309644,
},
["Activer choix supplémentaire"] = {
309670,
},
["Jouer de la flûte"] = {
309678,
338397,
339737,
346059,
},
["Masque sans-visage du pont brûlé"] = {
310007,
},
["Masque sans-visage de la longue nuit"] = {
310008,
},
["Masque sans-visage de sombre imagination"] = {
310010,
},
["Éruption incisive"] = {
313113,
},
["Des bénéfices à engranger : +200"] = {
310089,
},
["Houlette de gormier"] = {
310105,
311721,
},
["Carapace psychique"] = {
314585,
314621,
},
["Forme d’âme"] = {
441764,
441765,
},
["Sombrevision"] = {
310195,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Des bénéfices à engranger : +100"] = {
310242,
},
["Des bénéfices à engranger : +50"] = {
310243,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["Déguisement de D’yet"] = {
310339,
},
["Armes de l’Ordre"] = {
440345,
},
["Grenade casse-noisettes"] = {
321271,
},
["Mine d’Ombreterre"] = {
321283,
},
["Bottes à redistribution inertielle"] = {
330914,
},
["PI3G3-4M3"] = {
330338,
},
["Micro-condensateur nécrostatique"] = {
332979,
332992,
},
["Engrandisseur de cible optique"] = {
321536,
},
["Visée réflexe infravert"] = {
321535,
},
["Générateur de tunnel spatiotemporel : Ombreterre"] = {
310535,
},
["Appât à sole solitaire"] = {
331688,
},
["Appât à carangue iridescente"] = {
331692,
},
["Appât à brochet branchies-argentées"] = {
331690,
},
["Appât à tarpon grêlé"] = {
331695,
},
["Appât à piranha épineux"] = {
331699,
},
["Appât à thade élyséen"] = {
331698,
},
["Canne à pêche des négociants - aura d’appât"] = {
310674,
},
["Répandre de la poussière de Fée"] = {
310677,
},
["Délestage d’anima"] = {
310724,
},
["Fiole de poix caustique"] = {
310763,
},
["Habits rituels kyrians"] = {
310863,
314669,
},
["Cape en dentelle d’ombre"] = {
310898,
},
["Bourse d’artisan"] = {
332684,
},
["Ailes de Branchet"] = {
341685,
},
["Souffle des mourants"] = {
311185,
311186,
311187,
311188,
},
["Puissance élyséenne"] = {
357996,
364930,
},
["Étincelle d’inspiration"] = {
311214,
311215,
311216,
311217,
},
["Fiole de préservation mentale"] = {
311248,
},
["Certificat d’explorateur"] = {
311270,
},
["Force du gardien"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Lancer de poudre de boufflante"] = {
311385,
},
["Contrat : Les Transcendés"] = {
311409,
311458,
},
["Contrat : L’Hallali"] = {
311410,
311459,
},
["Contrat : L’Armée immortelle"] = {
311411,
311460,
},
["Contrat : La cour des Moissonneurs"] = {
311412,
311457,
},
["Écrit de pillage de tombes"] = {
311649,
},
["Codex de l’esprit impassible"] = {
311424,
324029,
},
["Suite d’Invincibilité"] = {
311444,
},
["Rune de Vantus : château Nathria"] = {
311453,
311685,
},
["Écrit de Robustesse surnaturelle"] = {
311461,
},
["Écrit de cris de guerre surnaturels"] = {
311462,
},
["Visions coalescentes"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Suite de Quiétude"] = {
311625,
},
["Créer une suite d’Invincibilité"] = {
311626,
},
["Créer une suite de Voracité"] = {
311628,
},
["Suite de Putrescence"] = {
311629,
},
["Foyer au repos de Faol"] = {
311643,
},
["Insigne rajani"] = {
311646,
},
["Insigne de l’Accord d’Uldum"] = {
311647,
},
["Purifier la pierre"] = {
311651,
},
["Gelée peste-née"] = {
312833,
},
["Parchemin de téléportation vers le Nexus"] = {
311678,
},
["Parchemin du camp de Tirisfal"] = {
311681,
},
["Parchemin de Caer Darrow"] = {
311703,
},
["Parchemin du bois de la Pénombre"] = {
311704,
311709,
},
["Foyer à Baie-du-Butin"] = {
311705,
},
["Parchemin des terres Foudroyées"] = {
311711,
311800,
},
["Parchemin de la forêt d’Elwynn"] = {
311712,
},
["Mérite du champ de bataille"] = {
311724,
},
["Foyer au tombeau d’Uther"] = {
311749,
},
["Dépôt d’asticots"] = {
311786,
},
["Parchemin de Karazhan"] = {
311798,
},
["Cruche de pureté"] = {
311850,
},
["Cruche de grenier"] = {
311857,
},
["Cruche de jade"] = {
311861,
},
["Doublet de joyaux revitalisant"] = {
311870,
},
["Foyer à Reflet-de-Lune"] = {
311897,
},
["Crapaud marqué par le Vide"] = {
312029,
},
["Louveteau marqué par le Vide"] = {
312030,
},
["Millésime de Nomi"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Appareil à E-vapeur"] = {
312169,
},
["Transformation maléfique"] = {
312455,
},
["Dissipation de l’illusion"] = {
351205,
},
["Savourer la violence"] = {
312643,
},
["Essaim vorace"] = {
444301,
},
["Fontes"] = {
312692,
},
["Le Vide informe"] = {
312793,
312794,
312795,
312796,
},
["Couvée de Ha Li"] = {
312751,
},
["Gargon Brise-Espoir"] = {
312753,
},
["Gargon de bataille Vrednic"] = {
312754,
},
["Cerf runique lumerêve"] = {
312759,
},
["Cerf runique lumerêve enchanté"] = {
312761,
},
["Chasseur d’âmes antrelige"] = {
312762,
},
["Durécaille sombre-terrier"] = {
312763,
},
["Danse-Soleil"] = {
312765,
},
["Sabot-sinistre rapide"] = {
312767,
},
["Rôdeur doré"] = {
342334,
},
["Animacarus cliquetant"] = {
312776,
},
["Aile de l’effroi à pointe d’argent"] = {
312777,
},
["Noble sacrifice"] = {
312813,
},
["Réprimande retentissante"] = {
440333,
},
["Ailes de Fée"] = {
331311,
},
["Appât d’anima"] = {
313058,
},
["Tourment en bouteille"] = {
313087,
},
["Griffe d’obsidienne"] = {
313148,
313194,
},
["Conque abyssale scintillante"] = {
313157,
313158,
},
["Fureur spontanée"] = {
313168,
},
["Masochiste"] = {
313211,
},
["Dernière étreinte"] = {
313246,
},
["Chose de l’Au-delà"] = {
313301,
},
["Confrontation de la vérité"] = {
313377,
},
["Breuvage purificateur"] = {
313397,
},
["Immunité à la gelée blanche"] = {
317426,
},
["Carillon"] = {
313480,
},
["Carillon de célérité"] = {
313506,
},
["Chaînes de regret"] = {
313512,
},
["Hypnotique"] = {
313532,
},
["Vol de dragon - couverture"] = {
313568,
},
["Déchiqueteur de psyché"] = {
313640,
},
["Dispersion de poudre d’alinth"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifeste de la folie : chapitre 1"] = {
313948,
},
["Manifeste de la folie"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Coagulum suintant"] = {
314070,
},
["Briser le phylactère"] = {
314080,
},
["Drapeau de désassemblage"] = {
314081,
},
["Cloche du souvenir"] = {
315988,
},
["Poudre de lotus mortifère"] = {
314360,
315150,
},
["Pacte des traqueurs d’âmes"] = {
356262,
364739,
},
["Rognure d’âme languissante"] = {
356254,
364937,
},
["Protection de l’avarice"] = {
314359,
},
["Annuler les auras de la scène"] = {
314407,
},
["Os délicieux"] = {
314497,
},
["Brèche du gladiateur"] = {
314572,
314576,
},
["Libellume enragée"] = {
314605,
},
["Rituel du Vide de Ny’alotha"] = {
314631,
},
["Étincelle de force inébranlable"] = {
314671,
},
["Souffle de l’esprit éternel"] = {
314689,
},
["Rejeton du Vide"] = {
1250138,
},
["Carillon à vent harmonieux"] = {
314737,
},
["Puissance fluctuante"] = {
440344,
},
["Ténèbres croissantes"] = {
443760,
},
["Drain de noyau d’anima"] = {
314924,
},
["Cœur d’harmonisation"] = {
314940,
},
["Écho des éons"] = {
314988,
},
["Serpent-nuage ivoire"] = {
315014,
},
["Grrloc gargantuesque"] = {
315132,
},
["Exposition à la flamme éternelle"] = {
315152,
},
["Muar"] = {
315221,
},
["Anubisath marqué par le Vide"] = {
315225,
},
["Rejeton de l’essaim aqir"] = {
315229,
},
["Ra’kim"] = {
315231,
},
["Ouverture délicate"] = {
315240,
},
["Œil de la Corruption"] = {
315270,
},
["Gloups"] = {
315285,
},
["Ajouter l’affixe Éveillé à la clé mythique"] = {
315287,
},
["Chargeur"] = {
315290,
},
["Lièvre marqué par le Vide"] = {
315297,
},
["Chat marqué par le Vide"] = {
315298,
},
["Rat marqué par le Vide"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Scarabée marqué par le Vide"] = {
315303,
},
["Schlingue"] = {
315304,
},
["Bride spectrale"] = {
315315,
},
["K’âlin"] = {
315339,
},
["Tentacule corrompu"] = {
315353,
},
["Halitose"] = {
315355,
},
["Tunnelier aqir"] = {
315360,
},
["Dépit du gladiateur"] = {
315362,
316008,
},
["Chameau pygmée"] = {
315363,
},
["Guetteur des dunes maudit"] = {
315367,
},
["Rôdeur pernicieux"] = {
315370,
},
["Défenseur de jade"] = {
315371,
},
["Gruon plumevent"] = {
315372,
},
["Serpent de guerre rajani"] = {
315427,
},
["Tome des mets innommables"] = {
316389,
},
["Membre abominable"] = {
440346,
},
["Magistral"] = {
315529,
315530,
315531,
},
["Efficace"] = {
315544,
315545,
315546,
},
["Polyvalent"] = {
315549,
315552,
315553,
},
["Drastique"] = {
315554,
315557,
315558,
},
["Éclair de lucidité"] = {
315574,
318239,
},
["Chargé de vita"] = {
315586,
},
["Siphonneur"] = {
315590,
315591,
315592,
},
["Évitant"] = {
315607,
315608,
315609,
},
["Larme d’Azeroth"] = {
315613,
315629,
},
["Bijou volduni orné"] = {
315616,
},
["Carotte aux épices exotiques"] = {
315623,
},
["Cuivre de guerre de Portvaillant"] = {
315627,
},
["Tome d’eaugure"] = {
315628,
},
["Insigne de soldat mort"] = {
315638,
315649,
},
["Figurine de Jani"] = {
315663,
},
["Les collines verdoyantes de Stranglelianes"] = {
315682,
},
["Chargé de Vide"] = {
315736,
},
["Cristal de transmutation"] = {
315756,
},
["Drake des quatre vents"] = {
315847,
},
["Mâche-Courrier"] = {
315987,
},
["Réacteurs d’appoint"] = {
316042,
},
["Attraper le bonus"] = {
316043,
},
["Lier la clé mythique au donjon Opération Mécagone - La casse"] = {
316052,
},
["Lier la clé mythique au donjon Opération Mécagone - L’atelier"] = {
316053,
},
["Maraudeur du désert"] = {
316275,
},
["Terreur-du-ciel bat-le-désert"] = {
316276,
},
["Agiter le grignoteur juteux"] = {
316317,
},
["Bourdon malveillant"] = {
316337,
},
["Bourdon barbillombre"] = {
316339,
},
["Grouillant malfaisant"] = {
316340,
},
["Parasite frétillant"] = {
316343,
},
["Vif-sabot insaisissable"] = {
316493,
},
["Dévorer la vitalité"] = {
318294,
},
["Flagellant gémissant"] = {
316627,
},
["Minigriffe"] = {
316628,
},
["Expérience 13"] = {
316629,
},
["Taraudeur éveillé"] = {
316637,
},
["Noyau de fusion effondré"] = {
316706,
},
["Éclair de clairvoyance"] = {
318299,
},
["Fidèle quilen de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R’frchssmnt"] = {
316736,
316738,
316739,
316740,
316741,
},
["Vérités murmurées"] = {
316780,
},
["Vérité ineffable"] = {
318303,
318484,
},
["Alpaga toison-vernale"] = {
316802,
},
["Appendice dénaturé"] = {
318481,
318482,
318483,
1227297,
},
["Sonner la chasse"] = {
316914,
},
["Ébranleur d’esprit"] = {
316937,
},
["Un minuscule chapeau d’hiver"] = {
316934,
},
["Descente draconique"] = {
316944,
},
["Œil arraché à N’Zoth"] = {
316985,
},
["Obélisque du Soleil"] = {
316991,
},
["Recrutement de lanciers de Ramkahen vétérans"] = {
317057,
},
["Recrutement de mande-étincelles rajani vétérans"] = {
317059,
},
["Missions 8.3 - Accord d’Uldum - Troupes débloquées"] = {
317063,
},
["Missions 8.3 - Rajani - Troupes débloquées"] = {
317064,
},
["Dévastation du Crépuscule"] = {
318276,
318477,
318478,
1225045,
},
["Féligre mordoré"] = {
317177,
},
["Nécessaire de rasage de précision de Coiffeboucle"] = {
317204,
},
["Crâne touché par le Vide"] = {
317210,
318407,
},
["Élixir fangenuit"] = {
317216,
},
["Totem du souvenir touché par le Vide"] = {
317938,
},
["Laisse tentaculaire du Vide pour mascotte"] = {
317219,
},
["Lunettes du Vide ultra sensibles"] = {
317222,
},
["Étoiles infinies"] = {
318274,
318487,
318488,
1227211,
},
["Illusion : Tranchant du Vide"] = {
317273,
},
["Invocation d’un marcheur du Vide"] = {
317536,
},
["Venin insidieux"] = {
1302568,
},
["Calmiflore"] = {
317741,
},
["Croquejuteuse mûre"] = {
317742,
},
["Renforcement draconique"] = {
317860,
},
["Cryptogramme d’extraction"] = {
317978,
},
["Phaluisant soyeux"] = {
318051,
},
["Aile-écorchée de porte-mort"] = {
318052,
},
["Bourdon de traversée du voile"] = {
318107,
},
["Tuer"] = {
429378,
436464,
},
["Dissolvant à insectes"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Déferlement de vitalité"] = {
318270,
318495,
318499,
},
["Esprit affûté"] = {
318269,
318494,
318498,
},
["Élan mortel"] = {
318268,
318493,
318497,
},
["Emballement du pouls"] = {
318266,
318492,
318496,
},
["Jeune barbillombre"] = {
318300,
318321,
318333,
},
["Résolution inébranlable"] = {
318378,
},
["Recrutement de vétérans de mêlée"] = {
318427,
},
["Recrutement de tireurs vétérans"] = {
318428,
},
["Recrutement de vétérans montés"] = {
318429,
},
["Recrutement de vétérans de marine"] = {
318430,
},
["Amas d’œufs aqir"] = {
318453,
},
["Représentation privée"] = {
318593,
},
["Yeux omnivoyants"] = {
318571,
},
["Renny"] = {
318876,
},
["Créer un parchemin scellé de Pourriture d’âme"] = {
319035,
},
["Association"] = {
319109,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Champ de fleurs"] = {
319191,
},
["Cristal d’anima fracturé"] = {
319892,
},
["Convenances du désert"] = {
319983,
},
["Siphon de gelée"] = {
320616,
},
["Outils de Niya : bardanes"] = {
320659,
},
["Outils de Niya : poison"] = {
320660,
},
["Secouez-moi !"] = {
320669,
},
["Psaume de délivrance"] = {
336165,
},
["Glaçon macabre"] = {
333393,
},
["Protection de Triune"] = {
333373,
},
["Griffe d’Endereth"] = {
337038,
},
["Carton d’invitation : baronne Vashj"] = {
321317,
321546,
},
["Crochet de récolte"] = {
330485,
},
["Agenda des festivités de Témel"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
},
["Carton d’invitation : dame Baie-de-Lune"] = {
321484,
321551,
},
["Carton d’invitation : la comtesse"] = {
321485,
321584,
},
["Carton d’invitation : Mikanikos"] = {
321486,
321555,
},
["Carton d’invitation : invité d’honneur 5"] = {
321487,
},
["Carton d’invitation : invité d’honneur 6"] = {
321488,
},
["Vision souveraine"] = {
321578,
},
["Carton d’invitation : Alexandros Mograine"] = {
321586,
},
["Carton d’invitation : capitaine de l’Hallali Korayn"] = {
321589,
},
["Carton d’invitation : marchedroit Adrestès"] = {
321591,
},
["Carton d’invitation : Rondel et Férul"] = {
321593,
},
["Carton d’invitation : Choufa"] = {
321597,
},
["Carton d’invitation : gardien de la crypte Kassir"] = {
321599,
},
["Carton d’invitation : dromane Aliothe"] = {
321601,
},
["Carton d’invitation : grand maître Vole"] = {
321603,
},
["Carton d’invitation : Kléia et Pélagos"] = {
321605,
},
["Carton d’invitation : Marileth, catalyseur de peste"] = {
321607,
},
["Carton d’invitation : Sika"] = {
321609,
},
["Contrat : Décorations traditionnelles"] = {
321611,
},
["Contrat : Miroirs mystères"] = {
321613,
},
["Contrat : Réminiscences mortelles"] = {
321615,
},
["Contrat : Décorations 4"] = {
321617,
},
["Contrat : Rituels d’expiation"] = {
321619,
},
["Contrat : Aperçu du monde sauvage"] = {
321621,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Contrat : Calice Perdu"] = {
321637,
},
["Contrat : Divertissements 4"] = {
321639,
},
["Contrat : Thé de Tubbins"] = {
321641,
},
["Contrat : Desserts divins"] = {
321643,
},
["Contrat : Champignons surprise !"] = {
321645,
},
["Contrat : Rafraîchissements 4"] = {
321647,
},
["Contrat : Volontaires venthyrs"] = {
321649,
},
["Contrat : Renforts vives-pierres"] = {
321651,
},
["Contrat : Armée de Maldraxxus"] = {
321656,
},
["Contrat : Sécurité 4"] = {
321658,
},
["Pieu d’anima"] = {
326980,
},
["Potion d’essence de dissimulation"] = {
321899,
},
["Munition empyréenne"] = {
345539,
345542,
345543,
},
["Fumée aveuglante"] = {
321985,
},
["Déguisement : rat de l’Antre"] = {
322006,
},
["Frénésie insaisissable"] = {
322013,
},
["Potion d’anima sacrificiel"] = {
322302,
},
["Placer une fleur d’anima"] = {
322325,
},
["Heaume en ombre-acier"] = {
322590,
},
["Espauliers en ombre-acier"] = {
322593,
},
["Revigoration du bosquet"] = {
322721,
},
["Equilibrer l’arme"] = {
322761,
322763,
},
["Stratagème du couard"] = {
336747,
},
["Faveur de l’Archonte"] = {
345474,
345502,
},
["Imprégner le cocon"] = {
323169,
},
["Avantage : eau imprégnée d’anima"] = {
323208,
},
["Avantage : couronne d’honneur"] = {
323289,
},
["Avantage : garde-robe ensorcelée"] = {
323290,
},
["Avantage : champignons rebondissants"] = {
323291,
},
["Avantage : cloche de ralliement"] = {
323293,
},
["Avantage : théière porte-bonheur de Tubbins"] = {
323294,
},
["Avantage : os de Nonosse"] = {
323295,
},
["Avantage : bassin à purotins festif"] = {
323296,
},
["Avantage : avantage 9"] = {
323297,
},
["Avantage : Permis de courses de brouettes"] = {
323298,
},
["Avantage : avantage 11"] = {
323299,
},
["Avantage : avantage 14"] = {
323300,
},
["Avantage : avantage 13"] = {
323301,
},
["Avantage : avantage 12"] = {
323302,
},
["Avantage : avantage 15"] = {
323303,
},
["Clé du niveau 6"] = {
323596,
},
["Clé du niveau 11"] = {
323598,
},
["Clé du niveau 16"] = {
323600,
},
["Clé du niveau 21"] = {
323601,
},
["Mains propres"] = {
323602,
},
["Bottines de l’âme"] = {
323609,
},
["Imprégnation d’esprit"] = {
323617,
},
["La traque"] = {
440340,
},
["Jeux d’esprit"] = {
440339,
},
["Pourriture d’âme"] = {
440348,
},
["Vitalité d’âme"] = {
323755,
},
["Escarmouche éternelle"] = {
323760,
},
["Liens éternels"] = {
323761,
},
["Caractéristiques sacrées"] = {
323762,
},
["Convoquer les esprits"] = {
440335,
},
["Gelée vorace"] = {
323826,
},
["Dispersion de poudre"] = {
323836,
},
["Javelot perce-ailes"] = {
323925,
},
["Trancher la tête"] = {
323959,
},
["Flacon d’esprit d’équipe"] = {
324038,
},
["Renfort d’armure désolé lourd"] = {
324088,
},
["Clé du niveau 26"] = {
324179,
},
["Clé du niveau 31"] = {
324180,
},
["Clé du niveau 36"] = {
324181,
},
["Clé du niveau 41"] = {
324182,
},
["Récupération de flamme éternelle"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Longévité alchimique"] = {
324375,
},
["Longévité culinaire"] = {
324376,
},
["Barde en cuir désolé"] = {
324454,
},
["Libellumes capturées"] = {
343958,
},
["Corruption - Élan mortel 1"] = {
324680,
},
["Caractéristiques éternelles"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Chakram de mort"] = {
440343,
},
["Tactiques de l’Hallali"] = {
325066,
},
["Carillon d’onction"] = {
325142,
},
["Pointes en fer"] = {
351867,
},
["Chargez !"] = {
1259633,
},
["250 stygies"] = {
325275,
},
["3 âmes libérées"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Extraction de souvenir"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Cryptogramme de déplacement"] = {
325624,
},
["Résonateur archonique"] = {
325651,
},
["Apaiser le trottesoie"] = {
325722,
326008,
},
["Essaim adaptatif"] = {
440342,
},
["Insigne de l’armée des Ténèbres"] = {
325776,
},
["Gloire"] = {
353577,
364934,
},
["Vague primordiale"] = {
440347,
},
["Pierre de foyer de Sylvarden"] = {
326064,
},
["Dominant"] = {
326260,
345180,
},
["Cor de guerre du baron"] = {
326315,
},
["Incinérateur fumécaille"] = {
326390,
},
["16e anniversaire de WoW"] = {
326396,
},
["Gâteau surprise rafistolé"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Lancer la gerbe"] = {
326457,
},
["Appeler Cordier"] = {
326525,
},
["Arsenal d’Heirmir : gemme médullaire"] = {
326572,
},
["Lame runique de Kein"] = {
326741,
},
["Sac d’affreuses bestioles"] = {
326750,
},
["Armes kyrianes"] = {
326813,
},
["Armes maldraxxi"] = {
326814,
},
["Armes faë"] = {
326815,
},
["Armes venthyrs"] = {
326816,
},
["Sylvetoile faë ouvragée"] = {
326818,
},
["Vénérable défenseur kyrian"] = {
326819,
},
["Os-lame maldraxxi chargée d’histoire"] = {
326820,
},
["Ancienne relique venthyr"] = {
326821,
},
["Jonc épineux"] = {
338388,
},
["Appeler Dionée"] = {
327002,
},
["Réparation d’assemblage"] = {
329065,
},
["Soutien abominable"] = {
331389,
},
["Piétinement de ligne faë"] = {
440196,
},
["Chasse aux rêves"] = {
327166,
},
["Appeler Atticus"] = {
327203,
},
["Lancer de gormelin"] = {
327259,
339634,
346010,
},
["Piège d’anima"] = {
327271,
},
["Redirection élémentaire"] = {
327273,
},
["Coup de froid"] = {
327284,
436573,
436577,
},
["Carton d’invitation : Tête-de-Caillasse"] = {
327299,
},
["Carton d’invitation : VIP 17"] = {
327303,
},
["Carton d’invitation : VIP 18"] = {
327308,
},
["Carton d’invitation : VIP 19"] = {
327313,
},
["Carton d’invitation : VIP 20"] = {
327318,
},
["Déformation temporelle"] = {
327351,
},
["Invocation de chasse-cadavres"] = {
327360,
},
["Ordre disciplinaire"] = {
327365,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Fauche-griffe colossal"] = {
327405,
},
["Araignée de guerre vicieuse"] = {
327407,
327408,
},
["Potentiel étendu"] = {
327489,
},
["Fragments glaciaires"] = {
327492,
},
["Appeler Marz"] = {
327556,
},
["Appeler Bonne-Bouille"] = {
327580,
},
["Siffler"] = {
327618,
},
["Décret : faveur de la baronne Vashj"] = {
327766,
},
["Décret : estime de la baronne Vashj"] = {
327767,
},
["Décret : bienveillance de la baronne Vashj"] = {
327769,
},
["Détermination inébranlable"] = {
327782,
327783,
327785,
},
["Pousse de tréant"] = {
327824,
},
["Piment de la mort en décomposition"] = {
327829,
},
["Rameau régénérateur"] = {
343656,
},
["Entraver Méphilès"] = {
327923,
},
["Corne creuse de chiropteffroi"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Renoncement au passé"] = {
328257,
},
["Méditation de combat"] = {
328266,
},
["Restauration sacrée"] = {
328301,
},
["Septicémie"] = {
440332,
},
["Croc-venin"] = {
402124,
},
["Offrir une stèle du vice"] = {
328524,
},
["Vents tranchants"] = {
433082,
433184,
433185,
433186,
},
["Ponction du marais des Affres"] = {
328603,
},
["Danse mortelle"] = {
363736,
364438,
},
["Suite de Sombrelune : Invincibilité"] = {
328741,
},
["Perspective dorée"] = {
328891,
},
["Ambition bourgeonnante"] = {
328902,
},
["Miroitement envieux"] = {
328906,
},
["Jeter"] = {
465406,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Vices orgueilleux"] = {
329012,
},
["Toiles d’araignée ultra collantes"] = {
329023,
},
["Résistance au Sacré limitée"] = {
329028,
},
["Plume somptueuse"] = {
329049,
},
["Patte de lapin ténébreux"] = {
329058,
},
["Éventration d’hydre"] = {
329074,
},
["Accélérateur hydrodynamique"] = {
329169,
},
["Bébêtes !"] = {
329177,
},
["Miroir déformé"] = {
335253,
},
["Musique du Bastion"] = {
329289,
344873,
344912,
},
["Chevalière des rois tourmentés"] = {
335266,
},
["Suite de Sombrelune : Voracité"] = {
329446,
},
["Bague en bois-dormant"] = {
329490,
},
["Pousse putréronce"] = {
329536,
},
["Lancer le fragment"] = {
329582,
},
["Bol de bretzels de la fête des Brasseurs"] = {
329585,
},
["Bretzel de la fête des Brasseurs"] = {
329593,
},
["Combiner les granules"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Cor de bataille de Draka"] = {
329690,
350532,
},
["Brouilleur gravimétrique"] = {
330744,
},
["Chœur cramoisi"] = {
344806,
},
["Liquide caustique"] = {
329756,
},
["Chaînes de dévastation"] = {
336735,
},
["Courage exemplaire"] = {
329778,
},
["Pierre de secousse tellurique"] = {
336739,
},
["Totem d’emprise de l’ombre"] = {
329878,
331523,
},
["Glimr"] = {
329900,
},
["+20 à l’ingénierie d’Ombreterre"] = {
329998,
},
["Ocarina de mandebrume"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Changelin délié"] = {
330080,
330733,
330734,
330747,
330765,
},
["Œil gauche"] = {
330127,
},
["Œil droit"] = {
330128,
},
["Gâteau de riz lunaire"] = {
330129,
},
["Appareil quantique insondable"] = {
330323,
348098,
},
["Placer l’égaliseur d’anima"] = {
330548,
},
["Masque du dieu de la mort"] = {
330596,
},
["Oriflotteur"] = {
330634,
},
["Ensemble : armure de l’aspirant menaçant en étoffe"] = {
330794,
330798,
},
["Ensemble : armure de l’aspirant menaçant en cuir"] = {
330801,
330802,
},
["Ensemble : cotte de mailles de l’aspirant menaçant"] = {
330803,
330805,
},
["Ensemble : armure de plaques de l’aspirant menaçant"] = {
330806,
330807,
},
["Ensemble : armure de plaques de l’aspirant sinistre"] = {
330823,
330824,
},
["Ensemble : cotte de mailles de l’aspirant sinistre"] = {
330825,
330826,
},
["Ensemble : armure de l’aspirant sinistre en cuir"] = {
330827,
330828,
},
["Ensemble : armure de l’aspirant sinistre en étoffe"] = {
330829,
330830,
},
["Ensemble : armure de plaques de l’aspirant notoire"] = {
330835,
330836,
},
["Ensemble : cotte de mailles de l’aspirant notoire"] = {
330837,
330838,
},
["Ensemble : armure de l’aspirant notoire en cuir"] = {
330839,
330840,
},
["Ensemble : armure de l’aspirant notoire en étoffe"] = {
330841,
330842,
},
["Activation de gardien d’âmes"] = {
330929,
},
["Ensemble : armure de plaques du gladiateur corrompu"] = {
330932,
},
["Ensemble : cotte de mailles du gladiateur corrompu"] = {
330933,
},
["Ensemble : armure du gladiateur corrompu en cuir"] = {
330934,
},
["Ensemble : armure du gladiateur corrompu en étoffe"] = {
330935,
},
["Champignon rebondissant"] = {
1268773,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Tempête-de-germes"] = {
331011,
},
["Racine explosive"] = {
331150,
},
["Braises de la forge des Âmes"] = {
336745,
},
["Traqueur de démon de pierre"] = {
331263,
},
["Réserve de l’ambassadeur"] = {
331354,
},
["P’tit Eddie"] = {
331427,
},
["Déguisement d’assemblage"] = {
331630,
},
["L’heure la plus sombre"] = {
337539,
},
["Mise au point des préparatifs"] = {
331580,
},
["Duelliste déterminé"] = {
331584,
},
["Sensations fortes"] = {
331586,
},
["Faim vorace"] = {
331624,
},
["Détruire le noyau forgé d’âmes"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Insigne des Faë nocturnes"] = {
331869,
},
["Souche résistante"] = {
334974,
},
["Amalgame de vice"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Potion de soins méditative"] = {
331974,
},
["Potion de mana méditative"] = {
331978,
},
["Blocage sacré"] = {
332121,
},
["Stèle du vice croulante"] = {
332134,
},
["Matériel des confins de l’Exil"] = {
332194,
},
["Peuromones"] = {
335177,
},
["Chaîne de gargon rouillée"] = {
332211,
},
["Crème hydratante pailletée"] = {
332214,
},
["Couic !"] = {
332235,
},
["Cerf runique sombrefeuille"] = {
332243,
},
["Cerf runique d’éveilleur"] = {
332244,
},
["Cerf runique des frimas"] = {
332245,
},
["Cerf runique sombrefeuille enchanté"] = {
332246,
},
["Cerf runique d’éveilleur enchanté"] = {
332247,
},
["Cerf runique des frimas enchanté"] = {
332248,
},
["Coureur halo-de-brume"] = {
332252,
},
["Phalarden bruissenuit"] = {
332256,
},
["Planeur marcheciel"] = {
332308,
},
["Mangeur d’âmes du gladiateur impénitent"] = {
332400,
},
["Tauralus dressé au combat"] = {
332455,
},
["Tauralus peste-putride"] = {
332456,
},
["Tauralus sabot-d’os"] = {
332457,
},
["Tauralus élu"] = {
332460,
},
["Tauralus cuirassé dressé au combat"] = {
332462,
},
["Tauralus peste-putride cuirassé"] = {
332464,
},
["Tauralus sabot-d’os cuirassé"] = {
332466,
},
["Tauralus élu cuirassé"] = {
332467,
},
["Défenses-de-sang cloquéchine"] = {
332478,
},
["Tripépine"] = {
332480,
},
["Céphalochère de l’Ostéoclaste"] = {
332482,
},
["Défenses-de-sang macabre"] = {
332484,
},
["Appel à l’action de Bron"] = {
333950,
},
["Stèles du vice"] = {
332563,
},
["Harmonie arcanique"] = {
332769,
},
["Grand nettoyage"] = {
332770,
},
["Aile de l’effroi horrible"] = {
332882,
},
["Hurleuse des remparts"] = {
332903,
},
["Aile de l’effroi du moissonneur"] = {
332904,
},
["Volant du marais des Affres"] = {
332905,
},
["Gargon de l’inquisition"] = {
332923,
},
["Gargon de Tombe-Vice"] = {
332927,
},
["Siphon tempétueux"] = {
332928,
},
["Gargon des cryptes"] = {
332932,
},
["Gargon de bataille de Désir"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gargon de bataille en pierre tombale"] = {
333021,
},
["Gargon de bataille Silessa"] = {
333023,
},
["Goinfre loyal"] = {
333027,
},
["Incantation enfiévrée"] = {
333030,
},
["Explosion perpétuelle confinée"] = {
356259,
364938,
},
["Tempête-de-feu"] = {
333097,
},
["Aube et crépuscule"] = {
337746,
},
["Charme de robustesse"] = {
337260,
},
["Rage sans fin"] = {
355297,
},
["Apprentissage de plan"] = {
335623,
},
["Bénédiction du roi-soleil"] = {
333313,
},
["Graines de croissance luxuriante"] = {
356218,
},
["Conduction élémentaire"] = {
356250,
364734,
},
["Déguisement de la maison Irebrande"] = {
333367,
},
["Poussière ombreuse revigorante"] = {
340080,
},
["Jouette"] = {
333570,
},
["Déguisement de possédé"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Suite de Sombrelune : Quiétude"] = {
333721,
},
["Toile de quiétude"] = {
333734,
},
["Jeune araignée empourprée"] = {
333794,
},
["Ragelin"] = {
333795,
},
["Rejeton de Lumière lié"] = {
333796,
},
["Tome animé"] = {
333797,
},
["Tourbelin primordial"] = {
333799,
},
["Âme affligée"] = {
333800,
1306913,
},
["Émotion brute"] = {
333802,
},
["Démon de pierre pris au piège"] = {
333803,
},
["Messager de la cour"] = {
333804,
},
["Dal"] = {
333819,
},
["Jeune aile de l’effroi cramoisi"] = {
333865,
},
["Jeune aile de l’effroi violet"] = {
333868,
},
["Suite de Sombrelune : Putrescence"] = {
333885,
},
["Chant funeste"] = {
334080,
},
["Puissance (JcJ) 9.0"] = {
334108,
},
["Pataugeuse paisible"] = {
334138,
},
["Héron aile-nacrée"] = {
334139,
},
["Animacarus dévorant"] = {
334141,
},
["Traqueur gorm"] = {
334142,
},
["Piqueur gorm"] = {
334143,
},
["Piqueracine gorm"] = {
334144,
},
["Crassouille"] = {
334145,
},
["Bloubeur, dans le rôle de G’huun"] = {
334146,
},
["Fouisseur affamé"] = {
334149,
},
["Vent-des-saules"] = {
334150,
},
["Poulain onirique étoilé"] = {
334151,
},
["Phaluisant duveteux"] = {
334153,
},
["Sporillon poudreux"] = {
334154,
},
["Brasillaile ambrée"] = {
334155,
},
["Floufa"] = {
334156,
},
["Petit plume-des-nuées"] = {
334157,
},
["Hurleur du val enjoué"] = {
334158,
},
["Rocky"] = {
334159,
},
["Confectionner un capturêve faë"] = {
334176,
},
["Ichor cristallisé"] = {
334271,
},
["Fane-lumière"] = {
334292,
},
["Siphonage d’âme"] = {
334295,
},
["Métamorphose imparfaite"] = {
334307,
},
["Affliction sordide"] = {
334311,
},
["Scrogneugneu"] = {
334340,
},
["Assuré"] = {
334341,
},
["Prouesses martiales limitées"] = {
334343,
},
["Prouesses martiales étendues"] = {
334345,
},
["Lecture du journal"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Cocon à graine sauvage"] = {
334352,
},
["Mâche-prairie gueule-épine"] = {
334364,
},
["Gueule-d’acide blafard"] = {
334365,
},
["Rôdeur mantelume sauvage"] = {
334366,
},
["Phalynx de loyauté"] = {
334382,
},
["Phalynx d’humilité"] = {
334386,
},
["Phalynx de courage"] = {
334391,
},
["Rassembler les outils"] = {
334397,
},
["Phalynx de pureté"] = {
334398,
},
["Phalynx éternel de pureté"] = {
334403,
},
["Phalynx éternel de courage"] = {
334406,
},
["Noble maintien"] = {
334407,
},
["Phalynx éternel de loyauté"] = {
334408,
},
["Phalynx éternel d’humilité"] = {
334409,
},
["Bougie rouge-caboche"] = {
334413,
},
["Barrière du gardien"] = {
334428,
},
["Barrière de sentinelle"] = {
334431,
},
["Esquille d’âme"] = {
334432,
},
["Volion vent-d’argent"] = {
334433,
},
["Potion de force inhabituelle"] = {
334436,
},
["Pierre d’âme « empruntée »"] = {
334438,
},
["Résidu d’anima"] = {
334443,
},
["Baume du marais des Affres"] = {
334448,
},
["Hurlement déchaîné"] = {
334452,
},
["Réparation de fortune"] = {
334453,
},
["Braises de poche"] = {
334458,
},
["Marche-mort Restauration"] = {
334482,
},
["Chapeau de fête rose"] = {
334499,
},
["Puissance de Bryndaor"] = {
334501,
},
["Lien du veneur"] = {
344384,
344400,
},
["Organe phtisique visqueux"] = {
334512,
},
["Arme runique cramoisie"] = {
334525,
},
["Masque festif faë"] = {
334537,
},
["Couronne du vertueux"] = {
334548,
},
["Domination de Fielsang"] = {
334580,
},
["Faveur de Koltira"] = {
334583,
},
["Nuage de cendres"] = {
334647,
},
["Cendres occultantes"] = {
334667,
},
["Lancer de piège traqueur d’âmes"] = {
334670,
},
["Chroniques cycloniques"] = {
334680,
},
["Poigne de l’éternité"] = {
334724,
},
["Tome de pouvoir"] = {
334768,
386859,
},
["Cohésion de l’aile"] = {
334776,
},
["Plume-des-nuées doré"] = {
334789,
},
["Invocation d’un terogriffe d’argent"] = {
334793,
},
["Sable"] = {
334796,
},
["Jeune brillécaille"] = {
334798,
},
["Présence inspiraile"] = {
334802,
},
["Fibre enrichie"] = {
334833,
},
["Traînard réanimé"] = {
334836,
},
["Entraînement de gargon"] = {
334850,
},
["Boue caustique"] = {
334863,
},
["Boue collante"] = {
347411,
},
["Appel de guerre"] = {
334885,
},
["Monstruosité frénétique"] = {
334888,
},
["Certitude de la mort"] = {
334898,
},
["Colère débordante"] = {
334935,
},
["Flammes du courage"] = {
334962,
},
["Invocation d’une libellume bleue"] = {
334982,
},
["Invocation d’un wyrm d’éther bleu"] = {
334985,
},
["Libellume serviable"] = {
334987,
},
["Invocation d’une libellume rose"] = {
334989,
},
["Invocation d’une tortue-dragon bistre"] = {
334991,
},
["Invocation d’une tortue carapargent"] = {
335050,
},
["Renardeau patte-d’or"] = {
335053,
},
["Opalin"] = {
335056,
},
["Invocation d’un vulpin orange"] = {
335060,
},
["Invocation d’un vulpin roux"] = {
335062,
},
["Pataugeur doré"] = {
335076,
},
["Invocation d’une grue argentée"] = {
335080,
},
["Pataugeur dévoré"] = {
335083,
},
["Indigo"] = {
335085,
},
["Poulain céleste fougueux"] = {
335087,
},
["Goinfre influençable"] = {
335102,
},
["À table"] = {
335105,
},
["Bondisseur"] = {
335214,
},
["Crochet d’attelage"] = {
335216,
},
["Sire-Tonnerre"] = {
335229,
},
["Le mur"] = {
335239,
},
["Seigneur de bataille"] = {
335274,
},
["Collecteur de la dîme"] = {
335276,
},
["Lyre des Âges"] = {
335437,
},
["Exploiteur"] = {
335451,
},
["Frappe persistante"] = {
335458,
},
["Tête de chauve-souris"] = {
335484,
},
["Cadence de Fujieda"] = {
335555,
},
["Sac de munitions"] = {
356264,
364741,
},
["Bourdon de clarté"] = {
356503,
},
["Charme d’empressement"] = {
338127,
1239929,
},
["Volonté du berserker"] = {
335594,
},
["Charme de persévérance"] = {
338075,
},
["Charme de discorde"] = {
338130,
},
["Charme d’amélioration 5"] = {
335624,
},
["Charme de focalisation"] = {
335845,
},
["Parchemin de téléportation : Théâtre de la Souffrance"] = {
335671,
},
["Bras d’Oonar"] = {
335698,
},
["Cachet de souvenirs obsédants"] = {
335700,
},
["Convergence harmonique"] = {
335714,
},
["Défense-d’os corpulent"] = {
335753,
},
["Défense-d’os pernicieux"] = {
335755,
},
["Réverbération sismique"] = {
335758,
},
["Tisseuse lumineuse"] = {
335762,
},
["Jeune tisse-os"] = {
335764,
},
["Crache-venin insaisissable"] = {
335765,
},
["Recherche de Darion"] = {
335785,
},
["Fléau-de-chagrin"] = {
335840,
},
["Charme d’amélioration 7"] = {
335852,
},
["Huile de force éthérée"] = {
335861,
},
["Détruire la stèle du vice"] = {
335862,
},
["Harmonie terrestre"] = {
335886,
},
["Noyau de marée primordiale"] = {
335889,
},
["Totem des marées du marcheur des esprits"] = {
335891,
},
["Focalisation naturelle de Jonat"] = {
335893,
},
["Catalyseurs de lave primordiale"] = {
335895,
},
["Os de loup de féticheur"] = {
335897,
},
["Héritage de la sorcière du givre"] = {
335899,
},
["Pogne"] = {
335962,
},
["Pustule bouillonnante"] = {
335966,
},
["Melvin le Timide"] = {
335969,
},
["Larve de pou de peste"] = {
335972,
},
["Larve de pou de cadavre"] = {
335974,
},
["Larve goulue"] = {
335977,
},
["Échine tortillante"] = {
335979,
},
["Échine"] = {
335980,
},
["Le pénitent"] = {
336011,
},
["Micromancien"] = {
336020,
},
["Oléolat invertébré"] = {
336021,
},
["Palpe-vase"] = {
336022,
},
["Ergot"] = {
336024,
},
["Mu’dud"] = {
336030,
},
["Bourdonneur aile-fétide"] = {
336031,
},
["Croc-de-Moelle"] = {
336036,
},
["Aile-écorchée malhabile"] = {
336038,
},
["Aile-écorchée repoussante"] = {
336039,
},
["Carneroc suture-os"] = {
336041,
},
["Rocmort massif"] = {
336042,
},
["Pesteroc prédateur"] = {
336045,
},
["Compétences de survie"] = {
336055,
},
["Résurgence de lave du parlevent"] = {
336063,
},
["Coursenuit intrépide"] = {
336064,
},
["Nuage réfléchissant"] = {
336069,
},
["Prisme d’Ombreflamme"] = {
336143,
},
["Transporteur rapide"] = {
336159,
},
["Robes de collaborateur"] = {
336178,
},
["Forme de duelliste"] = {
336219,
},
["Commérages"] = {
336238,
},
["Ombre apaisante"] = {
336239,
},
["Fin palais"] = {
336243,
},
["Éjection de gelée"] = {
336253,
},
["Concentration éclair"] = {
336266,
},
["Jeune araignée sanguivore"] = {
336311,
},
["Appareil harmonieux"] = {
336314,
},
["Dépôt d’anima"] = {
336327,
336456,
345706,
347555,
},
["Ombres cautérisantes"] = {
336370,
},
["Résistance critique"] = {
336371,
},
["Bouclier de Lumière palpitante"] = {
336465,
},
["Voûte céleste"] = {
336470,
},
["Bougie sanctifiée"] = {
443688,
},
["Reflet cristallin"] = {
336507,
},
["Avantage : miroir de courtoisie"] = {
336527,
},
["Avantage : mannequins d’entraînement"] = {
336528,
},
["Avantage : avantage 18"] = {
336529,
},
["Avantage : avantage 19"] = {
336530,
},
["Avantage : Gliss"] = {
336531,
},
["Avantage : avantage 21"] = {
336532,
},
["Visions de sire Denathrius"] = {
336533,
},
["Avantage : chapeau de fête du héraut des festivités"] = {
336534,
},
["Avantage : avantage 24"] = {
336535,
},
["Avantage : avantage 25"] = {
336536,
},
["Avantage : avantage 26"] = {
336537,
},
["Avantage : avantage 27"] = {
336538,
},
["Avantage : avantage 28"] = {
336539,
},
["Avantage : avantage 29"] = {
336540,
},
["Avantage : avantage 30"] = {
336541,
},
["Éclaté fanebosquet"] = {
336586,
},
["Fronde d’éveilleur"] = {
336588,
},
["Veille de garde de la reine"] = {
336592,
},
["Racine tamisâme"] = {
336606,
},
["Équilibre élémentaire"] = {
336730,
},
["Fin enflammée du Brise-ciel"] = {
336734,
},
["Éléments profondément enracinés"] = {
336738,
},
["Réminiscence ancestrale"] = {
336741,
},
["Appareil de trappeur de Nesingwary"] = {
336743,
},
["Lance sauvage"] = {
424213,
},
["Clé du nécrorateur"] = {
336784,
},
["Ordre funeste"] = {
336819,
},
["Morsure de cobra d’attise-flammes"] = {
336822,
},
["Feu du combat"] = {
336841,
346746,
},
["Crocs transperçants de traqueur de rylak"] = {
336844,
},
["Concentration totale de Serre-d’Aigle"] = {
336849,
},
["Noyau palpitant d’abomination"] = {
336865,
},
["Focalisation de braise"] = {
336866,
},
["Supercherie du traqueur de serpent"] = {
336870,
},
["Secrets de la veille continuelle"] = {
336878,
},
["Prêtresse des Jumeaux du soleil"] = {
336897,
},
["Frappes déconcertantes du traqueur de rylak"] = {
336901,
},
["Injecteurs de poison latent"] = {
336902,
},
["Fragments d’os du Boucher"] = {
336907,
},
["Bâtiment : bassin à purotins"] = {
336912,
},
["Bâtiment : corps de garde"] = {
336913,
347294,
},
["Personnel : décorateurs purotins"] = {
336914,
},
["Personnel : équipe technique"] = {
336916,
},
["Personnel : ambassadeur"] = {
336918,
336937,
339146,
339147,
},
["Personnel : serveurs"] = {
336925,
},
["Personnels : videurs"] = {
336932,
},
["Avantage : hôtes d’accueil"] = {
336980,
},
["Avantage : hors-d’œuvre"] = {
336981,
},
["Avantage : dégustation d’anima"] = {
336982,
},
["Avantage : sièges confortables"] = {
336983,
},
["Amélioration : liste d’invités"] = {
336986,
336987,
336988,
},
["Vicecœur"] = {
337031,
},
["Gain de savoir"] = {
337039,
},
["Relique de synergie démoniaque"] = {
337057,
},
["Décret : bienveillance de Mikanikos"] = {
337086,
},
["Décret : estime de Mikanikos"] = {
337088,
},
["Décret : faveur de Mikanikos"] = {
337089,
},
["Décret : bienveillance de Baie-de-Lune"] = {
337103,
},
["Décret : estime de Baie-de-Lune"] = {
337104,
},
["Décret : faveur de Baie-de-Lune"] = {
337105,
},
["Agonie perpétuelle d’Azj’Aqir"] = {
337106,
},
["Courroux maléfique"] = {
337122,
},
["Potentiel implosif"] = {
337135,
},
["Appel effroyable de l’inquisiteur sinistre"] = {
337141,
},
["Forces du cauchemar cornu"] = {
337146,
},
["Décret : bienveillance de la comtesse"] = {
337151,
},
["Décret : estime de la comtesse"] = {
337152,
},
["Décret : faveur de la comtesse"] = {
337153,
},
["Noyau ardent de l’araignée torve"] = {
337159,
},
["Braises des Azj’Aqir"] = {
337166,
},
["Folie des Azj’Aqir"] = {
337169,
},
["Murmure de Yu’lon"] = {
337225,
},
["Tempête du Porteur de Lumière"] = {
337257,
},
["Braises de la grande tenue diabolique"] = {
337272,
},
["Dernier baril de Brune d’Orage"] = {
337288,
},
["Déversement puissant"] = {
337290,
},
["Condensateur du dernier empereur"] = {
337292,
},
["Délice de l’invocateur"] = {
337298,
},
["Surplus de protéine gorm"] = {
337317,
},
["Assiette de quiche aux gorms"] = {
337319,
},
["Tactiques de maître"] = {
337322,
337323,
337324,
},
["Fluorescence"] = {
337327,
},
["Gelée irradiée"] = {
337328,
},
["Gelée hyper réactive"] = {
337329,
},
["Paume céleste de Keefer"] = {
337334,
},
["Focalisateur nébuleux"] = {
337343,
},
["Larme matinale"] = {
337473,
},
["X’anshi, retour de l’archevêque Benedictus"] = {
337477,
},
["Tenue de combat de Xuen"] = {
337481,
},
["Embrasement de jade"] = {
337483,
},
["Hymne orophéen"] = {
337486,
},
["Angoisse collective"] = {
337504,
},
["Lanterne semperardente"] = {
435473,
},
["Renforcement de demi-géant"] = {
337532,
},
["Faveur de Regard-noir"] = {
337534,
},
["Fortification de gangreflamme"] = {
337545,
},
["Âme flamboyante"] = {
337547,
},
["Puissance de Shaohao"] = {
337570,
},
["Parangon fou"] = {
337594,
},
["Dévotion d’Uther"] = {
337600,
},
["Impulsion de l’avant-garde"] = {
337638,
},
["Jugement du magistrat"] = {
337681,
},
["Noyau gangrené erratique"] = {
337685,
},
["Contrat de majordome"] = {
337694,
},
["Soufre enflammé"] = {
345154,
},
["Charme de célérité"] = {
337766,
},
["Inflorescence du Puits de soleil"] = {
337777,
},
["Brisombre, le lever de soleil"] = {
337812,
},
["Sigil gravé du vengeur sacré"] = {
337831,
},
["Lier la clé mythique au donjon Sillage nécrotique"] = {
337836,
},
["Sanctuaire du protecteur ardent"] = {
337838,
},
["Lier la clé mythique au donjon Malepeste"] = {
337839,
},
["Lier la clé mythique au donjon Brumes de Tirna Scithe"] = {
337840,
},
["Lier la clé mythique au donjon Salles de l’Expiation"] = {
337841,
},
["Lier la clé mythique au donjon Flèches de l’Ascension"] = {
337843,
},
["Lier la clé mythique au donjon Théâtre de la Souffrance"] = {
337844,
},
["Lier la clé mythique au donjon L’Autre côté"] = {
337845,
},
["Lier la clé mythique au donjon Profondeurs Sanguines"] = {
337846,
},
["Rempart de la fureur vertueuse"] = {
337847,
},
["Règne des rois éternels"] = {
337850,
},
["Massacrance"] = {
337921,
},
["Passions calcinées"] = {
338138,
},
["Force du sang"] = {
338385,
},
["Service de régisseur : transfert de composants"] = {
338386,
},
["Miroir de courtoisie"] = {
338414,
338585,
},
["Rafraîchissement de l’âme"] = {
338447,
358523,
},
["Écho d’Eonar"] = {
338477,
},
["Brasier en bouteille de Brillétincelle"] = {
338502,
},
["Relation symbiotique"] = {
338506,
338507,
},
["Illusion : Colère du vice"] = {
338542,
},
["Illusion : Tranchant du vice"] = {
338554,
},
["Serment de l’ancien druide"] = {
338608,
},
["Cycle de la vie et la mort"] = {
338657,
},
["Breuvage de concentration intense"] = {
338658,
},
["Vision claire d’Oneth"] = {
338661,
},
["Pulsar arcanique primordial"] = {
338668,
},
["Lettre informative, maître des festivités"] = {
338674,
},
["Kaja’Esprit !"] = {
338715,
},
["Une petite touche pétillante"] = {
338736,
},
["Promotion du groupe local"] = {
338740,
},
["Sacrifice de vitalité"] = {
338743,
},
["Cape d’âme d’assassin"] = {
338784,
},
["Infusion verdoyante"] = {
338829,
},
["Leçon du Titan noir"] = {
338831,
},
["Vision de croissance sans fin"] = {
338832,
},
["Créer un appel de la domination"] = {
339047,
},
["Souvenir de la fureur d’Ursoc"] = {
339056,
},
["Troisième œil du Geôlier"] = {
339058,
},
["Étreinte imprégnée de loofa"] = {
339060,
},
["Héritage du dormeur"] = {
339062,
},
["Volonté de l’ordre naturel"] = {
339063,
},
["Appétit du prédateur dominant"] = {
339139,
},
["Œil de symétrie effroyable"] = {
339141,
},
["Bibelot œil-de-chat"] = {
339144,
},
["Flacon de vile résistance"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Ronces de froidure éternelle"] = {
339303,
},
["Sagacité de Norgannon"] = {
339340,
},
["Murmures dans les ténèbres"] = {
339343,
},
["Jugement de l’Arbitre"] = {
339344,
},
["Proclamation de Sephuz"] = {
339348,
},
["Appât fantasmatique stable"] = {
339351,
},
["Appeler Sabrina"] = {
339451,
},
["Vicéquin Blanchette"] = {
339588,
},
["Jeune aile de l’effroi peau-de-pierre"] = {
339590,
},
["Plume égarée"] = {
339593,
},
["Gobeur arboricole"] = {
339632,
},
["Le Comte"] = {
339668,
},
["Hurleuse de Tombe-Vice"] = {
339670,
},
["Vamp"] = {
339671,
},
["Rokaï"] = {
339674,
},
["Lente de sang"] = {
339677,
},
["Lumière scintillante"] = {
339700,
},
["Lanterne étoilée"] = {
339723,
},
["Guérison de la Rêveuse"] = {
339735,
},
["Équilibre de toutes choses"] = {
339942,
},
["Lieur de rêve usé"] = {
339949,
},
["Friandise pour volion"] = {
339950,
},
["Destrier antrelige"] = {
339956,
},
["Main d’Hrestimorak"] = {
339957,
},
["Rugissement dominant"] = {
339960,
},
["P’tit Yeul"] = {
339976,
},
["Lecteur assidu"] = {
339979,
},
["Émile Feuille"] = {
339981,
},
["Groutte"] = {
339982,
},
["Bulbizarb"] = {
339983,
},
["Bondisseur lumirune"] = {
339997,
},
["Bondisseur des brumes"] = {
339998,
},
["Amasseur de Lumefronde"] = {
339999,
},
["Monsieur Réginald"] = {
340002,
},
["Cryptogramme de dissimulation"] = {
340046,
},
["Bague de rage"] = {
340053,
},
["Aperçu éphémère de Lycara"] = {
340059,
},
["Marche-mort touché par le vice"] = {
340068,
},
["Marque du maître assassin"] = {
340076,
},
["Plume de dragon vigoureuse"] = {
340077,
},
["Minuscule lame toxique"] = {
340078,
},
["Essence de croc-de-sang"] = {
340079,
},
["Brigand audacieux"] = {
340081,
},
["Lame-du-destin"] = {
340082,
},
["Insigne des Zoldyck"] = {
340083,
},
["Écusson de Marchesoir"] = {
340084,
},
["Osier de Vertepeau"] = {
340085,
},
["Charme fourbe"] = {
340086,
},
["Tromblon caché"] = {
340088,
},
["Irrévocabilité"] = {
340089,
},
["Fragment d’âme d’Akaari"] = {
340090,
},
["Les putrides"] = {
340091,
},
["Le Nécronom-i-miam"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Trousse de réparation de ceinture"] = {
340145,
344041,
},
["Ailes kyrianes régurgitées"] = {
340153,
},
["Blessure mortifère"] = {
340190,
},
["Crépitation de l’Antre"] = {
340197,
},
["Pierre de foyer de Nécro-seigneur"] = {
340200,
},
["Marmite de la tourbière"] = {
340241,
},
["Récitation rapide"] = {
340276,
},
["Cryptogramme d’atténuation"] = {
340284,
},
["Appeler Phil Defer"] = {
340340,
},
["Appeler Cure-Dents"] = {
340465,
},
["Fauche-corne ombreux"] = {
340503,
},
["Bâton de tourmenteur"] = {
340554,
},
["Flamb"] = {
340710,
},
["Un petit coup de main"] = {
340714,
},
["Carpien"] = {
340717,
},
["Cancremort de la tour"] = {
340721,
},
["Cancremort sifflant"] = {
340722,
},
["Coupeuse"] = {
340723,
},
["Cape de la mort"] = {
340766,
},
["Parchemin de téléportation de Chromie"] = {
341154,
341259,
},
["Tome de lien d’os simplifié"] = {
340825,
},
["Bien éduquer son serpent"] = {
340826,
},
["Appeler Guillotine"] = {
340839,
},
["Appeler Naxx"] = {
340841,
},
["Grappin stygique"] = {
340845,
},
["Illusion : Faveur de l’Hallali"] = {
340881,
},
["Appeler le Ballonné"] = {
340882,
},
["Invocation des défunts"] = {
340883,
},
["Rat de l’Antre incendiaire"] = {
341081,
},
["Stabilisateur de flot d’anima"] = {
341097,
},
["Magma stygique"] = {
341155,
},
["Grimoire abandonné"] = {
341169,
},
["Déguisement d’acolyte"] = {
341175,
},
["Appeler le Professeur"] = {
341181,
},
["Arbalète antrelige"] = {
341220,
},
["Nidore ocularis"] = {
341228,
},
["Incantation tissombre"] = {
341267,
},
["Illusion : Esprit immortel"] = {
341276,
},
["Cryptogramme d’Oublion"] = {
341286,
},
["Rampante de l’Antre"] = {
341289,
},
["Mâchouilleur cendreux"] = {
341292,
},
["Rat de l’Antre frénétique"] = {
341293,
},
["Traqueur de l’Antre"] = {
341295,
},
["Rôdeur de Tourment"] = {
341298,
},
["Grignoteur lavande"] = {
341301,
},
["Volonté de Rémornia"] = {
341302,
},
["Lame d’ensorceleur"] = {
341420,
},
["Âmes jumelées"] = {
341423,
},
["Mantelet de ritualiste"] = {
341424,
},
["Teinture améthystine"] = {
341428,
},
["Cancremort immortel"] = {
341493,
},
["Rat de l’Antre putréfié"] = {
341494,
},
["Tranche-griffe"] = {
341495,
},
["Ensemble : Autorité suturée de Maldraxxus"] = {
341496,
},
["Traque-mort"] = {
341497,
},
["Ensemble : Empressement suturé de Maldraxxus"] = {
341499,
},
["Ensemble : Fourberie suturée de Maldraxxus"] = {
341501,
},
["Ensemble : Logique suturée de Maldraxxus"] = {
341503,
},
["Une paire reconstituée"] = {
341505,
341506,
341507,
341508,
},
["Plumot"] = {
341515,
},
["Tremblote"] = {
341516,
},
["Gormelin gueule-épine"] = {
341519,
},
["Illusion : Résolution inexorable"] = {
341598,
},
["Parasol de la comtesse"] = {
341624,
},
["Limon iridescent"] = {
341635,
},
["Vicéquin de la cour"] = {
341639,
},
["Page 76 du Nécronom-i-miam"] = {
341641,
},
["Imprégner une graine"] = {
341670,
},
["Phylactère miniaturisé"] = {
341674,
},
["Parasol noir élégant"] = {
341678,
},
["Parasol violet abîmé"] = {
341682,
},
["Tête à lancer"] = {
341698,
},
["Rage du champion gelé"] = {
341724,
},
["Sombredogue suture-de-guerre"] = {
341766,
},
["Message ancien"] = {
341773,
},
["Sombre-crin haut-vent"] = {
341776,
},
["Contemplation mesurée"] = {
341804,
},
["Polaris"] = {
341821,
},
["Geist putride"] = {
341825,
},
["Illusion : Âme transcendante"] = {
341842,
},
["Illusion : Âme sauvage"] = {
341849,
},
["Encre cendreuse"] = {
341908,
},
["Pigment muqueux"] = {
341909,
},
["Scie à os dentelée"] = {
341911,
},
["Masque de médecin de peste"] = {
341912,
},
["Lunette espioculaire"] = {
342032,
},
["Restitution de souvenir"] = {
342040,
367716,
},
["Stèle du vice venthyr"] = {
342122,
},
["Montrer l’exemple"] = {
342156,
},
["Gluon de gorm particulièrement poisseux"] = {
342216,
},
["Lancer de nectar"] = {
342279,
},
["Extraction des stygies"] = {
342285,
347666,
347667,
347669,
},
["Intuition éternelle"] = {
342316,
},
["Crin-de-Ciel transcendé"] = {
342335,
},
["En quête de champis"] = {
342337,
},
["Stratagème de Talbadar"] = {
342415,
},
["Sac d’ingénierie"] = {
454801,
},
["Éclaboussure de vent chargé d’anima"] = {
342427,
},
["Granule de soleil rémanent"] = {
342432,
342433,
},
["Atténuateur stygien"] = {
342478,
},
["Maître des plats Ragou"] = {
342487,
},
["Rafraîchissements empyréens"] = {
342520,
},
["Catalyseur fluctuant"] = {
342634,
},
["Phalarden ambré"] = {
342666,
},
["Bruissaile éclatante"] = {
342667,
},
["Chasseur aile-du-désert"] = {
342668,
},
["Cervidé régalien pâle"] = {
342671,
},
["Virevolteuse vespoïdée"] = {
342678,
},
["Aurélidé stellaire des profondeurs"] = {
342680,
},
["Ajouter l’affixe Inspirant à la clé mythique"] = {
342699,
343702,
},
["Coercition stygique"] = {
342725,
},
["Tribut du margrave Krexus"] = {
342785,
},
["Figurine d’Ombreterre : grand maître Vole"] = {
342791,
},
["Meilleur ami de l’assemblage"] = {
342811,
},
["Matrice de possibilités"] = {
342815,
},
["Déplacement sans entraves"] = {
342890,
},
["Fusée d’alerte"] = {
342909,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Marque d’artisan III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Force du feu"] = {
343191,
},
["Fuir la réalité"] = {
343250,
},
["Rédaction de lettre"] = {
343305,
},
["Cage d’anima débordante"] = {
343385,
343387,
},
["Déchirement d’anima"] = {
343393,
343397,
},
["Cœur de gargouille"] = {
343399,
343401,
},
["Service à thé en vicevyr"] = {
343403,
},
["Déchaînement de la tempête d’os"] = {
343411,
},
["Graine faiblement luminescente"] = {
343441,
},
["Aquilon chevronné"] = {
343550,
},
["Eau bénite soigneusement mise en bouteille"] = {
343562,
},
["La confirmation"] = {
343563,
},
["Récupération d’eau pure"] = {
343579,
},
["Ajouter l’affixe Tourbillonnant à la clé mythique"] = {
343700,
},
["Ajouter l’affixe Malveillant à la clé mythique"] = {
343701,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Meilleur ami de Tête-de-Caillasse"] = {
343719,
},
["Invitation : Choufa"] = {
343780,
},
["Invitation : grand maître Vole"] = {
343781,
},
["Anima de vie focalisé"] = {
343816,
},
["Charme de l’hiver éternel"] = {
343817,
},
["Gelée fétide"] = {
343827,
},
["Lien de stèle du vice"] = {
343960,
},
["Lien val’kyr"] = {
343963,
},
["Pointe gloutonne"] = {
344063,
},
["Retour synaptique"] = {
344117,
},
["Grigri de contrefaçon"] = {
344177,
},
["Infusion phtisique"] = {
344221,
},
["Chien de guerre lié par le combat"] = {
344228,
},
["Millésime sanguin"] = {
344231,
},
["Miroir lié au mana"] = {
344243,
344245,
},
["Potion de rapidité de la psychopompe"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glyphe du caméléon rapide"] = {
344335,
},
["Caméléon rapide"] = {
344337,
},
["Glyphe du caméléon aquatique"] = {
344340,
},
["Caméléon aquatique"] = {
344339,
},
["Glyphe du caméléon aérien"] = {
344341,
},
["Caméléon aérien"] = {
344343,
},
["Cœur de rechange"] = {
344508,
},
["Cerveau de rechange"] = {
344509,
},
["Œil de rechange"] = {
344511,
},
["Pied de rechange"] = {
344512,
},
["Estomac de rechange"] = {
344513,
},
["Ensemble : écorce de guerre des frimas"] = {
344518,
},
["Ensemble : semblance des frimas"] = {
344519,
},
["Ensemble : grande tenue des frimas"] = {
344520,
},
["Ensemble : tenue de parade des frimas"] = {
344521,
},
["Ensemble : écorce de guerre de conservateur"] = {
344522,
},
["Ensemble : semblance de conservateur"] = {
344523,
},
["Ensemble : grande tenue de conservateur"] = {
344524,
},
["Ensemble : tenue de parade de conservateur"] = {
344525,
},
["Arsenal : armes des frimas"] = {
344526,
},
["Polyèdre polymorphique"] = {
344531,
},
["Nécroraie bulbeuse"] = {
344574,
},
["Nécroraie pestilentielle"] = {
344575,
},
["Nécroraie infestée"] = {
344576,
},
["Molosse d’ombre lié"] = {
344577,
},
["Rôdeurs des couloirs"] = {
344578,
},
["Brouette de course"] = {
344646,
},
["Goinfre vorace"] = {
344659,
},
["Légionnaire de pierre"] = {
344686,
},
["Réceptacle brûle-effroi"] = {
349857,
},
["Dragonnet du Néant touché par la lune"] = {
344755,
},
["Arbitre de l’abject"] = {
344785,
},
["Acquisition de stèles du vice"] = {
344791,
},
["Plume d’archiviste"] = {
344792,
},
["Fournisseur de stèles du vice"] = {
344793,
},
["Heaume des dominés"] = {
344795,
},
["Fourberie angélique"] = {
344802,
},
["Cœur brisé d’Al’ar"] = {
344900,
},
["Aigrette fumante"] = {
344915,
344916,
},
["Prédateur en maraude"] = {
345019,
345113,
},
["Lancer de pièce"] = {
345053,
},
["Arsenal : armes des Maîtres des sutures"] = {
345098,
},
["Réanimateur spectrophasique jetable"] = {
345130,
},
["Tribut de Krexus"] = {
345256,
},
["Traversée vers le Troglobar"] = {
345294,
},
["Traversée vers la grotte Lointaine"] = {
345295,
},
["Traversée vers les bassins Forloin"] = {
345296,
},
["Traversée vers le Réconfort d’Arkélios"] = {
345297,
},
["Traversée vers la retraite Oubliée"] = {
345298,
},
["Traversée vers Basse-Sylve"] = {
345299,
345300,
345301,
},
["Glyphe d’assimilation"] = {
345319,
345500,
},
["Chaîne haineuse"] = {
345357,
},
["Illusion : Esprit fidèle"] = {
345392,
},
["Pierre de foyer kyriane"] = {
345393,
},
["Valse sanglante"] = {
345431,
345432,
},
["Flasque de putréfaction"] = {
345465,
},
["Réalité déliée"] = {
345482,
},
["Appareil de réalignement spatial"] = {
345487,
},
["Limon miscible à l’infini"] = {
345490,
},
["Accumulateur d’anima surchargé"] = {
345530,
},
["Émetteur de champ d’anima"] = {
345533,
},
["Toxine d’aile-écorchée"] = {
345545,
345547,
},
["Crochet à viande de rechange"] = {
345548,
},
["Phylactère chargé"] = {
345549,
},
["Phylactère bouillonnant"] = {
345551,
},
["Bouclier stygien"] = {
413760,
},
["Sacoche de serviteurs défectueux"] = {
345567,
},
["Voracité"] = {
345595,
},
["Fiole d’essence spectrale"] = {
345695,
},
["Viscères de haine amalgamée"] = {
345697,
},
["Faux spectrale"] = {
345739,
},
["Plumette régisseuse"] = {
345740,
},
["Plumette perdue"] = {
345741,
},
["Volion bondissant"] = {
345742,
},
["Jeune volion"] = {
345744,
},
["Foyer d’éternelle abondance"] = {
345745,
},
["Déploiement de brancard"] = {
345753,
},
["Sonder"] = {
345780,
},
["Ensemble : armure du gladiateur menaçant en étoffe"] = {
345794,
345796,
},
["Ensemble : armure du gladiateur menaçant en cuir"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Ensemble : cotte de mailles du gladiateur menaçant"] = {
345800,
345831,
},
["Rubis d’effusion d’âmes"] = {
345801,
},
["Codex sinistre"] = {
345877,
},
["Ensemble : armure de plaques du gladiateur menaçant"] = {
345833,
345835,
},
["Ensemble : armure de plaques du gladiateur sinistre"] = {
345836,
345838,
},
["Appel de régisseur"] = {
345837,
},
["Ensemble : cotte de mailles du gladiateur sinistre"] = {
345840,
345841,
},
["Ensemble : armure du gladiateur sinistre en cuir"] = {
345842,
345843,
},
["Ensemble : armure du gladiateur sinistre en étoffe"] = {
345844,
345845,
},
["Ensemble : armure de plaques du gladiateur notoire"] = {
345846,
345847,
},
["Ensemble : cotte de mailles du gladiateur notoire"] = {
345849,
345850,
},
["Ensemble : armure du gladiateur notoire en cuir"] = {
345851,
345852,
},
["Ensemble : armure du gladiateur notoire en étoffe"] = {
345853,
345854,
},
["Marque de pureté"] = {
345863,
},
["Verre de vin"] = {
1264653,
},
["Jouet préféré de Tremblote"] = {
345897,
},
["Articles de fête de Kevin"] = {
345899,
},
["Bourdon d’appel"] = {
345912,
},
["Fiole de gelée régénérante"] = {
345939,
},
["Arsenal : cache d’armes du doute"] = {
345956,
},
["Arsenal : cache d’armes de la sagesse"] = {
345958,
},
["Extracteur d’essence"] = {
345981,
},
["Armes antreforgées"] = {
354538,
},
["[DNT] Place Egg"] = {
346120,
},
["Ensemble : habits de la discorde"] = {
346126,
},
["Ensemble : atours de la discorde"] = {
346128,
},
["Ensemble : cotte de mailles de la discorde"] = {
346129,
},
["Ensemble : plaques de guerre de la discorde"] = {
346131,
},
["Chasseur-phasique viridien"] = {
346136,
},
["Portail de poche d’auxiliaire : Le Bastion"] = {
346167,
},
["Portail de poche d’auxiliaire : Oribos"] = {
346168,
},
["Portail de poche d’auxiliaire : Sylvarden"] = {
346170,
},
["Portail de poche d’auxiliaire : Maldraxxus"] = {
346171,
},
["Portail de poche d’auxiliaire : Revendreth"] = {
346173,
},
["« Transcendé trognon »"] = {
346181,
},
["« Fée volante »"] = {
346182,
},
["Lucy"] = {
346192,
},
["Laisse pour mascotte antrelige"] = {
346226,
},
["Entourloupeuse spriggane"] = {
346236,
},
["Spriggan feuille-d’hiver"] = {
346260,
},
["Nature assombrie"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Orbe de confinement"] = {
346276,
},
["Mécaplaneur de Tazavesh"] = {
346554,
},
["PH Wolf Serpent"] = {
346718,
},
["Sérénade"] = {
346719,
},
["Déposer les chaînes célestes"] = {
346772,
},
["Talisman de stabilisation d’âme"] = {
346917,
},
["Cachet de l’Invisible"] = {
347020,
},
["Sutures compactes"] = {
347050,
},
["Essence de marche-faille enchâssée"] = {
347080,
},
["Mot de rappel"] = {
355318,
357919,
},
["Poches extradimensionnelles"] = {
347107,
},
["Bracelet d’ancienneté"] = {
347108,
},
["Loupe au charme insolite"] = {
347109,
},
["Insigne : responsable des achats"] = {
347110,
},
["Réceptacle des esprits infortunés"] = {
347111,
},
["Prisme de chance rituel"] = {
347113,
},
["Festin de poisson en croûte très sucré"] = {
347175,
347176,
},
["Chant festif"] = {
347182,
},
["Sacrifice de l’ancien"] = {
347193,
},
["Rat de l’Antre à la vélocité inhabituelle"] = {
347231,
},
["Miasmes touchés par l’Antre"] = {
347232,
},
["Infuseur fantasmagorique"] = {
347233,
},
["Chaîne de lévitation animée"] = {
347241,
},
["Seigneur des mouches nécrophages"] = {
347250,
},
["Rasaile jaillissante"] = {
347251,
},
["Coasseur de guerre vicieux"] = {
347255,
347256,
},
["Main squelettique collante"] = {
347378,
},
["Recherche de souvenirs perdus"] = {
347413,
},
["Arsenal : armes du gladiateur menaçant"] = {
347437,
347438,
},
["Arsenal : armes de l’aspirant menaçant"] = {
347439,
347440,
},
["Arsenal : armes de l’aspirant sinistre"] = {
347441,
347442,
},
["Arsenal : armes du gladiateur sinistre"] = {
347443,
347444,
},
["Arsenal : armes de l’aspirant notoire"] = {
347445,
347446,
},
["Arsenal : armes du gladiateur notoire"] = {
347447,
347448,
},
["Arsenal : armes de l’aspirant corrompu"] = {
347449,
347450,
},
["Arsenal : armes du gladiateur corrompu"] = {
347451,
347452,
},
["Filet très citronné aux herbes"] = {
347455,
347457,
},
["Festin de Sombrelune sublime"] = {
347509,
347510,
},
["Marteleur apprivoisé"] = {
347536,
},
["Neutraliseur de sentinelle"] = {
347596,
},
["Suivi de rubis infusé"] = {
347600,
347601,
},
["Privilège de Denathrius"] = {
347649,
},
["Relique des Fondateurs"] = {
347760,
},
["Cuirasaure de béryl"] = {
347810,
},
["Flambeciel saphir"] = {
347812,
},
["Augmentation voilée"] = {
347901,
},
["Hymnaire de la voie"] = {
348135,
},
["Lyre de dessein sacré"] = {
348136,
348137,
},
["Cloche divine d’instructeur"] = {
367896,
},
["Ancien vagabond"] = {
348162,
},
["Bourse de grumelot"] = {
348560,
},
["Kokopo"] = {
348561,
},
["Détection de stygies"] = {
348628,
},
["Siphon de stygies"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Gorm de guerre vicieux"] = {
348769,
348770,
},
["Cohésion nécrotique"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
},
["Améliorateur de traversée des négociants"] = {
349397,
},
["Chaînes de domination"] = {
367931,
},
["Traqueur de guerre vicieux"] = {
349823,
349824,
},
["Bruffalon distingué"] = {
349935,
},
["Libellonne ambrée"] = {
349943,
},
["Insérer la page"] = {
349982,
349983,
349984,
},
["Précognition"] = {
377360,
},
["Récupération des fantasmes"] = {
350266,
},
["Magmargot"] = {
350219,
},
["Limace de magma liquide"] = {
350220,
},
["Potion de putrification"] = {
350233,
},
["Invocation d’un molosse d’ombre farouche"] = {
350274,
},
["Détection de duplicité"] = {
350591,
},
["Chaînes renforcées"] = {
350702,
},
["Codex de vigueur renouvelée"] = {
351138,
},
["Lance au cœur pur"] = {
351170,
},
["Enragé !"] = {
351211,
},
["Première technique"] = {
351308,
},
["Chef de meute échine-de-tonnerre conféré"] = {
351408,
},
["17e anniversaire de WoW"] = {
351490,
},
["Charge surnaturelle"] = {
351527,
},
["Ruse de Baie-de-Lune"] = {
352729,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Ver d’apparat en améthyste sans défaut"] = {
351636,
},
["Sacoche instable"] = {
351679,
367901,
},
["Cadeaux festifs"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Dynarats à longue queue"] = {
351847,
},
["Frappes drainantes"] = {
351871,
},
["Lance de Korayn"] = {
351878,
},
["Ruée temporelle"] = {
351896,
},
["Peau épineuse"] = {
351897,
},
["Technique secrète de So’leah"] = {
351926,
351927,
368509,
368513,
},
["Accréditation frauduleuse"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Accréditation acceptable"] = {
352081,
},
["Piètre déguisement"] = {
352115,
},
["Pain rassis"] = {
1280854,
},
["Vol en Ombreterre"] = {
352177,
},
["Soins de première classe"] = {
352270,
},
["Appel de Choufa"] = {
352289,
},
["Main de Bahmethra"] = {
352309,
},
["Maillons de Bahmeht"] = {
352310,
},
["Éploré"] = {
352426,
},
["Postier-lémentaire miniature dans une enveloppe"] = {
352429,
},
["Tranche-pattes de l’Hallali"] = {
352441,
},
["Bâton de Niya"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Charger la lame runique"] = {
352696,
},
["Sombredogue immortel"] = {
352742,
},
["Pierre de faille déséquilibrée"] = {
352795,
352915,
},
["Trotte-bois cérulé"] = {
352926,
},
["Summon Hostile"] = {
353031,
},
["Mangeur d’âmes du gladiateur déchaîné"] = {
353036,
},
["Arcanosphère"] = {
361382,
397622,
397623,
397624,
},
["Tit’Abom"] = {
353204,
353206,
},
["Wyrm d’éther imprégné"] = {
353230,
},
["Mécaplaneur de maître de cartel"] = {
353263,
},
["Mécaplaneur d’agent Xy"] = {
353264,
},
["Mécaplaneur de vandale"] = {
353265,
},
["Le thé du duc fou"] = {
353266,
},
["Ruse de Baie-de-Lune : escargot"] = {
353333,
},
["Fino"] = {
353450,
},
["Petit dragon mécanique intemporel"] = {
353442,
},
["Frénésie d’abomination"] = {
353447,
364754,
},
["Wyrm d’éther dos-cuivré"] = {
353451,
},
["Ver d’apparat en rubis"] = {
353456,
},
["Ver d’apparat en turquoise"] = {
353457,
},
["Ver d’apparat en topaze"] = {
353458,
},
["Gurgl"] = {
353460,
},
["Jubilation sadique"] = {
359168,
},
["Tome de nécromancie interdit"] = {
353492,
356351,
},
["Lamentation de la banshee"] = {
353511,
},
["Gizmo"] = {
353525,
},
["Rareté"] = {
353528,
},
["Chair-à-canon"] = {
353529,
},
["Bourdonneuse invasive"] = {
353569,
},
["Aiguillonneur amarante"] = {
353570,
},
["Gantelet agrippant"] = {
353638,
},
["Poigne-de-Fer"] = {
353639,
},
["Œil doré"] = {
353644,
},
["Niako"] = {
353645,
},
["Œil de clairvoyance"] = {
353648,
},
["Œil d’extermination"] = {
353649,
},
["Sombrecavalier doré"] = {
353656,
},
["Serviteur antrelige"] = {
353658,
},
["Mord’al Étoile-du-Soir"] = {
353659,
},
["Spécimen korthien"] = {
353663,
},
["Gronil moussu"] = {
353664,
},
["Aunian domestiqué"] = {
353665,
},
["Grince-dent"] = {
353666,
},
["Reforger"] = {
354232,
},
["À l’étude"] = {
353692,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
454023,
454355,
454358,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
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
1294335,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Brandons de lave"] = {
353713,
},
["Pistage d’anima du caveau"] = {
353737,
},
["Condamnation finale"] = {
353822,
364748,
},
["Feux follets du souvenir"] = {
353852,
},
["Minuscule bâton d’hiver"] = {
353855,
},
["Lycodrac de Sylvarden"] = {
353856,
},
["Lycodrac automnal"] = {
353857,
},
["Lycodrac hivernal"] = {
353858,
},
["Lycodrac estival"] = {
353859,
},
["Lycodrac printanier"] = {
353860,
},
["Tombaile d’obsidienne"] = {
353866,
},
["Tombaile de Tombe-Vice"] = {
353872,
},
["Tombaile pâle"] = {
353873,
},
["Aquilon élyséen"] = {
353875,
},
["Aquilon désavoué"] = {
353877,
},
["Aquilon de l’ascendant"] = {
353880,
},
["Transfert effréné"] = {
353882,
364755,
},
["Mouche nécrophage maldraxxi"] = {
353883,
},
["Mouche nécrophage royale"] = {
353884,
},
["Diptère de guerre"] = {
353885,
},
["Ensemble : atours de l’esprit pur"] = {
353899,
},
["Ensemble : atours du bosquet Crépusculaire"] = {
353901,
},
["Ensemble : atours de la promesse de la Chute"] = {
353902,
},
["Ensemble : atours de la pénombre azurée"] = {
353903,
},
["Présentoir du trophée de Marche-funeste"] = {
353904,
},
["Ensemble : habits de l’assistant de Marileth"] = {
353907,
},
["Ensemble : habits nécroprotecteurs de l’initié"] = {
353909,
},
["Ensemble : habits de nécromancien du front"] = {
353910,
},
["Ensemble : habits du nécromancien en maraude"] = {
353912,
},
["Ensemble : costume de la cour des Moissonneurs"] = {
353914,
},
["Ensemble : habits d’inquisiteur de la cour"] = {
353915,
},
["Ensemble : costume de Venthyr de Tombe-Vice"] = {
353916,
},
["Ensemble : habits d’inquisiteur impénitent"] = {
353917,
},
["Ensemble : costume de bataille de Rénathal"] = {
353918,
},
["Ensemble : habits d’inquisiteur de campagne de Rénathal"] = {
353920,
},
["Ensemble : costume de cour radieux"] = {
353921,
},
["Ensemble : habits d’inquisiteur racheté"] = {
353922,
},
["Ensemble : tenue de parade de l’apprenti aspirant"] = {
353923,
},
["Ensemble : tenue de parade de l’aspirant dévoué"] = {
353924,
},
["Ensemble : tenue de parade du messager de bataille"] = {
353925,
},
["Ensemble : tenue de parade de l’aspirant désavoué"] = {
353926,
},
["Création d’objets essentiels"] = {
353944,
442459,
},
["Don de Renom"] = {
353960,
},
["Don d’intermédiaires"] = {
353962,
},
["Contrat : Avancée de la mort"] = {
353999,
354000,
},
["Thé du duc fou"] = {
354016,
354017,
354018,
},
["Minuscule fiole de gelée"] = {
354019,
},
["Friandise"] = {
354058,
},
["Indulgence coupable"] = {
364816,
},
["Affinité spirituelle"] = {
364815,
},
["Esprits célestes"] = {
364819,
},
["Essaim déchaîné"] = {
364818,
},
["Afflux vicieux"] = {
354131,
364933,
},
["Nid de piqueur en colère"] = {
354171,
},
["Écho harmonique"] = {
354186,
364853,
},
["Minuscule stèle du vice"] = {
354188,
},
["Minuscule paire d’ailes"] = {
354214,
},
["Libérer un fantasme"] = {
354282,
},
["Profondeurs de la Mort"] = {
354294,
364855,
},
["Invoquer un double"] = {
354305,
},
["Délice coupable"] = {
354333,
364854,
},
["Nichée de rats de l’Antre"] = {
354336,
},
["Destrier sinistre du sanctum"] = {
354351,
},
["Destrier sinistre lié"] = {
354352,
},
["Destrier déchu"] = {
354353,
},
["Main de Nilganihmaht"] = {
354354,
},
["Main de Salaranga"] = {
354355,
},
["Cuirasaure ambré"] = {
354356,
},
["Cuirasaure écarlate"] = {
354357,
},
["Sombres-griffes"] = {
354358,
},
["Rasaile féroce"] = {
354359,
},
["Rasaile grenat"] = {
354360,
},
["Rasaile de Lumière-du-Soir"] = {
354361,
},
["Biche errante des sylves"] = {
354362,
},
["Rune de Vantus : Sanctum de Domination"] = {
354383,
354394,
},
["Ailes éphémères"] = {
354411,
},
["Assaut toxique"] = {
354473,
364928,
},
["Rune de domination"] = {
354544,
},
["Réserve d’anima"] = {
354965,
},
["Souvenirs de jours radieux"] = {
354583,
},
["Consulter les osselets"] = {
354603,
},
["Éléments brisés"] = {
354647,
364736,
},
["Explosion de fatalée"] = {
354681,
354885,
},
["Flûte en os blafard"] = {
354692,
354800,
},
["Obéissance"] = {
354703,
364927,
},
["Lumignon"] = {
354743,
},
["Bonbon de pierre ponce"] = {
354759,
354768,
},
["Thé du crépuscule"] = {
354764,
},
["Pain de farine d’os"] = {
354766,
},
["Chasseur de reliques d’Ombreterre"] = {
354790,
},
["Oeil d’anima"] = {
354792,
},
["Pierre de faille réparée"] = {
354795,
},
["Osselets divinatoires blafards"] = {
354797,
},
["Clarté résonnante"] = {
354837,
364925,
},
["Explosion de plante-torche du veilleur"] = {
354872,
354884,
},
["Explosion d’endeuillée"] = {
354873,
354882,
},
["Explosion de belle-de-l’aube"] = {
354875,
354881,
},
["Explosion de courgineuse"] = {
354877,
354880,
},
["Laisse d’anima"] = {
354888,
355184,
},
["Étincelle de clairvoyance"] = {
355023,
},
["Suppression auditive"] = {
355065,
},
["Belle plume de rasaile"] = {
355085,
},
["Résonance divine"] = {
364724,
},
["Martelet de dévotion"] = {
364719,
},
["Saisons d’abondance"] = {
364715,
},
["Statue en pierre poreuse"] = {
355159,
355187,
},
["Statue en pierre ombrée"] = {
355175,
355189,
},
["Linceul de ménage"] = {
355183,
},
["Jouet pour familier insaisissable"] = {
355215,
355354,
},
["Devoir éternel"] = {
355298,
},
["Relique des terres gelées"] = {
355301,
},
["Appel du seigneur du gel"] = {
355303,
},
["Félin spectral"] = {
355304,
},
["Anticipation effrontée"] = {
355305,
},
["Réécrire le destin"] = {
368205,
},
["Nécromancie interdite"] = {
356212,
},
["Glande oculaire titanesque"] = {
355313,
},
["Égide d’Annhylde"] = {
358712,
359152,
},
["Une voix dans les ténèbres"] = {
355319,
},
["Tourment obscurci"] = {
355321,
356334,
},
["Carafe des hurlements infinis"] = {
355323,
},
["Fragment de ruine du tourmenteur"] = {
355324,
},
["Étau âmébène"] = {
355327,
357558,
},
["Matrice de défense réactive"] = {
355329,
},
["Amplificateur de fusion récupéré"] = {
355333,
},
["Menottes antreliges"] = {
355441,
},
["Braises irradiantes"] = {
364722,
},
["Plume oubliée"] = {
355582,
},
["Boîte de chaînes cliquetantes"] = {
355760,
},
["Regard d’agonie"] = {
355886,
364827,
},
["Massacre flamboyant"] = {
355890,
364825,
},
["Édit de moissonneur"] = {
451055,
},
["Boulet et chaîne personnels"] = {
355953,
},
["Serment démoniaque"] = {
355996,
364826,
},
["Flaire-espion"] = {
356054,
},
["Lance cœur-vrai"] = {
356552,
},
["Portail de faille"] = {
356497,
},
["Anneau de duplicité"] = {
356199,
},
["Chasse aux stygies"] = {
356226,
},
["Runes korthiennes anciennes"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Intermédiaire de l’Au-delà"] = {
356248,
},
["Ruse du changelin"] = {
356284,
},
["Agiter un délicieux champignantre"] = {
356287,
},
["Éclat d’annihilation"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Synchronisation sensorielle"] = {
356354,
},
["Section par l’épée"] = {
356360,
},
["Sacoche d’âme moribonde"] = {
356362,
364935,
},
["Fragments de la ramure ancestrale"] = {
356375,
364742,
},
["Ordre exsangue"] = {
364916,
},
["Mot de l’ombre : Manipulation"] = {
364914,
},
["Harmonie des sphères"] = {
364913,
},
["Lancer de fruit"] = {
356403,
},
["Juger une âme"] = {
356419,
},
["Lancer de tentacule"] = {
356439,
},
["Bourdon d’harmonie"] = {
356451,
},
["Lancer de jouet"] = {
356487,
},
["Histoire de Sergent"] = {
356488,
},
["Lancer de bâton lumineux"] = {
356496,
},
["Mutilateur enragé"] = {
356501,
},
["Bourdon de foi"] = {
356505,
},
["Imposteur"] = {
356516,
},
["Entraves de malédiction"] = {
356565,
356566,
},
["Breuvage de surabondance"] = {
356592,
364860,
},
["Énergie dénouée"] = {
356593,
},
["Trépan modificateur d’alliage"] = {
356613,
},
["Bourse de fragments acérés"] = {
356618,
364740,
},
["Pouvoir octroyé : Assaut calculé"] = {
356628,
},
["Pouvoir octroyé : Bouclier réfringent"] = {
356672,
},
["Carafe sombre de Zovaal"] = {
356688,
},
["Harmonie de ligne faë"] = {
356705,
364861,
},
["Champignantres suspects"] = {
356708,
},
["Ajuster l’arme"] = {
356750,
},
["Vortex du bourdon déchaîné"] = {
356789,
364733,
},
["Enseignements sinistres"] = {
356818,
364859,
},
["Cœur de Faë"] = {
356877,
364856,
},
["Livraison de relique"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["Sifflet suraigu"] = {
357012,
},
["Préparation de kit d’offrandes"] = {
357020,
},
["Cœur réchauffé"] = {
357044,
},
["Renverser le thé"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Tome des Assemblages monstrueux"] = {
357169,
},
["Sacoche de sécurité"] = {
357287,
},
["Esprit de Ka-Sha"] = {
357293,
},
["Cage du Geôlier"] = {
357363,
},
["Cage luxueuse du Geôlier"] = {
357381,
},
["Champignantres évolués"] = {
357433,
},
["Duvet de régisseur"] = {
357437,
},
["Vue antre-oculaire"] = {
357459,
},
["Liniment cendreux"] = {
357489,
},
["Modificateur de Racer 19.9.3"] = {
357546,
},
["Restitution d’offrande"] = {
357585,
},
["Fardeau de la divinité"] = {
357773,
359003,
},
["Armes endormies"] = {
357590,
},
["Puissance insoutenable"] = {
357672,
},
["Gronil truffe-à-or"] = {
357998,
},
["Codex des archivistes"] = {
1213428,
},
["Blizzard lié"] = {
358072,
},
["Tome des menus péchés"] = {
358092,
},
["Thé préféré de Théotar"] = {
358111,
},
["Ajouter l’affixe Tourmenté à la clé mythique"] = {
358284,
},
["Marche-mort âme-distordue"] = {
358319,
},
["Extraction d’éclat"] = {
358498,
},
["Tutelle implacable"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, la Lame-Prison"] = {
358682,
},
["Autoréplication"] = {
358714,
},
["Vigilance de garde sacrenuit"] = {
358927,
},
["Tendon de feu follet spectral"] = {
358958,
},
["Empennage éthéré"] = {
358959,
},
["Hippogriffe de Val’sharah"] = {
359013,
},
["Stimulateur de Firim"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Vombata cœur-léger"] = {
359229,
},
["Flaire-cristaux curieux"] = {
359230,
},
["Vombata assombri"] = {
359231,
},
["Vombata décoré"] = {
359232,
},
["Proto-cerf oint"] = {
359276,
},
["Destrier de Zereth scindé"] = {
359277,
},
["Coursemort"] = {
359278,
},
["Sac à dos de Navarro"] = {
359307,
},
["Wen Lo, Raz des rives"] = {
359317,
},
["Grimoire volant"] = {
359318,
},
["Marmite de soupe de cailloux vide"] = {
359333,
},
["Préparer la marmite de soupe de cailloux"] = {
359336,
},
["Vespoïdé ailes-de-bronze"] = {
359364,
},
["Apix"] = {
359366,
},
["Morgoptère forgé"] = {
359367,
},
["Raptora antradapté"] = {
359372,
},
["Raptora planeur"] = {
359373,
},
["Hélicidé de bronze"] = {
359376,
},
["Prototype de lestopode raté"] = {
359377,
},
["Hélicidé écarlate"] = {
359378,
},
["Aurélidé chatoyant"] = {
359379,
},
["Traqueur des profondeurs"] = {
359380,
},
["Aurélidé cryptique"] = {
359381,
},
["Clampant de la Genèse"] = {
359401,
},
["Rampant tarachnidé"] = {
359402,
},
["Glisseuse ineffable"] = {
359403,
},
["Marche-mort déformé par le désert"] = {
359407,
},
["Baiser divin d’Ohn’ahra"] = {
359408,
},
["Loutrèke de marchand d’Iskaara"] = {
359409,
},
["Bufonidé plaque-d’or"] = {
359413,
},
["Piège de confinement"] = {
359426,
359717,
1218997,
},
["Derviche danseur"] = {
359464,
},
["Lien stygien"] = {
359493,
},
["Désobscurateur"] = {
359507,
},
["18e anniversaire de WoW"] = {
359530,
},
["Destrier de Zereth carcinisé"] = {
359545,
},
["Appât à placoderme précurseur"] = {
359558,
},
["Invocation d’archétype de concentration"] = {
359559,
},
["Invocation d’écho résonnant"] = {
359604,
},
["Invocation de noyau omnipotentiel"] = {
359605,
},
["Invocation de Géordy"] = {
359606,
},
["Rusarde libérée"] = {
359622,
},
["Contrat : les Éclairés"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Invocation d’archétype de découverte"] = {
359760,
},
["Contrat : négociants éclairés"] = {
359786,
},
["Murkastrasza"] = {
359805,
},
["Invocation de vombata fouisseur"] = {
359813,
},
["Tisse-Rêves enchevêtré"] = {
359843,
},
["Drakks"] = {
359855,
},
["Invocation d’archétype de mouvement"] = {
359863,
},
["Potion de soins cosmiques"] = {
359867,
},
["Rune de Vantus : sépulcre des Fondateurs"] = {
359889,
359890,
},
["Invocation d’archétype d’animation"] = {
359898,
},
["Révéler la vérité"] = {
359944,
},
["Malaxer"] = {
359977,
},
["Noyau d’Automa régulé par magie"] = {
360007,
360072,
},
["Prototissu cosmique"] = {
360013,
361020,
},
["Infusion : purification de cadavre"] = {
360014,
360046,
},
["Pierre d’harmonisation lagammique"] = {
360016,
},
["Extensions de voile air-pur"] = {
360088,
360367,
360975,
},
["Bannière tourmentée des opportuns"] = {
360123,
},
["Matrice de la Genèse erratique"] = {
360126,
360370,
361287,
},
["Ailes scintillantes"] = {
360184,
},
["Façonnage"] = {
444278,
},
["Pierre d’essence de dévoreur"] = {
360317,
360980,
368212,
},
["Cire pour armure roborative"] = {
360318,
361118,
},
["Invocation d’archétype de sérénité"] = {
360389,
},
["Sphéra Mortis"] = {
360463,
},
["Graines magiques"] = {
360464,
},
["Protomaille à pointes"] = {
360508,
},
["Tendons d’accélération"] = {
360511,
},
["Exo-mucus évolué"] = {
360514,
},
["Carte de reconnaissance de l’Ombreterre"] = {
360518,
},
["Carte de reconnaissance des îles Brisées"] = {
360532,
},
["Marque du cerf runique du crépuscule"] = {
360539,
360541,
},
["Marque du chiropteffroi sombretraqueur"] = {
360542,
360543,
},
["Marque du phalarden chatoyant"] = {
360547,
},
["Carte de reconnaissance de Draenor"] = {
360578,
},
["Carte de reconnaissance de Pandarie"] = {
360579,
},
["Carte de reconnaissance du Cataclysme"] = {
360581,
},
["Carte de reconnaissance du Norfendre"] = {
360582,
},
["Carte de reconnaissance de l’Outreterre"] = {
360583,
},
["Carte de reconnaissance de Kul Tiras et Zandalar"] = {
360593,
},
["Carte de reconnaissance de Kalimdor"] = {
360598,
},
["Carte de reconnaissance des royaumes de l’Est"] = {
360599,
},
["Bottes d’apprenti gluancien"] = {
360686,
},
["Invocation d’archétype de multiplicité"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Invocation d’archétype de métamorphose"] = {
360800,
},
["Marque du chiropteffroi royal"] = {
360880,
360881,
},
["Marque de la corneille crépuscaile"] = {
360882,
360883,
},
["Marque du cerf runique de minuit"] = {
360885,
360895,
},
["Marque du phalarden de jais"] = {
360899,
360900,
},
["Utilisation du filet faë"] = {
360936,
},
["Drake des hautes-terres"] = {
360954,
},
["Invocation d’archétype de prédation"] = {
360986,
},
["Plouf !"] = {
1215906,
},
["Bannière codée des opportuns"] = {
361085,
},
["Bannière d’ombre des opportuns"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Invocation d’archétype de survie"] = {
361157,
},
["Appel de bufonidé bondissant"] = {
361171,
},
["Mine de punisseur"] = {
367999,
},
["Portail de pêche"] = {
361264,
},
["Perceptial"] = {
361356,
},
["Rigidial"] = {
361357,
},
["Alacrial"] = {
361358,
},
["Invocation d’archétype de ruse"] = {
361400,
},
["Invocation d’archétype de malice"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Poings de furie de la Terre"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Infusion de renom"] = {
361734,
370359,
},
["Halo de désintégration"] = {
367236,
368794,
368943,
369322,
},
["Initiateur de portail"] = {
361754,
},
["10 offrandes reconnaissantes"] = {
361886,
},
["1000 unités d’anima"] = {
361952,
},
["Ensemble : harnois de bataille des Corvaltus"] = {
362169,
},
["Potion de bouclier"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Estramaçon des visions lugubres"] = {
362616,
},
["Boss hors instance"] = {
1298539,
1298541,
},
["Vengeresse"] = {
362629,
},
["Invocation d’archétype de satisfaction"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Brillance mystique"] = {
362867,
},
["Compression temporelle"] = {
377781,
},
["Tourmenteur enténébré"] = {
363086,
},
["Résolution rigoureuse de gladiateur"] = {
363117,
},
["Résolution retentissante de gladiateur"] = {
363121,
},
["Rat de l’Antre griffe-d’ébène colossal"] = {
363136,
},
["Rat de l’Antre peau-ombreuse colossal"] = {
363178,
},
["Rat de l’Antre lacère-âme colossal"] = {
363297,
},
["Domptage"] = {
365846,
},
["Translateurs dimensionnels"] = {
363327,
363328,
},
["Vitesse brute"] = {
363329,
},
["Auto-reconstruction"] = {
363330,
},
["Pocopoc élégante"] = {
366698,
},
["Aspiration"] = {
363374,
},
["Assaut arctique"] = {
363411,
364383,
},
["Bougie allumée"] = {
1280853,
1281709,
},
["Ombre vivante"] = {
363469,
},
["Résonateur du gladiateur"] = {
363481,
},
["À la lumière"] = {
363494,
},
["Incarnation éphémère"] = {
363495,
},
["Aligneur de l’architecte"] = {
363496,
},
["Infusion ombreuse"] = {
363497,
},
["Faucille du lion"] = {
363498,
},
["Ruée ignée"] = {
363500,
364476,
},
["Égide éternelle du gladiateur"] = {
363522,
},
["Malédiction dévorante du gladiateur"] = {
363532,
},
["Le Rugissement du Lion"] = {
363557,
363572,
},
["Moissonnage"] = {
363560,
364392,
},
["Valse runique éternelle"] = {
363590,
364399,
},
["Règlement de comptes"] = {
363591,
364667,
},
["Déclencheur de tornade"] = {
363592,
364555,
},
["Harmonisation cryptique"] = {
363655,
},
["Frénésie meurtrière"] = {
363665,
364492,
},
["Supercherie ciblée"] = {
363666,
364491,
},
["Bombardier fou"] = {
363667,
364490,
},
["Esprit de tempête"] = {
363668,
364473,
},
["Flammecœur"] = {
363671,
364472,
},
["Soin de l’âme"] = {
363672,
364470,
},
["L’aube viendra"] = {
363674,
364468,
},
["Dessein glorieux"] = {
363675,
364304,
},
["Lucidité arcanique"] = {
363682,
364539,
},
["Bufonidé patient"] = {
363701,
},
["Prototype de bondisseur"] = {
363703,
},
["Bufonidé brun-roux"] = {
363706,
},
["Thé de la Grande remontée"] = {
363733,
},
["Potentiel primordial"] = {
363734,
},
["Faim pressante"] = {
363737,
},
["Destruction frénétique"] = {
363738,
364554,
},
["Pierre de foyer dominée"] = {
363799,
},
["Empilement"] = {
363913,
364553,
},
["Puissance primordiale"] = {
389987,
},
["Technique immortelle"] = {
363949,
364557,
},
["Avatar de destruction"] = {
363950,
},
["Pacte de diablotin malveillant"] = {
363951,
},
["Crescendo calamiteux"] = {
363953,
},
["Accès de rage"] = {
364002,
364639,
},
["Supprimer l’avantage"] = {
364086,
},
["Détonation cosmique"] = {
364087,
},
["Invocation de dard ambystome"] = {
364174,
},
["Invocation de scarabidé féroce"] = {
364176,
},
["Invocation de galliforme violent"] = {
364178,
},
["Invocation de multipoulet"] = {
364181,
},
["Invocation de géomentaire stabilisé"] = {
364182,
},
["Invocation de méduse terrifiante"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Invocation de protofilament"] = {
364193,
},
["Invocation de léporidé bondissant"] = {
364251,
},
["Invocation de microlicidé"] = {
364252,
},
["Invocation d’archétype de vigilance"] = {
364254,
},
["Invocation de Cokille"] = {
364255,
},
["Invocation de vipéridé menaçant"] = {
364256,
},
["Invocation d’archétype de renouveau"] = {
364259,
},
["Rituel de ruine"] = {
364433,
},
["Plan de l’architecte"] = {
364362,
},
["Floraison de rénovation"] = {
364365,
},
["Souffle du cosmos"] = {
364415,
},
["Réceptacle grandiose"] = {
364417,
},
["Poings de primordium"] = {
364418,
},
["Pilier céleste"] = {
364423,
},
["Esprit assombri"] = {
364424,
},
["Connaissance"] = {
364427,
},
["De l’ombre"] = {
364428,
},
["Arraché au portail"] = {
364436,
},
["Malice délibérée"] = {
364437,
},
["Gnomélia Biellehart"] = {
364451,
},
["Résonance de Pocopoc"] = {
364477,
},
["Dénicheur de trésors"] = {
364478,
},
["Vision de Zereth"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Unité"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Graines de croissance rampante"] = {
364735,
},
["Révélation d’anomalie"] = {
364871,
},
["Cristallisé"] = {
364999,
},
["Chef Pocopoc"] = {
366694,
},
["Amiral Pocopoc"] = {
366699,
},
["Invocation d’E’rnie"] = {
366069,
},
["Pierre d’harmonisation d’éphémère"] = {
365457,
},
["Osmosial"] = {
365522,
},
["Adaptial"] = {
365524,
},
["Concentrial"] = {
365527,
},
["Vélocial"] = {
365528,
},
["Obscurial"] = {
365539,
},
["Potential"] = {
365540,
},
["Constitial"] = {
365541,
},
["Curacial"] = {
365542,
},
["Toxicial"] = {
365543,
},
["Déviatial"] = {
365544,
},
["Absorptial"] = {
365545,
},
["Réfractial"] = {
365546,
},
["Extractial"] = {
365547,
},
["Forcitial"] = {
365548,
},
["Robustial"] = {
365549,
},
["Infrangial"] = {
365550,
},
["Efficial"] = {
365551,
},
["Mangeur d’âmes du gladiateur cosmique"] = {
365559,
},
["Régler le niveau de la clé mythique sur 31"] = {
365654,
},
["Régler le niveau de la clé mythique sur 32"] = {
365656,
},
["Régler le niveau de la clé mythique sur 33"] = {
365658,
},
["Régler le niveau de la clé mythique sur 34"] = {
365659,
},
["Régler le niveau de la clé mythique sur 35"] = {
365660,
},
["Ajouter l’affixe Infernal à la clé mythique"] = {
365664,
},
["Glaive de guerre de la fournaise primordial"] = {
365729,
},
["Lame courte de la fournaise primordiale"] = {
365730,
},
["Sorcelame de la fournaise primordiale"] = {
365731,
},
["Bardiche de la fournaise primordiale"] = {
365734,
},
["Pocopoc pirate"] = {
366696,
},
["Pocopoc aventurière"] = {
366697,
},
["Domptage primordial : Orixal"] = {
365881,
},
["Domptage primordial : Hadéon le Brise-Pierres"] = {
365941,
},
["Domptage primordial : Garudéon"] = {
365956,
},
["Sauveur du sépulcre"] = {
366057,
366061,
},
["Pocopoc espiègle"] = {
366700,
},
["Pocopoc paisible"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Corps de bronze et or de Pocopoc"] = {
366270,
},
["Corps de béryllium et argent de Pocopoc"] = {
366280,
},
["Corps de cobalt et cuivre de Pocopoc"] = {
366281,
},
["Corps de rubis et platine de Pocopoc"] = {
366282,
},
["Composants d’or et rubis de Pocopoc"] = {
366283,
},
["Appareil photo d’inventoriste"] = {
372822,
406237,
1221728,
},
["Composants d’argent et béryllium de Pocopoc"] = {
366291,
},
["Composants de cuivre et cobalt de Pocopoc"] = {
366292,
},
["Protège-bras losanges de Pocopoc"] = {
366293,
},
["Décorations faciales de Pocopoc"] = {
366298,
},
["Noyau protégé de Pocopoc"] = {
366299,
},
["Noyau amélioré de Pocopoc"] = {
366300,
},
["Composants de platine et émeraude de Pocopoc"] = {
366301,
},
["Sayaad aléatoire"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Tour de la Genèse"] = {
366436,
},
["Ajouter l’affixe Ombre à la clé mythique"] = {
366563,
},
["Ensemble : exosquelette du gangrautomate"] = {
366626,
},
["Serpent-nuage magenta"] = {
366647,
},
["Assistant préfabriqué"] = {
366656,
},
["Pocopoc intrépide"] = {
366718,
},
["Ensemble : habits des honorables Valarjar"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenal : armes sombrefer"] = {
366756,
},
["Arsenal : lames d’Élune"] = {
366786,
},
["Ensemble : tenue de l’arcanum corrompu"] = {
366787,
},
["Ensemble : ornements de minuit de vagabondage"] = {
366788,
},
["Clampant craquelé"] = {
366789,
},
["Piailleur"] = {
366790,
},
["Tremblote senior"] = {
366791,
},
["Tonneau des cieux"] = {
366792,
},
["P’tit Maka’jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka’zet la Courroucée"] = {
366842,
},
["Sphère de cogitation éclairée"] = {
366861,
},
["Pocopoc régalienne charmante"] = {
366883,
},
["Encens d’infinité"] = {
366882,
},
["Pierre de foyer des Éclairés"] = {
366945,
},
["Ash’adar, messager de l’aube"] = {
366962,
},
["Matrice de transposition de négociant"] = {
367013,
},
["Cache piégée de Xy’rath"] = {
367021,
},
["Tenue de rechange de Xy’rath"] = {
367036,
},
["Spécialité au chocolat"] = {
367052,
},
["Création de terre éveillée"] = {
367152,
},
["Perception !"] = {
367155,
},
["Plein de ressources !"] = {
367158,
},
["Création de feu éveillé"] = {
367161,
},
["Utilisation de l’appareil"] = {
367162,
},
["Création d’ordre éveillé"] = {
367163,
},
["Création d’air éveillé"] = {
367165,
},
["Création de givre éveillé"] = {
367166,
},
["Création de putréfaction éveillée"] = {
367167,
},
["Robot d’atelier utile"] = {
367189,
},
["Sabre fétiche de Xy’rath"] = {
367191,
},
["Cercle musical de Jiros"] = {
367202,
},
["Le premier cachet"] = {
367241,
},
["Élégie des Éternels"] = {
367246,
},
["Offrande aux Fondateurs"] = {
367293,
},
["Ingéniosité de l’architecte"] = {
367307,
368203,
},
["Brillance prismatique"] = {
367325,
},
["Protoforge de poche"] = {
367333,
},
["Nuée du festin infini"] = {
367336,
},
["Ensemble : ornements de minuit de voyage"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glyphe du lupin spectral"] = {
367389,
},
["Lupin spectral"] = {
367388,
},
["Glyphe du vulpin spectral"] = {
367393,
},
["Vulpin spectral"] = {
367392,
},
["Amélioration éternelle"] = {
367405,
},
["Intermédiaires gratuits"] = {
367421,
},
["Pile ou face"] = {
367464,
},
["Instrument de dispersion du protecteur"] = {
367470,
},
["Création de courroux éveillé"] = {
367567,
},
["Transformation protopologique"] = {
367568,
},
["Ensemble : clochettes de boute-en-train de Sombrelune"] = {
367579,
},
["Ensemble : ornements violets de vagabondage"] = {
367582,
},
["Ensemble : ornements violets de voyage"] = {
367583,
},
["Épée longue de la fournaise primordiale"] = {
367585,
},
["Masse de la fournaise primordiale"] = {
367586,
},
["Maléfilame calcinée d’obsidienne"] = {
367587,
},
["Hallebarde calcinée d’obsidienne"] = {
367588,
},
["Pilonneur calciné d’obsidienne"] = {
367589,
},
["Claymore calcinée d’obsidienne"] = {
367590,
},
["Écraseur calciné d’obsidienne"] = {
367591,
},
["Invocateur calciné d’obsidienne"] = {
367592,
},
["Tranchoir calciné d’obsidienne"] = {
367593,
},
["Hache runique calcinée d’obsidienne"] = {
367594,
},
["Protège-bras de la fournaise primordiaux"] = {
367601,
},
["Grande ceinture de la fournaise primordiale"] = {
367602,
},
["Espauliers de la fournaise primordiaux"] = {
367603,
},
["Cuissards de la fournaise primordiaux"] = {
367604,
},
["Heaume de la fournaise primordial"] = {
367605,
},
["Gantelets de la fournaise primordiaux"] = {
367606,
},
["Solerets de la fournaise primordiaux"] = {
367607,
},
["Cuirasse de la fournaise primordiale"] = {
367608,
},
["Garde-poignets de camaraderie alliés"] = {
367614,
395959,
},
["Pansière de générosité alliée"] = {
367615,
},
["Bottes de guerre d’impunité ardentes"] = {
367616,
},
["Heaume de vengeance ardent"] = {
367617,
},
["Ceinture de givrefeu instable"] = {
367618,
},
["Garde-jambes de préparation en givrefeu"] = {
367619,
},
["Raie des vagues traque-corail"] = {
367620,
},
["Défenseur de la fournaise primordial"] = {
367622,
},
["Bouclier de l’âtre"] = {
367623,
372031,
},
["Ensemble : munitions du trappeur"] = {
367627,
},
["Ensemble : chaînes des honorables Valarjar"] = {
367633,
},
["Ensemble : ornements azur de voyage"] = {
367637,
},
["Ensemble : ornements azur de vagabondage"] = {
367638,
},
["Lupin féal"] = {
367673,
},
["Grand wyrm gorgé de Néant"] = {
367676,
},
["Coup de tête de vombata"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Lier la clé mythique au donjon de Tazavesh : le stratagème de So’leah"] = {
367697,
},
["Lier la clé mythique au donjon de Tazavesh : les rues des merveilles"] = {
367698,
},
["Mini Ursoc"] = {
367702,
},
["Alliage calciné d’obsidienne"] = {
367713,
},
["Alliage ardent"] = {
367714,
},
["Lacération de lupin"] = {
367722,
},
["Egbob"] = {
367732,
},
["Sagesse de Raptora"] = {
367733,
},
["Bourdonnante"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Bébécraseur"] = {
367778,
},
["Gardienne de la chasseresse"] = {
367800,
},
["Éclat de faille palpitant"] = {
367802,
368775,
},
["Cache de trésors acquis"] = {
367804,
367805,
},
["Impact du Brise-terre"] = {
367808,
},
["Tortue verte de bataille sauvage"] = {
367826,
},
["Noyau d’intensité du récupérateur"] = {
367835,
368894,
},
["Kodo de siège cuirassé"] = {
367875,
},
["Prison mentale intrusive"] = {
367885,
},
["Xycophante"] = {
367891,
},
["Fontaine de pouvoir éphémère"] = {
367894,
},
["Réceptacle des profondes possibilités"] = {
367898,
},
["Rage résonante"] = {
367937,
},
["Toile résonante"] = {
367938,
},
["Carapace résonante"] = {
367939,
},
["Mucus résonant"] = {
367940,
},
["Rétablissement résonant"] = {
367941,
},
["Sinistre éclipse"] = {
367924,
},
["Stigmates de lutte fratricide"] = {
367929,
367930,
},
["Espoir du Lion"] = {
367950,
},
["Désespoir du vestige"] = {
367951,
},
["Singularité suprême"] = {
367952,
},
["Jugement altéré"] = {
367953,
369238,
},
["Ensemble : tenue de combat des honorables Valarjar"] = {
367967,
},
["Sable prodigieux"] = {
367973,
},
["Bufonidé sauteur"] = {
368029,
},
["Cire de Provis"] = {
368038,
},
["Intégration d’Automa"] = {
368050,
},
["Conteneur de spécimen de Firim"] = {
368121,
},
["Rat de l’Antre crache-peste colossal"] = {
368105,
},
["Pterreurdactyle doré cuirassé"] = {
368126,
},
["Rat de l’Antre spectre-lié colossal"] = {
368128,
},
["Surveillant de Zereth"] = {
368158,
},
["Ensemble : noue-écorce du cauchemar de l’archidruide"] = {
368236,
},
["Ensemble : tenue de la caldeira Ensommeillée"] = {
368248,
},
["Ensemble : ossements de chasse-sang"] = {
368249,
},
["Ensemble : hardes de corsaire intrépide"] = {
368250,
},
["Ensemble : ornements cramoisis de voyage"] = {
368270,
},
["Ensemble : ornements cramoisis de vagabondage"] = {
368272,
},
["Boisseau de fruits mystérieux"] = {
368278,
},
["Ensemble : harnois des honorables Valarjar"] = {
368301,
},
["Ensemble : ornements neigeux de voyage"] = {
368305,
},
["Ensemble : ornements neigeux de vagabondage"] = {
368306,
},
["Ensemble : tenue de corsaire allègre"] = {
368307,
},
["Arsenal : armes de gangrefeu rubis"] = {
368312,
},
["Bouton d’or"] = {
368314,
},
["Noyau d’Automa infecté"] = {
368316,
},
["Ajouter l’affixe Codé à la clé mythique"] = {
368328,
},
["Enseignements des anciens"] = {
368389,
},
["Carafe de potentiel insoupçonné"] = {
368491,
},
["Module scapulaire du sépulcre"] = {
368663,
},
["Module thoracique du sépulcre"] = {
368664,
},
["Module crânien du sépulcre"] = {
368665,
},
["Module tibial du sépulcre"] = {
368666,
},
["Module palmaire du sépulcre"] = {
368667,
},
["Déguisement hurlevol im-BEC-able"] = {
368743,
},
["Foyer à Brill"] = {
368788,
},
["Glissedrake méandrique"] = {
368893,
},
["Proto-drake renouvelé"] = {
368896,
},
["Vélocidrake vogue-vents"] = {
368899,
},
["Drake-sauvage des falaises"] = {
368901,
},
["Diffusion d’imprégnation"] = {
369106,
},
["Créer une carte au trésor"] = {
369177,
375917,
375923,
375927,
},
["Essence de l’éveil"] = {
369277,
},
["Appeler un pénombraile d’obsidienne"] = {
369293,
},
["Vents d’Ohn’ahra"] = {
381996,
},
["Protection terrestre"] = {
375270,
},
["Carte au trésor : plaines d’Ohn’ahra"] = {
369403,
378946,
},
["Jade, présage de bonheur"] = {
369451,
},
["Amalgame de rage"] = {
369476,
},
["Bondisseuse des marais céruléenne"] = {
369480,
},
["Hurlemors"] = {
369666,
},
["Potion d’expérience"] = {
369707,
},
["Jeune dragonnet d’onyx orné de joyaux"] = {
369723,
374514,
},
["Long filet polyvalent"] = {
369814,
},
["Médecine ornithologique"] = {
369991,
},
["Redémarrer la course"] = {
370007,
},
["Fouilles lucratives"] = {
370090,
370304,
},
["Assembler les morceaux"] = {
370098,
},
["Arrachage de plumes"] = {
370150,
},
["[Test de Daon]Entraînement au combat ultime"] = {
370183,
},
["Lancer de parachute"] = {
374817,
},
["[Test de Daon]Pierre de combat d’entraînement bestiale"] = {
370240,
},
["[Test de Daon]Pierre de combat élémentaire immaculée"] = {
370241,
},
["Orpaillage au lance-flammes"] = {
370274,
},
["Mangeur d’âmes du gladiateur éternel ou de la gladiatrice éternelle"] = {
370346,
},
["Tribut aux Éclairés"] = {
370356,
},
["Outils"] = {
370384,
},
["Camaraderie"] = {
370433,
},
["Flasque d’œil de cyclone"] = {
370438,
371354,
},
["Flasque d’air immobile"] = {
370453,
371204,
},
["Flasque de préservation gelée"] = {
370456,
370653,
370661,
370662,
},
["Flasque glacée de rage corruptrice"] = {
370457,
374000,
},
["Flasque d’isolation chargée"] = {
370460,
371386,
},
["Flasque de fureur glaciale"] = {
370462,
373257,
},
["Flasque de renforcement statique"] = {
370463,
370652,
},
["Flasque de polyvalence tiède"] = {
370465,
371172,
},
["Flasque d’adresse gazéifiée"] = {
370472,
371458,
393712,
393713,
},
["Flasque de finesse fumante"] = {
370473,
371457,
393719,
393721,
},
["Flasque d’empressement chargée"] = {
370476,
371186,
},
["Potion de fatalité gelée"] = {
370478,
371646,
371651,
371653,
},
["Flasque de perception cristalline"] = {
370483,
371454,
393715,
393716,
},
["Flasque de chaos élémentaire"] = {
370504,
371339,
},
["Potion de soins rafraîchissante"] = {
370511,
370539,
},
["Putrescence en bouteille"] = {
370521,
372046,
},
["Potion de focalisation gelée"] = {
370524,
371033,
},
["Potion de clarté glacée"] = {
370525,
371149,
371151,
371152,
},
["Potion de vitalité flétrissante"] = {
370528,
371039,
},
["Agent de canalisation neurale résiduel"] = {
370533,
371622,
},
["Suspension de spores délicate"] = {
370536,
371055,
},
["Potion élémentaire de puissance ultime"] = {
370543,
371028,
},
["Potion de mana gazéifiée"] = {
370547,
370607,
},
["Potion élémentaire de puissance"] = {
370551,
371024,
},
["Potion du zéphyr assourdi"] = {
370556,
371125,
371133,
371134,
},
["Potion de bourrasques"] = {
370558,
371164,
371166,
371167,
},
["Potion de révélation choquante"] = {
370561,
},
["Bouchons d’oreilles de sérénité concentrée"] = {
370568,
},
["Lancer la tourte"] = {
370616,
370937,
},
["Faucon-pérégrin émeraude insaisissable"] = {
370620,
},
["Chaudron de potion de puissance"] = {
370668,
371515,
371519,
371521,
},
["Chaudron de potion de puissance ultime"] = {
370672,
},
["Chaudron des Pookas"] = {
370673,
},
["Pierre d’alchimiste de soutien"] = {
370676,
375844,
},
["Pierre d’alchimiste empressée"] = {
370677,
375626,
},
["Ensemble : dévouement des chevaliers et chevalières de sang"] = {
370686,
},
["Détecteur de métaux de l’expédition"] = {
370687,
},
["Transmutation : feu éveillé"] = {
370707,
},
["Transmutation : givre éveillé"] = {
370708,
},
["Transmutation : terre éveillée"] = {
370710,
},
["Transmutation : air éveillé"] = {
370711,
},
["Transmutation : putréfaction des éléments"] = {
370714,
},
["Transmutation : ordre aux éléments"] = {
370715,
},
["Convergence primordiale"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Encens de sagacité"] = {
370723,
371233,
371282,
371283,
},
["Encens soporifique"] = {
370724,
371239,
371299,
371301,
},
["Encens d’exultation"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Encens de ferveur"] = {
370728,
},
["Draconium fluidique stable"] = {
370729,
},
["Sel de couvée"] = {
370730,
},
["Huile tord-flammes"] = {
370731,
},
["Amélioration de potion d’agitation"] = {
370732,
},
["Ornementation de flasque réactive"] = {
370733,
},
["Clairvoyance illustre"] = {
370735,
},
["Inhibiteur d’absorption de potion"] = {
370738,
371700,
},
["Expérimentation avec potion de base"] = {
370743,
},
["Expérimentation avec potion avancée"] = {
370745,
},
["Expérimentation avec flasque de base"] = {
370746,
},
["Expérimentation avec flasque avancée"] = {
370747,
},
["Planeur côtier rohart"] = {
370770,
},
["Givrefeu instable"] = {
370788,
},
["Révélation choquante"] = {
370816,
},
["Ensemble : costume des forestiers et forestières-sombres"] = {
370822,
},
["Antitoxine"] = {
371045,
407187,
},
["Élixir magique pour péon sujet à la cinétose"] = {
371050,
},
["Déguisement hurlevol im-BEC-able v2"] = {
371103,
},
["Suivi de balise"] = {
1298345,
1320592,
},
["Magmammouth souterrain"] = {
371176,
},
["Fonte de draconium"] = {
371224,
},
["Fonte de sérévite"] = {
371225,
},
["Bouteille d’eau de mer saumâtre"] = {
371279,
371323,
},
["Réservoir d’excrécollecteur automatique de Sarcasiffle"] = {
371300,
},
["Attache de la ligne"] = {
371303,
},
["Pointes d’armure"] = {
371349,
372528,
396581,
},
["Faucille en khaz’gorite"] = {
371365,
},
["Pioche en khaz’gorite"] = {
371366,
},
["Couteau à dépecer en khaz’gorite"] = {
371367,
},
["Jeu d’aiguilles en khaz’gorite"] = {
371368,
},
["Couteau de travail du cuir en khaz’gorite"] = {
371369,
},
["Outils de travail du cuir en khaz’gorite"] = {
371371,
},
["Marteau touché par un Dragon noir"] = {
371372,
},
["Boîte à outils de forge en khaz’gorite"] = {
371374,
},
["Passe-partout en sérévite"] = {
371394,
371811,
},
["Marteau de réparation en sérévite"] = {
371768,
},
["Enclumette l’enclume"] = {
371403,
378738,
},
["Marteau de forge en khaz’gorite"] = {
371412,
},
["Déguisement de harpie im-BEC-able du professeur Sarcasiffle"] = {
371470,
},
["Décryptage de cryptogrammes anciens"] = {
371525,
371574,
},
["Loustik"] = {
371534,
},
["Préparation de chaudron de potion de puissance ultime"] = {
406963,
406964,
406965,
},
["Boisson étrangement trouble"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Tizon"] = {
371594,
},
["Marteau et clou"] = {
371603,
},
["Invocation d’une violence violette"] = {
371621,
},
["Invocation d’un canatracien mystérieux"] = {
371636,
},
["S.U.P.E.R."] = {
371637,
},
["Outil amélioré primordial"] = {
371641,
371680,
371681,
},
["Pierre à aiguiser primordiale"] = {
371650,
},
["Invocation d’un mini-monstre cristallin"] = {
371655,
},
["Private Conversation [DNT]"] = {
411154,
},
["Pierre de lest primordiale"] = {
371674,
},
["Invocation de monsieur Musquoxelès"] = {
371675,
},
["Arme primordiale lestée"] = {
371676,
371677,
371678,
},
["Pierre-rasoir primordiale"] = {
371682,
},
["Sceptre tellurique"] = {
371689,
},
["Fouille du sac"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Préparation de chaudron des Pookas"] = {
371723,
371724,
371725,
},
["Vengeance ardente"] = {
371886,
},
["Invocation de Goupilou"] = {
371925,
},
["Rusard perdu dans le temps"] = {
371930,
},
["S.U.P.R.A."] = {
372084,
},
["Proto-drake renouvelé : écailles rouges"] = {
372091,
},
["Lanceur d’étoiles filantes"] = {
372092,
},
["Poche de saveur alchimique"] = {
372120,
},
["Heurt d’étoile 2"] = {
372282,
},
["Bannière du tournoi"] = {
372403,
},
["Retraite rapide"] = {
372409,
},
["Faisceau de déstabilisation temporel"] = {
372959,
373029,
},
["Lance rubis"] = {
372533,
},
["Heaume-fusée imprégné des éléments"] = {
372573,
382371,
},
["Pescorpe d’azur"] = {
372585,
},
["Charger le leurre"] = {
372666,
390568,
},
["Imprégnation primordiale"] = {
405452,
},
["Invocation du poisson porte-bonheur de Jean"] = {
372750,
},
["Utiliser le cristal d’azur déchargé"] = {
372762,
},
["Suivi d’objet totem équipé"] = {
372848,
},
["Renforcement de la défenseure d’Azur"] = {
373031,
},
["S.U.P.R.E.M.E."] = {
373061,
},
["Fouet de corde"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Absorption des éléments"] = {
373160,
},
["Appareil didactique"] = {
373230,
},
["Coup de poing du dragon sacré"] = {
373235,
397648,
397650,
397652,
},
["Lien de glace"] = {
373239,
397258,
397261,
397262,
},
["Potentiel fatidique"] = {
373264,
},
["Destinée fatidique"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Camoufleur 54 défectueux"] = {
373351,
},
["Essence d’eau concentrée"] = {
373463,
},
["Fusion des fragments de flamme"] = {
373564,
},
["Drain de granule temporel"] = {
373569,
},
["Souffle emprunté"] = {
373629,
},
["Magmammouth loyal"] = {
373859,
},
["Bénédiction de Tyr"] = {
394716,
},
["Libellonne apprivoisée"] = {
374032,
},
["Libellonne d’azur"] = {
374034,
},
["Libellonne verdoyante"] = {
374048,
},
["Frôle-sable conféré"] = {
374071,
},
["Dracamandre antique"] = {
374090,
},
["Dracamandre écalorail"] = {
374097,
},
["Dracamandre cuir-tempête"] = {
374098,
},
["Roussesillon"] = {
374138,
},
["Coquillack"] = {
374155,
},
["Gastéromentaire baveux"] = {
374157,
},
["Escarmonde pugnace"] = {
374162,
},
["Mammouth fouisseur conféré"] = {
374172,
},
["Mammouth moussu"] = {
374194,
},
["Porteur marche-plaine"] = {
374196,
},
["Peau-roche de bât d’explorateur"] = {
374204,
},
["Frisson des profondeurs"] = {
374233,
},
["Purification de Tyr"] = {
374243,
},
["Lizi, piétineuse échine-de-tonnerre"] = {
374247,
},
["Trotte-bois agité"] = {
374263,
},
["Magmammouth déchaîné"] = {
374275,
},
["Magmammouth reconstitué"] = {
374278,
},
["Rubis régalien ingénieux"] = {
374437,
},
["Saphir zen mystique"] = {
374438,
},
["Émeraude énergisée chatoyante"] = {
374439,
},
["Onyx fracturé de sensei"] = {
374440,
},
["Ambre d’éternité solide"] = {
374441,
},
["Alexstraszite ingénieuse"] = {
374442,
},
["Alexstraszite de sensei"] = {
374443,
},
["Alexstraszite étincelante"] = {
374444,
},
["Alexstraszite mortelle"] = {
374445,
},
["Malygite étincelante"] = {
374446,
},
["Malygite énergisée"] = {
374447,
},
["Malygite zen"] = {
374448,
},
["Malygite orageuse"] = {
374449,
},
["Ysémeraude ingénieuse"] = {
374450,
},
["Ysémeraude effilée"] = {
374453,
},
["Ysémeraude énergisée"] = {
374454,
},
["Ysémeraude véloce"] = {
374455,
},
["Neltharite de sensei"] = {
374456,
},
["Neltharite effilée"] = {
374457,
},
["Neltharite zen"] = {
374458,
},
["Neltharite fracturée"] = {
374459,
},
["Nozdorite dentelée"] = {
374460,
},
["Nozdorite puissante"] = {
374461,
},
["Nozdorite surpuissante"] = {
374462,
},
["Nozdorite stable"] = {
374463,
},
["Diamant insondable gravé"] = {
374465,
},
["Diamant insondable féroce"] = {
374467,
},
["Diamant insondable habile"] = {
374468,
},
["Test de l’orbe de pierre primordiale"] = {
374469,
},
["Diamant insondable resplendissant"] = {
374470,
},
["Monture de médaillon stratifiée"] = {
374472,
},
["Fermoir chatoyant"] = {
374475,
},
["Fiole draconique"] = {
374477,
},
["Lentille sans monture"] = {
374478,
},
["Pierre luisante"] = {
374480,
},
["Sable de séchage"] = {
374483,
},
["Idole de la Lieuse-de-Vie"] = {
374486,
376642,
},
["Idole du Tisse-sort"] = {
374488,
376640,
},
["Idole de la Rêveuse"] = {
374490,
376638,
},
["Idole du Gardeterre"] = {
374493,
376636,
},
["Pendentif des périls imminents"] = {
374494,
},
["Amulette du combattant écarlate sertie de joyaux"] = {
374495,
},
["Chevalière du combattant écarlate sertie de joyaux"] = {
374496,
},
["Chevalière de perception des Titans"] = {
374497,
},
["Anneau-sablier"] = {
374498,
376300,
},
["Jonc élémentaire"] = {
374499,
375323,
},
["Sautoir de protection"] = {
374501,
375218,
},
["Sculpture de narcissique"] = {
374502,
376585,
},
["Gravure rouge revitalisante"] = {
374506,
376020,
},
["Statue du héraut de Tyr"] = {
374508,
376955,
},
["Piñata djaradine"] = {
374509,
376953,
377084,
377085,
},
["Jeune dragonnet rubis orné de joyaux"] = {
374510,
375711,
},
["Jeune dragonnet d’émeraude orné de joyaux"] = {
374511,
375712,
},
["Jeune dragonnet de saphir orné de joyaux"] = {
374512,
375709,
},
["Jeune dragonnet d’ambre orné de joyaux"] = {
374516,
375710,
},
["Prisme de projection"] = {
374518,
374957,
},
["Offrande de joyaux"] = {
374522,
},
["Prisme convergent"] = {
374525,
376088,
},
["Verres bifocaux pour gros caractères"] = {
374530,
},
["Loupe pour gaucher"] = {
374531,
},
["Lunettes de joaillerie en onyx fracturé"] = {
374532,
},
["Focalisateur chromatique"] = {
374537,
},
["Verres trifocaux pour petits caractères"] = {
374538,
},
["Loupe de magnification magnifique des marges"] = {
374540,
},
["Lunettes de joaillerie en alexstraszite"] = {
374542,
},
["Focalisateur résonant"] = {
374543,
},
["Vision de la Rêveuse"] = {
374547,
},
["Gloire du vigilant"] = {
374548,
},
["Trésor du Gardeterre"] = {
374549,
},
["Patience de garde-temps"] = {
374550,
},
["Cœur de Dragon orné de joyaux"] = {
374551,
},
["Harmonie élémentaire"] = {
374553,
},
["Fumigateur"] = {
374604,
},
["Créer une reproduction de la tablette"] = {
374629,
},
["Scout"] = {
374678,
},
["Polatouche perdu dans le temps"] = {
374710,
},
["Pistache"] = {
374734,
},
["Esprit des marées"] = {
374751,
},
["Esprit de poussière"] = {
374755,
},
["Esprit flamboyant"] = {
374840,
},
["Esprit de trombe"] = {
374883,
},
["Grommelie"] = {
374887,
},
["Moustrèke"] = {
374889,
},
["Bien le plus précieux"] = {
374893,
},
["Cabot"] = {
374895,
471907,
},
["Sourire béat"] = {
374906,
},
["Lier la clé mythique au donjon Quais de Fer"] = {
374925,
},
["Lier la clé mythique au donjon Dépôt de Tristerail"] = {
374926,
},
["Forgetempête"] = {
381698,
},
["Monsieur Pouêt"] = {
374998,
},
["Flamme spectrale"] = {
375035,
},
["Tome troublant"] = {
375036,
},
["Rosanache"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Skroful"] = {
375047,
},
["Lunettes « strass »"] = {
375063,
},
["Phénix ailes-à-vœux"] = {
375084,
},
["Cendrel"] = {
375085,
},
["Gérald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Masque résistant du combattant écarlate"] = {
375126,
},
["Plastron résistant du combattant écarlate"] = {
375127,
},
["Chausses résistantes du combattant écarlate"] = {
375128,
},
["Protège-épaules résistants du combattant écarlate"] = {
375129,
},
["Gants résistants du combattant écarlate"] = {
375130,
},
["Bottes résistantes du combattant écarlate"] = {
375131,
},
["Bandelettes résistantes du combattant écarlate"] = {
375132,
},
["Ceinture résistante du combattant écarlate"] = {
375133,
},
["Capuche adamantine du combattant écarlate"] = {
375134,
},
["Cotte de mailles adamantine du combattant écarlate"] = {
375135,
},
["Jambières adamantines du combattant écarlate"] = {
375136,
},
["Épaulettes adamantines du combattant écarlate"] = {
375137,
},
["Gantelets adamantins du combattant écarlate"] = {
375138,
},
["Bottines adamantines du combattant écarlate"] = {
375139,
},
["Crispins adamantins du combattant écarlate"] = {
375140,
},
["Ceinturon adamantin du combattant écarlate"] = {
375141,
},
["Bottes d’expulsion visqueuses"] = {
375142,
},
["Bottillons en épines toxiques"] = {
375143,
},
["Cape d’alliance en fourrure chaude"] = {
375144,
},
["Bandelettes d’esprit antique"] = {
375145,
},
["Faiseurs de boules de neige"] = {
375146,
},
["Corde de bibelots spirituels"] = {
375147,
},
["Chaperon d’esprit ardent"] = {
375148,
},
["Bottillons de compensation ardents"] = {
375149,
},
["Croquenots envenimés"] = {
375150,
},
["Bottines grêle-de-pierre acides"] = {
375151,
},
["Lasso d’esprit du vent"] = {
375152,
},
["Ruisseleuses de rosée ancestrales"] = {
375153,
},
["Poignes de rêne écailleuses"] = {
375154,
},
["Bottes de sursis ardentes"] = {
375155,
},
["Heaume de mailles ardent"] = {
375156,
},
["Garde-jambes d’alliance de la khan Sansok"] = {
375157,
},
["Ornements de croc"] = {
377708,
},
["Renfort d’armure gelé"] = {
375161,
},
["Renfort d’armure féroce"] = {
375162,
},
["Tente gnolle"] = {
375171,
},
["Pouf rohart"] = {
375172,
376751,
},
["Peau ardente"] = {
375176,
},
["Écailles ardentes"] = {
375180,
},
["Composition florale de luxe"] = {
375189,
},
["Sac à dos renforcé"] = {
375190,
},
["Chapeau de virtuose en piégeage"] = {
375191,
},
["Tablier resplendissant"] = {
375192,
},
["Gants antichocs"] = {
375193,
},
["Blouse ouvragée"] = {
375194,
},
["Tablier ignifuge de forge"] = {
375195,
},
["Chapeau d’alchimiste expert"] = {
375196,
},
["Capuche flamboyante"] = {
381424,
},
["Pétale"] = {
375223,
},
["Dracamandre perdue dans le temps"] = {
375235,
},
["Dracamandre rose"] = {
375242,
},
["Tranchant gravé"] = {
375293,
},
["Flacon d’eau"] = {
375295,
},
["Ailes portatives de la Griffe noire"] = {
375298,
},
["Caneton colvert"] = {
375312,
},
["Couac-E"] = {
375321,
382332,
},
["Canard smaragdin"] = {
375344,
},
["Canard perdu dans le temps"] = {
375355,
},
["Pierre de foyer de marcheur du temps"] = {
375357,
},
["Tremble-terre"] = {
375366,
},
["Anneau d’humeur merveilleux"] = {
375369,
},
["Second-sabot"] = {
375378,
},
["Trousse de secours"] = {
375381,
},
["Nicheur plume-noire"] = {
375413,
},
["Vive-plume"] = {
375448,
},
["Rongebois nage-dos"] = {
375473,
},
["Somnius"] = {
414994,
},
["Vents enchantés"] = {
375497,
},
["Bosko"] = {
375499,
},
["Emmah"] = {
375511,
},
["Patos"] = {
375536,
},
["Bérylion"] = {
375553,
},
["Poulain vorquin perdu dans le temps"] = {
375567,
},
["Lancer de râteau"] = {
375570,
},
["Pallibrius"] = {
414979,
},
["Magie bleue bouillonnante"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Tourmentin primordial"] = {
375713,
},
["Appât à maquereau ventrécaille"] = {
375779,
},
["Appât à piranha mille-morsures"] = {
375781,
},
["Appât à tête-de-Dragon temporel"] = {
375784,
},
["Appât à poisson-hérisson céruléen"] = {
375785,
},
["Lapis cristallin"] = {
375845,
},
["Jarre à insectes de Keshki"] = {
375855,
},
["Carte au trésor : les rivages de l’Éveil"] = {
375918,
},
["Carte au trésor : Thaldraszus"] = {
375920,
},
["Carte au trésor : la travée d’Azur"] = {
375926,
},
["Phéromones en bouteille"] = {
375935,
},
["Putréfaction"] = {
1245051,
1245055,
1253222,
},
["Bague de nouveau départ"] = {
376233,
},
["Invocation de Basilton"] = {
376302,
},
["Cor de puissance"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Chaperon de déferlement temporel"] = {
376492,
},
["Amict des bleus"] = {
376493,
387144,
},
["Liens de gesticulation ardents"] = {
376494,
},
["Jambards des possibles ardents"] = {
376495,
387307,
},
["Semelles de Dragon bleu"] = {
376496,
383200,
},
["Garde-poignets de dilatation temporelle alliés"] = {
376497,
},
["Mules en trame-d’azur"] = {
376501,
},
["Écharpe en étoffe-du-temps"] = {
376505,
},
["Pelisse du combattant écarlate en trame-sauvage"] = {
376519,
},
["Tunique du combattant écarlate en trame-sauvage"] = {
376520,
},
["Bottines du combattant écarlate en trame-sauvage"] = {
376521,
},
["Gants du combattant écarlate en trame-sauvage"] = {
376522,
},
["Chaperon du combattant écarlate en trame-sauvage"] = {
376523,
},
["Jambières du combattant écarlate en trame-sauvage"] = {
376524,
},
["Protège-épaules du combattant écarlate en trame-sauvage"] = {
376525,
},
["Écharpe du combattant écarlate en trame-sauvage"] = {
376526,
},
["Poignets du combattant écarlate en trame-sauvage"] = {
376527,
},
["Sac d’expédition en trame-d’azur"] = {
376529,
},
["Bannière d’exploration en herboristerie"] = {
376531,
387218,
387255,
387257,
},
["Bannière d’exploration en géologie"] = {
376532,
387911,
387935,
387937,
},
["Chiffon de polissage chatoyant"] = {
376534,
},
["Fil de broderie chromatique"] = {
376536,
},
["Fil de broderie scintillant"] = {
376537,
},
["Fil ensorcelé chatoyant"] = {
387284,
387285,
387286,
},
["Fil ensorcelé gelé"] = {
376539,
387291,
387293,
387294,
},
["Fil ensorcelé temporel"] = {
376540,
387295,
387296,
387298,
},
["Doublure en soie bleue"] = {
376541,
387335,
},
["Bandelettes de bronze"] = {
376542,
396442,
},
["Robe de virtuose en alchimie en trame-sauvage"] = {
376544,
},
["Toque de virtuose en trame-sauvage"] = {
376548,
},
["Chapeau de virtuose en enchantement en trame-sauvage"] = {
376550,
},
["Coiffe de virtuose en pêche en trame-sauvage"] = {
376552,
},
["Chapeau de virtuose en jardinage en trame-sauvage"] = {
376554,
},
["Rouleau de trame-sauvage ardente"] = {
376559,
},
["Sac de composants en étoffe-du-temps"] = {
376561,
},
["Maniement de ciseaux de couture en draconium"] = {
376563,
},
["Maniement de ciseaux de couture en khaz’gorite"] = {
376564,
},
["Canard en peluche"] = {
376565,
},
["Linceul lugubre"] = {
376566,
383503,
},
["Coussin de voyage temporel"] = {
376567,
387288,
},
["Coussin de froid"] = {
376568,
387381,
},
["Tente d’exploration de l’expédition du Dracaret"] = {
376570,
},
["Diamant insondable combiné"] = {
376582,
},
["Arcanobombe"] = {
376600,
},
["Garde-bras du combattant écarlate en draconium"] = {
376617,
},
["Cuirasse du combattant écarlate en draconium"] = {
376618,
},
["Gantelets du combattant écarlate en draconium"] = {
376619,
},
["Grèves du combattant écarlate en draconium"] = {
376620,
},
["Heaume du combattant écarlate en draconium"] = {
376621,
},
["Espauliers du combattant écarlate en draconium"] = {
376622,
},
["Solerets du combattant écarlate en draconium"] = {
376623,
},
["Sangle du combattant écarlate en draconium"] = {
376624,
},
["Pomme aigre"] = {
376662,
},
["Perchoir d’ohuna"] = {
376664,
},
["Bouclier de magma"] = {
379420,
},
["Croc coloré d’Ekrazathal"] = {
376801,
},
["Élixir de bravoure"] = {
376814,
},
["Application de renfort d’armure gelé"] = {
376819,
376845,
376847,
},
["Application de renfort d’armure féroce"] = {
376822,
376844,
376848,
},
["Application de renfort d’armure renforcé"] = {
376839,
376843,
376849,
},
["Répandre la terre"] = {
376868,
},
["Loutro"] = {
376873,
},
["Loutrèke éclaireuse brune"] = {
376875,
},
["Cage d’âme élémentaire"] = {
376878,
},
["Loutrèke de marchand ivoire"] = {
376879,
},
["Loutrèke éclaireuse jaune"] = {
376880,
},
["Loutrèke d’avant-garde conférée"] = {
376898,
},
["Loutrèke de guerre brune"] = {
376910,
},
["Loutrèke porteuse de loutremonde"] = {
376912,
},
["Loutrèke de guerre jaune"] = {
376913,
},
["Boule de neige magique"] = {
393620,
},
["Lancer d’élémentaire d’eau en bouteille"] = {
376948,
},
["Activation de la carte : canopée de l’Apogée"] = {
376949,
},
["Drake du gladiateur écarlate"] = {
377071,
},
["Célérité de l’arpente-horizon"] = {
393762,
},
["Montée draconique"] = {
377178,
421948,
},
["Repos restauré"] = {
377229,
},
["Prototype d’armature de caparaçon régalien"] = {
377280,
},
["Prototype d’armature de caparaçon d’exploration"] = {
377281,
},
["Notes de l’armurier nokhud"] = {
377327,
},
["Ourson griffe-neige"] = {
377361,
},
["Tortue insectivore"] = {
377392,
},
["Crabe de saphir"] = {
377407,
},
["Morserpent rayé"] = {
377417,
},
["Sautilleuse rosée"] = {
377423,
},
["Insigne des flammes"] = {
377449,
394393,
},
["Frimasphère invoquée"] = {
377450,
396391,
},
["Icône d’Incarnation murmurante"] = {
377452,
},
["Faveur de la Mange-tempêtes"] = {
377453,
382092,
},
["Rubis grondant"] = {
377454,
},
["Piège mortel sang-de-glace"] = {
377455,
},
["Voie des courants contrôlés"] = {
377456,
},
["Maint-totem magistral"] = {
377457,
},
["Promesse de la garde-couvée"] = {
377462,
382280,
},
["Morneflamme psychotique"] = {
377463,
394954,
},
["Invocation désespérée"] = {
377464,
377465,
},
["Tempête malveillante"] = {
377466,
},
["Jonc porte-bonheur ridiculement luxueux"] = {
377638,
},
["Placement de piège à canard"] = {
377679,
},
["Mine rampante recyclée"] = {
377690,
},
["Fabriquer un piège"] = {
377752,
},
["Donner une baie résurgente"] = {
377869,
},
["Figurine kalu’ak"] = {
377804,
377823,
378091,
378092,
},
["Lancer un piège"] = {
377852,
},
["Lave gelée"] = {
377892,
},
["Pointeur de Gulchak"] = {
377953,
},
["Binocles à double foyer"] = {
377960,
},
["Barrière arcanique"] = {
378019,
},
["Crochet arcanique"] = {
378061,
},
["Chocolat de poche"] = {
378093,
},
["Ralliement victorieux"] = {
378134,
},
["Fusées bondissantes volées"] = {
378171,
},
["Intoxication"] = {
378758,
},
["Aide d’esprit ancien"] = {
378225,
},
["Ténacité de Basran"] = {
378233,
398064,
},
["Réessayer"] = {
378452,
},
["Fondant au chocolat"] = {
378302,
},
["Inspiration sauvage"] = {
378315,
},
["Pourriture façonnée"] = {
378391,
},
["Sous une couche de gelée"] = {
378423,
379011,
},
["Faveur brise-monde"] = {
378461,
},
["Trait de Titan"] = {
378733,
},
["Capture de proto-drake"] = {
378778,
},
["Rêve lucide"] = {
378935,
},
["Breuvage draconique finement vieilli"] = {
379076,
},
["Épines vigoureuses"] = {
379396,
379422,
},
["Puissant venin"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Forgepierre d’épaulières du caveau"] = {
380183,
},
["Forgepierre de plastron du caveau"] = {
380184,
},
["Forgepierre de gantelets du caveau"] = {
380185,
},
["Forgepierre de jambières du caveau"] = {
380186,
},
["Forgepierre de heaume du caveau"] = {
380187,
},
["Froid absolu"] = {
380717,
381064,
},
["Parchemin de ventes"] = {
381258,
384486,
384487,
385197,
},
["Enseigne d’artisanat"] = {
381262,
381547,
},
["Flasque de dextérité rapide gazéifiée"] = {
381264,
381270,
393689,
393692,
},
["Griffe courbe d’Arrache-mort"] = {
381274,
},
["Tambours en peau farouche"] = {
381301,
},
["Eaux des cascades"] = {
381304,
},
["Montage de tente gnolle"] = {
398159,
},
["Maîtriser l’énergie"] = {
381319,
},
["Agrégat de sel gemme"] = {
381363,
},
["Assortiment d’épices exotiques"] = {
381364,
},
["Pomme de terre doublement cuite"] = {
381365,
},
["Canard au fromage"] = {
381367,
},
["Terrine de maquereau"] = {
381368,
},
["Probablement des protéines"] = {
381369,
},
["Chaudrée de palourde aigre-douce"] = {
381370,
},
["Petit-déjeuner des champions draconiques"] = {
381371,
},
["Salade d’accompagnement"] = {
381373,
},
["Couteau de cuisine incroyablement tranchant"] = {
381375,
},
["Cornet de neige"] = {
381376,
382729,
},
["Muffin onctueux"] = {
381377,
382761,
},
["Gâteau festif"] = {
381378,
382880,
},
["Friandise pour oisillon savoureuse"] = {
381380,
382909,
},
["Bave de Dragon délicieuse"] = {
381382,
},
["Thé poissonneux"] = {
381383,
},
["Steaks de bufflacien calcinés"] = {
381385,
},
["Œufs de basilic brouillés"] = {
381386,
},
["Kébab de mammouth aux trois épices"] = {
381388,
},
["Nourriture d’apparence saine"] = {
381389,
},
["Mort opportune"] = {
381391,
},
["Filet de crocs"] = {
381392,
},
["Surprise aux phalènes aquatiques"] = {
381393,
},
["Poisson en croûte de sel"] = {
381395,
},
["Bâtonnets de poissons combattants"] = {
381396,
},
["Plateau de fruits de mer aux aromates"] = {
381397,
},
["Assortiment de fruits de mer brûlants"] = {
381398,
},
["Froide vengeance"] = {
381399,
},
["Coupe-langue mille-arrêtes"] = {
381400,
},
["Grande mer céruléenne"] = {
381402,
},
["Bavette de bruffalon braisée"] = {
381403,
},
["Pique-nique champêtre"] = {
381404,
},
["Suprême de canard rôti"] = {
381407,
},
["Hachis de salaisons"] = {
381411,
},
["Gâteau de la chance fatidique"] = {
381412,
},
["Ragoût consistant de Yusa"] = {
381413,
382423,
},
["Révérence de Gral"] = {
381415,
},
["Vénération de Gral"] = {
381417,
},
["Dévotion de Gral"] = {
381418,
},
["Montagne de mets draconiques"] = {
381420,
},
["Fragment de lance éruptive"] = {
381471,
381484,
},
["Télix le Cornetonnerre"] = {
381529,
},
["Accélération de montre de gousset"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Écaille de magmammouth muté"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Pierre de protection ancestrale"] = {
381734,
},
["Dragonnets obéissants"] = {
381736,
},
["Butin de Neltharus"] = {
381766,
381768,
},
["Prototype de caparaçon régalien achevé"] = {
381848,
},
["Prototype de caparaçon d’exploration achevé"] = {
381849,
},
["Bourboculaire"] = {
381856,
},
["Perte d’inhibition"] = {
381879,
},
["Don de biscuit"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Inhalateur d’âme Zappeur-Gazier"] = {
381924,
387246,
},
["Nébulisateur antinuisible"] = {
392625,
},
["Gangue vitale débordante"] = {
382108,
},
["Idole de putréfaction pure"] = {
388603,
},
["Fusée gnolle frénétique"] = {
382119,
},
["Piège mortel de diamant"] = {
382132,
},
["Appât à créature insaisissable"] = {
382134,
},
["Cor de raid du pays"] = {
382139,
387777,
},
["Suite d’ignescence"] = {
382147,
},
["Faire appel à une bestiole reconnaissante"] = {
382159,
},
["Garde d’auxiliaire"] = {
382161,
},
["Arcanocristallisation"] = {
382307,
},
["Manches rallongées tarabiscotées"] = {
382317,
},
["Garde-poignets inutilement complexes"] = {
382318,
},
["Crispins compliqués"] = {
382319,
},
["Protections de poignet difficiles"] = {
382320,
},
["Dézingueur"] = {
382321,
},
["Charge de déconstruction primordiale"] = {
382322,
384382,
},
["Grenade gluante"] = {
382323,
384141,
392612,
392613,
},
["Bricolage : souffle de Neltharion"] = {
382324,
},
["Pignon pour projectile à propulsion"] = {
382325,
385775,
},
["Scanner thermique à haute intensité"] = {
382326,
386152,
386153,
386154,
},
["Fagot de feux d’artifice"] = {
382327,
},
["É.G.I.D.E."] = {
382328,
},
["Canne à pêche en khaz’gorite"] = {
382329,
},
["Contenant à combustion de créature"] = {
382330,
386690,
386835,
386837,
},
["C.O.U.A.C."] = {
382331,
386279,
},
["Grenade de distorsion collante"] = {
382333,
384534,
384607,
384608,
},
["Bricolage : tourelle d’alarme"] = {
382334,
},
["Fusée d’artifice verte"] = {
382335,
383731,
},
["A.I.D.E."] = {
382336,
},
["Atelier de bricolage portable"] = {
382337,
384908,
},
["Paillasse d’alchimie portable"] = {
382338,
384907,
},
["Sacoche de minerai sans fond de tourbebourbe"] = {
382339,
},
["Ciseaux de couture à ressort en khaz’gorite"] = {
382340,
},
["Casque de havage en khaz’gorite"] = {
382341,
},
["Pinces de lapidaire en khaz’gorite"] = {
382342,
},
["Déplaceur gravitationnel"] = {
382343,
384495,
384515,
384518,
},
["Bricolage : circuit conducteur"] = {
382344,
},
["Fils reliés aléatoirement"] = {
382346,
},
["Suralimenteur surchargé"] = {
382348,
},
["Unité de prévention des défaillances critiques"] = {
382349,
384341,
},
["Interrupteur de sûreté calibré"] = {
382350,
},
["Chargeur de fléchettes curatives"] = {
382351,
415446,
},
["Bouton « J’ai gagné » Mod. 10"] = {
382353,
384068,
},
["Caisse au cliquetis suspect"] = {
382354,
},
["Contenant à combustion de créature EV-Lan"] = {
382355,
386839,
386841,
386843,
},
["Déplaceur gravitationnel EV-Lan"] = {
382356,
386582,
386585,
386588,
},
["Charge de déconstruction primordiale EV-Lan"] = {
382357,
386521,
},
["Caisse étrangement silencieuse"] = {
382358,
},
["Bricolage : supercycl-o-tron"] = {
382359,
},
["Rouage tranchant"] = {
382361,
},
["Rouage cliquetant rapidement"] = {
382362,
},
["Rouage soigneusement réglé"] = {
382363,
},
["Rouage tous usages"] = {
382364,
},
["Roquettes parfaitement sûres"] = {
382365,
386243,
386245,
386246,
},
["Pile d’aiguilles infinie"] = {
382366,
386252,
386254,
386255,
},
["Générateur de trou de wyrm : îles aux Dragons"] = {
382367,
},
["Émetteur de précipitations centralisées"] = {
382368,
},
["Émulateur environnemental"] = {
382369,
},
["Lunettes à glousser"] = {
382370,
384585,
},
["Binocles de qualité garantie"] = {
382383,
},
["Lunettes de voyage"] = {
382384,
},
["Myoptiques pénétrantes"] = {
382385,
},
["Bésicles stabilisées de factionnaire"] = {
382386,
},
["P.A.N. x2"] = {
382387,
},
["Lentilles oculaires légères"] = {
382388,
},
["Projecteurs de vision périphérique"] = {
382389,
},
["Optiques oscillantes d’exploration"] = {
382390,
},
["Jumelles de campagne"] = {
382391,
},
["Casque de havage en draconium"] = {
382392,
},
["Sacoche de minerai sans fond de carcan-de-pierre"] = {
382393,
},
["Canne à pêche en draconium"] = {
382394,
},
["Pinces de lapidaire en draconium"] = {
382395,
},
["Ciseaux de couture à ressort en draconium"] = {
382396,
},
["Samophlange avec boîtier en draconium"] = {
382397,
},
["Amplificateur cérébral en draconium"] = {
382398,
},
["Samophlange avec boîtier en khaz’gorite"] = {
382399,
},
["Amplificateur cérébral en khaz’gorite"] = {
382400,
},
["Bricolage : déplaceur planaire"] = {
382401,
},
["Kaléidoscope gyroscopique"] = {
382402,
},
["Fusée d’artifice bleue"] = {
382403,
383728,
},
["Fusée d’artifice rouge"] = {
382404,
383730,
},
["Pisto-bottes draconiques"] = {
382405,
},
["Museleur neural Mod. III"] = {
382407,
384129,
},
["Recalibrateur atomique"] = {
382408,
384911,
},
["Froid éveillé"] = {
382414,
},
["Danse revigorante"] = {
382415,
384615,
},
["Grand banquet des Kalu’aks"] = {
382427,
},
["Bocal de gelée excédentaire"] = {
382452,
},
["Brasier fumant"] = {
382455,
},
["Satiété"] = {
1239149,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Énergie du fruit du Dragon"] = {
392721,
},
["Rejeton tremble-toile"] = {
382811,
},
["Boîte de cartes écailles-de-bronze"] = {
382913,
},
["Suite de Sombrelune : Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Palourde à piquants émoussés"] = {
383026,
},
["Pack de cartes de Sombrelune"] = {
383058,
},
["Préparer une montagne de mets draconiques"] = {
383063,
},
["Sieste réconfortante"] = {
383065,
},
["Conférer des techniques de la ligne"] = {
383077,
},
["Marmite maruuk"] = {
383081,
},
["Appât à phalène aquatique alifère"] = {
383093,
},
["Appât à dorade nageoire-des-îles"] = {
383095,
},
["Amplificateur arcanique azur"] = {
383166,
},
["Fer porte-bonheur"] = {
383169,
},
["Carapace personnelle"] = {
383188,
},
["« Rafraîchissement »"] = {
383213,
},
["Canot rohart"] = {
383268,
},
["Boîte de suite de Sombrelune : Inferno"] = {
383325,
},
["Boîte de cartes écailles-de-braise"] = {
383333,
},
["Boîte de cartes écailles-d’azur"] = {
383336,
},
["Boîte de cartes écailles-de-jais"] = {
383337,
},
["Boîte de cartes écailles-de-sagesse"] = {
383339,
},
["Rétrélicieux de Tourbagaz"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Truffe sauvage"] = {
392749,
},
["Monceau de cartes : îles aux Dragons"] = {
383512,
},
["Traité d’herboristerie draconique"] = {
383515,
},
["Traité de minage draconique"] = {
383516,
},
["Traité de forge draconique"] = {
383517,
},
["Traité de travail du cuir draconique"] = {
383519,
},
["Traité de couture draconique"] = {
383520,
},
["Traité d’alchimie draconique"] = {
383522,
},
["Traité d’enchantement draconique"] = {
383523,
},
["Traité de joaillerie draconique"] = {
383524,
},
["Rune stridulante"] = {
383525,
385330,
396147,
396148,
},
["Rune bourdonnante"] = {
383527,
385325,
385326,
385327,
},
["Rune hurlante"] = {
383529,
385575,
385576,
385577,
},
["Écorce tordue runique"] = {
383530,
},
["Rune refroidie"] = {
383531,
},
["Cachet écailles-d’azur"] = {
383533,
},
["Cachet écailles-de-sagesse"] = {
383534,
},
["Cachet écailles-de-braise"] = {
383535,
},
["Cachet écailles-de-bronze"] = {
383536,
},
["Cachet écailles-de-jais"] = {
383538,
},
["Compendium d’exploration du Cœur"] = {
383539,
},
["Codex des îles crépitant"] = {
383540,
},
["Pilier illuminé des îles"] = {
383541,
},
["Pilier cinétique des îles"] = {
383542,
},
["Bâton de surveillance en écorce tordue"] = {
383543,
},
["Bâton de migration en écorce tordue"] = {
383544,
},
["Bâton d’exploration chevronnée"] = {
383545,
},
["Rune de Vantus : caveau des Incarnations"] = {
383546,
384154,
384248,
384306,
},
["Plume de calligraphe attachée"] = {
383547,
},
["Plume de calligraphe resplendissante"] = {
383548,
},
["Spatule d’alchimie robuste"] = {
383549,
},
["Spatule d’alchimie brillante"] = {
383550,
},
["Rouleau à pâtisserie lisse"] = {
383551,
},
["Rouleau à pâtisserie splendide"] = {
383552,
},
["Missive draconique de l’aurore"] = {
383554,
},
["Missive draconique de la poussée de fièvre"] = {
383555,
},
["Missive draconique des Éclats-de-feu"] = {
383556,
},
["Missive draconique de l’harmonie"] = {
383560,
},
["Missive draconique des Incomparables"] = {
383561,
},
["Missive draconique de la prestelame"] = {
383562,
},
["Chance flamboyante"] = {
383563,
},
["Encre brunie"] = {
383791,
},
["Parchemin d’illusion : projectile de magma"] = {
383565,
},
["Parchemin d’illusion : torrent aquatique"] = {
383567,
},
["Parchemin d’illusion : brise tournoyante"] = {
383569,
},
["Parchemin d’illusion : jaillissement arcanique"] = {
383570,
},
["Parchemin d’illusion : vent glaçant"] = {
383571,
},
["Parchemin d’illusion : bouclier anti-sort"] = {
383572,
},
["Parchemin d’illusion : orbe d’ombre"] = {
383573,
},
["Drake-sauvage des falaises : tête conique"] = {
383574,
},
["Drake-sauvage des falaises : crinière rousse"] = {
383575,
},
["Drake-sauvage des falaises : tête à trois cornes"] = {
383576,
},
["Drake des hautes-terres : poils noirs"] = {
383577,
},
["Drake des hautes-terres : tête épineuse"] = {
383578,
},
["Drake des hautes-terres : nuque épineuse"] = {
383579,
},
["Proto-drake renouvelé : livrée de prédateur"] = {
383580,
},
["Proto-drake renouvelé : cornes bovines"] = {
383581,
},
["Proto-drake renouvelé : crête épineuse"] = {
383582,
},
["Vélocidrake vogue-vents : fourrure noire"] = {
383583,
},
["Vélocidrake vogue-vents : tête épineuse"] = {
383584,
},
["Vélocidrake vogue-vents : ébouriffé"] = {
383585,
},
["Proto-drake renouvelé : armure de couleur argent et bleu"] = {
383586,
},
["Proto-drake renouvelé : armure de couleur acier et jaune"] = {
383587,
},
["Contrat : Roharts iskaariens"] = {
383588,
},
["Contrat : concordat de Valdrakken"] = {
383590,
},
["Contrat : Centaures maaruks"] = {
383591,
},
["Contrat : consortium d’artisanat"] = {
383592,
},
["Contrat : expédition du Dracaret"] = {
383593,
384468,
384469,
384470,
},
["ARRACHER LA COLONNE"] = {
383611,
},
["Chevalet d’artiste"] = {
384131,
},
["Bouteille de vents tournoyants"] = {
383751,
},
["Traité de calligraphie draconique"] = {
383759,
},
["Flamme de vie libérée"] = {
383761,
},
["Boîte de suite de Sombrelune : Frimas"] = {
383767,
},
["Boîte de suite de Sombrelune : Danse"] = {
383770,
},
["Boîte de suite de Sombrelune : Veille"] = {
383772,
},
["Énigme d’Algeth’ar"] = {
383781,
},
["Encre flamboyante"] = {
383786,
},
["Encre florissante"] = {
383787,
},
["Encre sereine"] = {
383788,
},
["Chevauche-tempête"] = {
383789,
},
["Encre cosmique"] = {
383790,
},
["Sifflet d’entraînement d’émeraude"] = {
383798,
398396,
},
["Coquille de Dragonnet rubis"] = {
383812,
389843,
},
["Prisme du domaine des songes"] = {
383815,
},
["Boussole de Papy Broussard"] = {
383817,
},
["Traité d’ingénierie draconique"] = {
383844,
},
["Rageplume furieuse"] = {
383920,
},
["Un lien de flammes et de braises"] = {
383926,
},
["Torche de voyage en fer"] = {
383929,
},
["Globe de glace tranchante"] = {
383931,
388931,
433824,
},
["Cœur d’eau palpitant"] = {
383934,
432692,
},
["Pouvoir déclinant"] = {
383941,
},
["Équipement des jeux draconiques"] = {
383950,
386692,
},
["Piments zandali crus"] = {
384009,
},
["Supercycl-o-tron"] = {
384044,
454749,
},
["Déplaceur planaire"] = {
384081,
454748,
},
["Tourelle d’alarme"] = {
384098,
454747,
},
["Compas de cartographe"] = {
384112,
},
["Tranche-tempête"] = {
384113,
},
["Souffle des plaines"] = {
384163,
},
["Pointe de flèche de chasseuse shikaar"] = {
384191,
},
["Chagrin d’émeraude"] = {
384270,
},
["Fusée d’artifice noire"] = {
384310,
384313,
},
["Fusée d’artifice bronze"] = {
384311,
384314,
},
["Contrat : Consortium d’artisanat"] = {
384317,
384320,
384321,
},
["Fusibles de sécurité pour bricolage"] = {
384338,
},
["Accumulation statique"] = {
391612,
},
["Contrat : Roharts"] = {
384459,
384460,
384461,
},
["Contrat : Valdrakken"] = {
384462,
384463,
384464,
},
["Contrat : Centaures"] = {
384465,
384466,
384467,
},
["Tube de condensateur à ressort"] = {
384489,
384491,
},
["Bénédiction du gardien"] = {
384532,
},
["Trompette de Taïvan"] = {
384539,
},
["Bourrasques mortelles"] = {
384580,
},
["Sang de la garde du khanat"] = {
384594,
},
["Statue de dragon ornée"] = {
384614,
},
["Consommer les gangues"] = {
384636,
},
["Braises ardentes de Kyrakka"] = {
384649,
},
["Écaille durable de Granyth"] = {
384661,
433000,
434064,
},
["Bouclier anti-sort illusoire"] = {
384710,
},
["Parchemin de sort illusoire : projectile de magma"] = {
384711,
},
["Lancer de l’herbe à chat"] = {
384825,
},
["Sacoche sans fond du Reliquaire"] = {
384849,
},
["?Époussetage"] = {
384855,
},
["Parchemin d’illusion : charme d’amour"] = {
384869,
},
["Oreiller violet doux"] = {
384870,
},
["Oreiller plat du Reliquaire"] = {
384871,
},
["Petit oreiller triangulaire"] = {
384872,
},
["Marmousi gris"] = {
384874,
},
["Bannière de la Ligue des explorateurs"] = {
384875,
},
["Bannière du Reliquaire"] = {
384876,
},
["Ensemble : armure de l’expéditionnaire notoire en étoffe"] = {
384877,
},
["Ensemble : armure de l’expéditionnaire notoire en cuir"] = {
384878,
},
["Ensemble : cottes de mailles de l’expéditionnaire notoire"] = {
384879,
},
["Ensemble : armure de plaques de l’expéditionnaire notoire"] = {
384880,
},
["Lettre de change"] = {
384890,
},
["Défibrillateur d’un réalisme saisissant"] = {
384895,
384902,
384903,
},
["Chance florissante"] = {
384948,
},
["Chance sereine"] = {
384949,
},
["Vorquin gardien"] = {
384963,
},
["École de terrain"] = {
385071,
},
["Invocation d’émulateur environnemental"] = {
385085,
},
["Vorquin majestueux cuirassé"] = {
385115,
},
["Vorquin marche-ligne cuirassé"] = {
385131,
},
["Vorquin rapide cuirassé"] = {
385134,
},
["Guetteur ohuna conféré"] = {
385260,
},
["Ohuna crépuscaile"] = {
385262,
},
["Jeune zenet"] = {
385266,
},
["Luge magique"] = {
385297,
},
["Plante une tente d’exploration de l’expédition du Dracaret."] = {
398334,
},
["De la place pour un dessert"] = {
385336,
},
["Correcteurs à décharge vitaux"] = {
385404,
},
["Frénésie de brise-drake"] = {
385420,
},
["Création de carte : plaines d’Ohn’ahra"] = {
385500,
},
["Souffle de Neltharion"] = {
385520,
},
["Parchemin de sort illusoire : vent glaçant"] = {
385584,
},
["Parchemin de sort illusoire : jaillissement arcanique"] = {
385585,
},
["Tirer une fusée de signalisation"] = {
385602,
},
["Parchemin de sort illusoire : brise tournoyante"] = {
385615,
},
["Création de carte : Thaldraszus"] = {
385708,
386308,
386311,
},
["Griffe-du-ciel caractérielle"] = {
385738,
},
["Création de carte : rivages de l’Éveil"] = {
385763,
386262,
386268,
391957,
},
["Appliquer un kaléidoscope gyroscopique"] = {
385766,
385768,
385770,
},
["Appliquer un pignon pour projectile à propulsion"] = {
385772,
385773,
},
["Invocation d’émetteur de précipitations centralisées"] = {
385792,
},
["Arc de chasse"] = {
385804,
},
["Invocation d’É.G.I.D.E."] = {
385809,
385968,
385969,
},
["Parchemin de sort illusoire : charme d’amour"] = {
385822,
},
["Parchemin de sort illusoire : orbe d’ombre"] = {
385823,
},
["Serre brèche-temps"] = {
385884,
},
["Cœur fracturé de Krânombrel"] = {
385902,
432699,
},
["Escorter Couic"] = {
385941,
},
["Œil de Dragon révélateur"] = {
385996,
},
["Résonance inexorable"] = {
386000,
},
["Résonateur inexorable"] = {
432995,
},
["Idole de piaffement"] = {
386175,
},
["Préparer de l’encens"] = {
386212,
},
["Morceaux de poisson salé"] = {
386267,
},
["Création de carte : la travée d’Azur"] = {
386300,
386303,
386307,
},
["Bénédiction de Mérithra"] = {
394704,
},
["Bidule"] = {
386356,
},
["Générer un trou de wyrm"] = {
386379,
},
["Poisson épicé"] = {
386413,
},
["Assortiment d’algues"] = {
386414,
},
["Gros bout de graisse"] = {
386415,
},
["Célèbre thé de Nappa"] = {
386416,
},
["Lait d’épaulard bouillant"] = {
386417,
},
["Charanchois"] = {
386418,
},
["Petit os de léviathan"] = {
386419,
},
["Proto-wyrm couvegrive"] = {
386452,
},
["Suite du destin"] = {
386497,
},
["Canard musical mécanique"] = {
386508,
},
["Orchestrion du canard musical"] = {
386522,
},
["Fractaliseur de matière fatidique"] = {
386528,
},
["Bâton d’exploration chevronnée (proc)"] = {
386572,
},
["Lubbins"] = {
386575,
},
["Amulette à plume cendrée"] = {
386599,
},
["Réveil glaçant"] = {
386624,
},
["Parchemin de sort illusoire : torrent aquatique"] = {
386638,
},
["Bricolage : amplificateur de polarité"] = {
386667,
},
["Grenade gluante EV-Lan"] = {
386670,
387903,
392614,
392615,
},
["Pointes d’acier pénitent"] = {
388400,
},
["Vision d’âme fracturée"] = {
388403,
},
["Poignée de la reine condamnée"] = {
388408,
},
["Abonnement de Brise-monde"] = {
386848,
},
["Manadrain"] = {
386886,
},
["Rascasse dos-gelé"] = {
386888,
},
["Charu-varu"] = {
386889,
},
["Poisson-gourdin"] = {
386890,
},
["Blennie lakkamuk"] = {
386891,
},
["Vider la boîte"] = {
386906,
},
["Kopo"] = {
386985,
},
["Sac de vents furieux"] = {
387068,
},
["Thon frimageoire pourri"] = {
387136,
},
["Étoffe-du-temps tissée"] = {
393818,
},
["Prélèvement"] = {
1244510,
1245248,
},
["Armoredon tempeste-grêle"] = {
387231,
},
["Récupération de tissu des îles aux Dragons"] = {
387313,
},
["Montage de tonnelle"] = {
398329,
},
["C.H.A.I.S.E."] = {
387447,
},
["Appât tempétueux polyvalent"] = {
387459,
},
["Cape des maints visages"] = {
387661,
},
["Insigne de chasse-tempêtes"] = {
387671,
},
["Mordu de la course de bronze"] = {
387685,
},
["Sort d’obscurité de Stéria"] = {
387686,
},
["Confluence élémentaire instable"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Habit en trame-d’azur"] = {
393768,
},
["Ensemble : vêtements écarlates de Valdrakken"] = {
388075,
},
["Ensemble : vêtements azur de Valdrakken"] = {
388076,
},
["Ensemble : vêtements noirs de Valdrakken"] = {
388077,
},
["Ensemble : vêtements verts de Valdrakken"] = {
388079,
},
["Ensemble : vêtements bronze de Valdrakken"] = {
388080,
},
["Grignote-magie"] = {
388085,
},
["Proto-dragonnet écarlate"] = {
388086,
},
["Bannière des Dragons rouges"] = {
388088,
},
["Bannière des Dragons noirs"] = {
388089,
},
["Bannière des Dragons bleus"] = {
388090,
},
["Bannière des Dragons de bronze"] = {
388091,
},
["Bannière des Dragons verts"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Buisson de dissimulation"] = {
388214,
},
["Mannequin d’entraînement rohart"] = {
388229,
},
["Ensemble : armure de négoce rohart en cuir"] = {
388257,
},
["Marmite de voyage rohart"] = {
388258,
},
["La folie du pêcheur"] = {
388259,
},
["Tête de poisson caoutchouteuse"] = {
388261,
},
["Pouf bleu"] = {
388262,
},
["Outils d’analyse d’occasion"] = {
388267,
},
["Fredonate noire"] = {
388268,
},
["Boussole de pistage"] = {
388275,
},
["Pelle robuste de l’expédition"] = {
388279,
},
["Torche lance-flammes"] = {
388465,
},
["Esquille purulente d’Arbec"] = {
395175,
},
["Tome de pouvoir instable"] = {
388559,
391290,
432777,
},
["Lancer de « friandise » des énigmes sagaces"] = {
388590,
},
["Mélange de la « friandise » des énigmes sagaces"] = {
388591,
},
["Thon frimageoire gelé"] = {
388640,
},
["Mrgrgl supérieure"] = {
396963,
},
["Pierre chantante miniature"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Typhou"] = {
388913,
},
["Décret de Coup critique"] = {
388930,
},
["Corne de nagelave éternelle"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Chance du débutant"] = {
389051,
},
["Une collection de moi"] = {
389072,
},
["Grenade gobline généreuse"] = {
389074,
},
["Odeur insoutenable"] = {
389090,
},
["Talisman de Tranchevent"] = {
389116,
},
["Décret de Hâte"] = {
389135,
},
["Décret de Maîtrise"] = {
389136,
},
["Prison primaliste"] = {
389140,
},
["Écho de la caverne"] = {
389143,
},
["Tourment flamboyant"] = {
389144,
},
["Décret de Polyvalence"] = {
389151,
},
["Création de tenue de combat nokhud"] = {
389162,
397802,
397803,
},
["Troupe nokhud"] = {
389168,
},
["Capuche de crache-feu"] = {
389171,
},
["Essence embrasée"] = {
389175,
},
["Cristaux gorlocs"] = {
389199,
},
["Pigment de liliacée"] = {
389200,
},
["Clés de mécabécane"] = {
389290,
},
["Dilection de Coup critique"] = {
389292,
},
["Dilection de Hâte"] = {
389293,
},
["Dilection de Maîtrise"] = {
389294,
},
["Dilection de Polyvalence"] = {
389295,
},
["Décret d’Évitement"] = {
389297,
389397,
},
["Décret de Ponction"] = {
389298,
389398,
},
["Décret de Vitesse"] = {
389300,
389400,
},
["Dilection d’Évitement"] = {
389301,
},
["Souvenir de Néanthéria"] = {
389302,
},
["Dilection de Ponction"] = {
389303,
},
["Dilection de Vitesse"] = {
389304,
},
["Écho de la fournaise"] = {
389363,
},
["Écho des profondeurs"] = {
389378,
},
["Écho des hauteurs"] = {
389384,
},
["Évitement gracieux"] = {
389403,
},
["Ponction régénératrice"] = {
389404,
},
["Empressement du retour"] = {
389405,
},
["Caractéristiques d’éveil"] = {
389410,
},
["Agilité accélérée"] = {
389416,
},
["Réserve d’Intelligence"] = {
389417,
},
["Force soutenue"] = {
389419,
},
["Compagnon ohuna"] = {
389429,
},
["Créer une étincelle d’ingéniosité"] = {
391331,
},
["Harmonisation du noyau d’énergie"] = {
389437,
},
["Brise de course des plaines"] = {
389479,
},
["Monte rassurante"] = {
389480,
},
["Terreau du gardien"] = {
389484,
},
["Étincelle primordiale"] = {
389498,
},
["Insigne de l’expédition du Dracaret"] = {
389500,
389664,
395658,
396830,
},
["Insigne des Roharts iskaariens"] = {
389502,
389667,
395659,
396832,
},
["Compagnon bakar"] = {
389503,
},
["Insigne de centaure maruuk"] = {
389504,
389668,
396835,
},
["Insigne du concordat de Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Adresse draconique"] = {
389508,
},
["Finesse draconique"] = {
389513,
},
["Inventivité draconique"] = {
389519,
},
["Perception draconique"] = {
389525,
},
["Ingéniosité draconique"] = {
389530,
},
["Décret brûlant"] = {
389537,
},
["Décret terrestre"] = {
389540,
},
["Décret sophique"] = {
389542,
},
["Décret gelé"] = {
389543,
},
["Décret aérien"] = {
389546,
},
["Dilection brûlante"] = {
389547,
},
["Dilection terrestre"] = {
389549,
},
["Dilection sophique"] = {
389550,
},
["Dilection gelée"] = {
389551,
},
["Dilection aérienne"] = {
389558,
},
["Décontraction"] = {
415842,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Illusion : Maîtrise primordiale"] = {
389768,
390839,
},
["Désenchantement de personnage-joueur"] = {
389769,
},
["Parure illusoire : feu"] = {
390951,
},
["Évènement privé"] = {
389793,
},
["Amalgame sophique"] = {
389801,
},
["+4 en forge"] = {
390067,
},
["Sceptre de spectacle : feu"] = {
390124,
},
["Sceptre de spectacle : givre"] = {
390235,
},
["Entraînement de l’aigle"] = {
390240,
},
["Se reposer avec son aigle"] = {
390282,
},
["Compagnon venteux"] = {
390363,
},
["Artéfact des Titans restauré"] = {
390420,
},
["Fourrure très confortable"] = {
390444,
},
["Tas de fourrures confortable"] = {
390453,
},
["Manipulateur de torrent"] = {
390458,
},
["Nectar de panthis"] = {
390466,
},
["Tête d’amanite huileuse"] = {
390467,
},
["Graines infernales"] = {
390468,
},
["Pierre rituelle de monarque"] = {
390643,
390764,
},
["Tige charnue"] = {
390703,
},
["Graine d’hydro-essence"] = {
390704,
},
["Missive draconique d’inventivité"] = {
390847,
},
["Missive draconique d’ingéniosité"] = {
390848,
},
["Missive draconique de fabrication multiple"] = {
390849,
},
["Missive draconique de vitesse d’artisanat"] = {
390850,
},
["Missive draconique de finesse"] = {
390851,
},
["Missive draconique de perception"] = {
390852,
},
["Missive draconique d’adresse"] = {
390853,
},
["Ouverture de la sacoche"] = {
390875,
},
["Lancer le bouquet"] = {
390907,
427700,
},
["Invocation primordiale"] = {
390975,
391075,
391076,
391122,
},
["Arcana vaguement stabilisée"] = {
391023,
},
["Pierre de foyer de sage-du-vent ohn’ir"] = {
391042,
},
["Bringue rohart"] = {
391048,
},
["Couvée d’œufs d’obsidienne"] = {
391148,
},
["Griffe de brèche-temps"] = {
391293,
},
["Régler le niveau de la clé mythique sur 36"] = {
391388,
},
["Régler le niveau de la clé mythique sur 37"] = {
391390,
},
["Régler le niveau de la clé mythique sur 38"] = {
391391,
},
["Régler le niveau de la clé mythique sur 39"] = {
391392,
},
["Régler le niveau de la clé mythique sur 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Gueule béante d’Algeti"] = {
391525,
},
["Carré de côtes cuites au charbon"] = {
391589,
},
["Porte-charbon"] = {
391590,
},
["Thé de feuillargent au citron"] = {
391594,
},
["Thé de cendrelle à la cannelle"] = {
391596,
},
["Tarte aux baies d’Aruunem"] = {
391603,
},
["Créer une imprégnation primordiale concentrée"] = {
391609,
},
["Brochette fleurie des Serres-Rocheuses"] = {
391615,
},
["Salade de rêve druidique"] = {
391618,
},
["Punch aux fruits du Dragon"] = {
391619,
},
["Homard poché à l’azsunienne"] = {
391620,
},
["Nuage de poison ancien"] = {
391621,
},
["Arquevin millésimé rare"] = {
391624,
},
["Poisson-chat caramélisé du capitaine"] = {
391626,
},
["Cocktail de crevettes-mantes"] = {
391628,
},
["Lait de chèvre de Venrik"] = {
391635,
},
["Essence de l’ombre de Solethus"] = {
391637,
},
["Nouilles à la brume de mer sautées"] = {
391641,
},
["Wraps impériaux frits"] = {
391643,
},
["Poivrons farcis au roquefort"] = {
391645,
},
["Gâteau aux pommettes piquantes"] = {
391653,
},
["Délice de panna cotta aux busseroles"] = {
391657,
},
["Espresso sélectionné par Moira"] = {
391664,
},
["Boussole enchantée"] = {
391679,
},
["Créer une imprégnation primordiale"] = {
391682,
},
["Plateau de fromages raffinés de Talador"] = {
391693,
},
["Pétales de ruisselette"] = {
391747,
},
["Barbillons de chardon crochu"] = {
391748,
},
["Don du bosquet"] = {
391749,
},
["Feuilles de terata"] = {
391750,
},
["Bulbes de cloche des rivières"] = {
391751,
},
["Pétales d’acérelle"] = {
391752,
},
["Baies d’hiver"] = {
391753,
},
["Fongifléau"] = {
391754,
},
["Orbe tellurique"] = {
391756,
},
["Fibres de lactacée"] = {
391758,
},
["Baies de cuppressa"] = {
391759,
},
["Extrait doré"] = {
391763,
},
["Extrait magenta doré"] = {
391764,
},
["Fibres de fleur de vigne"] = {
391766,
},
["Graine de gratona"] = {
391767,
},
["Racine de Thaldraszus"] = {
391768,
},
["Armoire aux capes infinies"] = {
391776,
},
["Sceptre de spectacle : air"] = {
393356,
},
["Sceptre de spectacle : terre"] = {
393370,
},
["Sceptre de spectacle : ordre"] = {
393375,
},
["Parure illusoire : givre"] = {
391809,
},
["Parure illusoire : air"] = {
391810,
},
["Parure illusoire : terre"] = {
391811,
},
["Parure illusoire : ordre"] = {
391812,
},
["Illusion : air primordial"] = {
391813,
392448,
},
["Illusion : terre primordiale"] = {
391814,
392469,
},
["Illusion : feu primordial"] = {
391815,
392473,
},
["Illusion : givre primordial"] = {
391816,
392475,
},
["Vélocidrake vogue-vents : armure de couleur argent et bleu"] = {
391832,
},
["Drake des hautes-terres : armure de couleur argent et bleu"] = {
391834,
},
["Drake-sauvage des falaises : armure de couleur argent et bleu"] = {
391836,
},
["Drake des hautes-terres : armure de couleur acier et jaune"] = {
391845,
},
["Drake-sauvage des falaises : armure de couleur acier et jaune"] = {
391846,
},
["Vélocidrake vogue-vents : armure de couleur acier et orange"] = {
391848,
},
["Fleur féerique enchantée par magie"] = {
391949,
},
["Lancer le piège d’eau"] = {
392244,
},
["Pendentif prestigieux de protection de Prestéclat"] = {
391968,
},
["Corne abîmée de Bêla"] = {
392008,
},
["Cellule arcanique instable"] = {
392090,
},
["Cuissot très épicé"] = {
392123,
},
["Talisman de Sargha"] = {
392210,
},
["Plume des Oubliés"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Trophée de chasseur émérite"] = {
392237,
},
["Recherche de malabars"] = {
392270,
},
["Tirer la luge"] = {
392311,
},
["Coup cataclysmique"] = {
392359,
},
["Boire l’Ohn légère"] = {
392343,
},
["Masque de boue vivante"] = {
392351,
},
["Dame Valeplumes"] = {
392380,
},
["Capsule de mana scellée par le vent"] = {
392409,
},
["Télécommande du Petit Bateau à roues"] = {
392427,
},
["Ensemble : armure de cavalier draconique glorieux en mailles"] = {
392450,
},
["Ensemble : tenue de parade de seigneur des runes corrompu"] = {
392499,
},
["Ensemble : harnois de bataille de protecteur de Val’sharah"] = {
392500,
},
["Ensemble : armure de traqueur sylvestre en cuir"] = {
392502,
},
["Ensemble : cotte de mailles de mande-flots"] = {
392522,
},
["Ensemble : grande tenue liée par le Vide"] = {
392526,
},
["Ensemble : tenue de combat liée par le Vide"] = {
392551,
},
["Ensemble : atours du guet solennel"] = {
392601,
},
["Compendium de l’amour"] = {
392603,
},
["Nectar brasillant"] = {
392647,
},
["Masque de triomphe djaradin"] = {
392690,
},
["Graine des âmes renouvelées"] = {
392700,
},
["Ensemble : armure de combat dracthyr en mailles d’obsidienne"] = {
392707,
},
["Ensemble : habits de Sabellian en étoffe"] = {
392747,
},
["Fragmentation élémentaire : air"] = {
392761,
},
["Fragmentation élémentaire : terre"] = {
392812,
},
["Fragmentation élémentaire : feu"] = {
392819,
},
["Fragmentation élémentaire : givre"] = {
392820,
},
["Fragmentation élémentaire : ordre"] = {
392821,
},
["Super-gang de Carapakhan"] = {
392825,
},
["Ensemble : chaînes liées par le Vide"] = {
392850,
},
["Ensemble : harnois de guerre lié par le Vide"] = {
392868,
},
["Traité de dépeçage draconique"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Appât épicé"] = {
392978,
},
["Provisions arcanostabilisées"] = {
392998,
},
["Ensemble : armure d’éclaireur kvaldir en cuir"] = {
393028,
},
["Ensemble : harnois de guerre de berserker helarjar"] = {
393032,
},
["Amélioration de l’équipement JcJ"] = {
393073,
},
["Proto-dragonnet d’obsidienne"] = {
393330,
},
["Augmentation draconique"] = {
393438,
},
["Rêverie d’émeraude"] = {
393455,
},
["Lier la clé mythique au donjon Sommet du pic Rochenoire"] = {
393481,
},
["Lier la clé mythique au donjon Flore éternelle"] = {
393482,
},
["Lier la clé mythique au donjon Terres sacrées d’Ombrelune"] = {
393483,
},
["Lier la clé mythique au donjon Auchindoun"] = {
393484,
},
["Lier la clé mythique au donjon Mine de la Masse-Sanglante"] = {
393485,
},
["Lier la clé mythique au donjon Orée-du-Ciel"] = {
393486,
},
["Lier la clé mythique au donjon Temple du Serpent de jade"] = {
393487,
},
["Lier la clé mythique au donjon Brasserie Brune d’Orage"] = {
393488,
},
["Lier la clé mythique au donjon Porte du Soleil couchant"] = {
393489,
},
["Lier la clé mythique au donjon Monastère des Pandashan"] = {
393490,
},
["Lier la clé mythique au donjon Siège du temple de Niuzao"] = {
393491,
},
["Lier la clé mythique au donjon Palais Mogu’shan"] = {
393492,
},
["Lier la clé mythique au donjon Scholomance"] = {
393493,
},
["Lier la clé mythique au donjon Salles Écarlates"] = {
393494,
},
["Lier la clé mythique au donjon Monastère Écarlate"] = {
393495,
},
["Lier la clé mythique au donjon Académie d’Algeth’ar"] = {
393496,
},
["Lier la clé mythique au donjon Salles de l’Imprégnation"] = {
393497,
},
["Lier la clé mythique au donjon Creux des Fougerobes"] = {
393498,
},
["Lier la clé mythique au donjon Caveau d’Azur"] = {
393499,
},
["Lier la clé mythique au donjon L’offensive nokhud"] = {
393500,
},
["Lier la clé mythique au donjon Neltharus"] = {
393501,
},
["Lier la clé mythique au donjon Bassins de l’Essence rubis"] = {
393502,
},
["Lier la clé mythique au donjon Uldaman : l’héritage de Tyr"] = {
393503,
},
["Coulée en fusion"] = {
409091,
},
["Inspiration primordiale"] = {
393549,
},
["Marteau de maître"] = {
393583,
455533,
1224093,
},
["Ensemble de classe de chevalier de la mort Sang (2 pièces)"] = {
393621,
},
["Ensemble de classe de chevalier de la mort Sang (4 pièces)"] = {
393622,
},
["Ensemble de classe de chevalier de la mort Givre (2 pièces)"] = {
393623,
},
["Ensemble de classe de chevalier de la mort Givre (4 pièces)"] = {
393624,
},
["Ensemble de classe de chevalier de la mort Impie (2 pièces)"] = {
393626,
},
["Ensemble de classe de chevalier de la mort Impie (4 pièces)"] = {
393627,
},
["Ensemble de classe de chasseur de démons Dévastation (2 pièces)"] = {
393628,
},
["Ensemble de classe de chasseur de démons Dévastation (4 pièces)"] = {
393629,
},
["Ensemble de classe de chasseur de démons Vengeance (2 pièces)"] = {
393630,
},
["Ensemble de classe de chasseur de démons Vengeance (4 pièces)"] = {
393631,
},
["Ensemble de classe de druide Équilibre (2 pièces)"] = {
393632,
},
["Ensemble de classe de druide Équilibre (4 pièces)"] = {
393633,
},
["Ensemble de classe de druide Farouche (2 pièces)"] = {
393635,
},
["Ensemble de classe de druide Farouche (4 pièces)"] = {
393636,
},
["Ensemble de classe de druide Gardien (2 pièces)"] = {
393637,
},
["Ensemble de classe de druide Gardien (4 pièces)"] = {
393638,
},
["Ensemble de classe de druide Restauration (2 pièces)"] = {
393639,
},
["Ensemble de classe de druide Restauration (4 pièces)"] = {
393641,
},
["Ensemble de classe d’évocateur Dévastation (2 pièces)"] = {
393642,
},
["Ensemble de classe d’évocateur Dévastation (4 pièces)"] = {
393643,
},
["Ensemble de classe d’évocateur Préservation (2 pièces)"] = {
393644,
},
["Ensemble de classe d’évocateur Préservation (4 pièces)"] = {
393645,
},
["Ensemble de classe de chasseur Maîtrise des bêtes (2 pièces)"] = {
393646,
},
["Ensemble de classe de chasseur Maîtrise des bêtes (4 pièces)"] = {
393647,
},
["Ensemble de classe de chasseur Précision (2 pièces)"] = {
393648,
},
["Ensemble de classe de chasseur Précision (4 pièces)"] = {
393649,
},
["Ensemble de classe de chasseur Survie (2 pièces)"] = {
393650,
},
["Ensemble de classe de chasseur Survie (4 pièces)"] = {
393652,
},
["Ensemble de classe de mage Arcanes (2 pièces)"] = {
393653,
},
["Ensemble de classe de mage Arcanes (4 pièces)"] = {
393654,
},
["Ensemble de classe de mage Feu (2 pièces)"] = {
393655,
},
["Ensemble de classe de mage Feu (4 pièces)"] = {
393656,
},
["Ensemble de classe de mage Givre (2 pièces)"] = {
393657,
},
["Ensemble de classe de mage Givre (4 pièces)"] = {
393658,
},
["Ensemble de classe de moine Maître brasseur (2 pièces)"] = {
393659,
},
["Ensemble de classe de moine Maître brasseur (4 pièces)"] = {
393660,
},
["Ensemble de classe de moine Tisse-brume (2 pièces)"] = {
393661,
},
["Ensemble de classe de moine Tisse-brume (4 pièces)"] = {
393663,
},
["Ensemble de classe de moine Marche-vent (2 pièces)"] = {
393666,
},
["Ensemble de classe de moine Marche-vent (4 pièces)"] = {
393668,
},
["Ensemble de classe de paladin Sacré (2 pièces)"] = {
393670,
},
["Ensemble de classe de paladin Sacré (4 pièces)"] = {
393672,
},
["Ensemble de classe de paladin Protection (2 pièces)"] = {
393673,
},
["Ensemble de classe de paladin Protection (4 pièces)"] = {
393674,
},
["Ensemble de classe de paladin Vindicte (2 pièces)"] = {
393675,
},
["Ensemble de classe de paladin Vindicte (4 pièces)"] = {
393677,
},
["Ensemble de classe de prêtre Discipline (2 pièces)"] = {
393679,
},
["Ensemble de classe de prêtre Discipline (4 pièces)"] = {
393681,
},
["Ensemble de classe de prêtre Sacré (2 pièces)"] = {
393682,
},
["Ensemble de classe de prêtre Sacré (4 pièces)"] = {
393683,
},
["Ensemble de classe de prêtre Ombre (2 pièces)"] = {
393684,
},
["Ensemble de classe de prêtre Ombre (4 pièces)"] = {
393685,
},
["Ensemble de classe de chamane Élémentaire (2 pièces)"] = {
393688,
},
["Ensemble de classe de chamane Élémentaire (4 pièces)"] = {
393690,
},
["Ensemble de classe de chamane Amélioration (2 pièces)"] = {
393691,
},
["Ensemble de classe de chamane Amélioration (4 pièces)"] = {
393693,
},
["Ensemble de classe de chamane Restauration (2 pièces)"] = {
393695,
},
["Ensemble de classe de chamane Restauration (4 pièces)"] = {
393697,
},
["Ensemble de classe de démoniste Affliction (2 pièces)"] = {
393698,
},
["Ensemble de classe de démoniste Affliction (4 pièces)"] = {
393699,
},
["Ensemble de classe de démoniste Démonologie (2 pièces)"] = {
393701,
},
["Ensemble de classe de démoniste Démonologie (4 pièces)"] = {
393702,
},
["Ensemble de classe de démoniste Destruction (2 pièces)"] = {
393703,
},
["Ensemble de classe de démoniste Destruction (4 pièces)"] = {
393704,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Ensemble de guerrier Armes (2 pièces)"] = {
393705,
},
["Ensemble de guerrier Fureur (2 pièces)"] = {
393708,
},
["Ensemble de guerrier Fureur (4 pièces)"] = {
393709,
},
["Ensemble de classe de guerrier Protection (2 pièces)"] = {
393710,
},
["Ensemble de classe de guerrier Protection (4 pièces)"] = {
393711,
},
["Ensemble de classe de voleur Assassinat (2 pièces)"] = {
393724,
},
["Ensemble de classe de voleur Assassinat (4 pièces)"] = {
393725,
},
["Ensemble de classe de voleur Hors-la-loi (2 pièces)"] = {
393727,
},
["Ensemble de classe de voleur Hors-la-loi (4 pièces)"] = {
393728,
},
["Ensemble de classe de voleur Finesse (2 pièces)"] = {
393729,
},
["Ensemble de classe de voleur Finesse (4 pièces)"] = {
393730,
},
["Évent à vapeur"] = {
452882,
},
["Déchiraile qalashi"] = {
393839,
},
["Orbe de l’écaille d’obsidienne"] = {
393866,
},
["Casque de la Sanssaint"] = {
393900,
},
["Sables fugaces"] = {
393977,
},
["Sables vif-argent"] = {
393979,
},
["Sables traînants"] = {
393985,
},
["Sables bloqués temporellement"] = {
393989,
},
["Sables éreintés"] = {
393994,
},
["Parachute de chair"] = {
394041,
},
["Plantation de graine des îles aux Dragons"] = {
394170,
},
["Boudin de Bivigosa"] = {
394174,
},
["Dracoise artisanale du couvoir"] = {
394197,
},
["Plantation de graine en décomposition des îles aux Dragons"] = {
394188,
},
["Plantation de graine proliférante des îles aux Dragons"] = {
394208,
},
["Vorquin écarlate"] = {
394216,
},
["Vorquin de saphir"] = {
394218,
},
["Vorquin de bronze"] = {
394219,
},
["Vorquin d’obsidienne"] = {
394220,
},
["Plantation de graine agitée des îles aux Dragons"] = {
394273,
},
["Création de terre agitée"] = {
394276,
},
["Création de feu agité"] = {
394277,
},
["Création d’air agité"] = {
394278,
},
["Création d’ordre agité"] = {
394280,
},
["Création de givre agitée"] = {
394284,
},
["Création de putréfaction agitée"] = {
394285,
},
["Création de courroux agité"] = {
394286,
},
["Service à thé en os de baleine"] = {
394317,
},
["Service à thé de Dragon"] = {
394318,
},
["Explosifs d’expédition"] = {
394322,
},
["Brasier de la garde-couvée"] = {
394452,
},
["Barrière de la garde-couvée"] = {
394455,
},
["Codex élémentaire de puissance ultime"] = {
394505,
},
["Souvenir de Tyr"] = {
394713,
},
["Recommandation de Tutaqan"] = {
394718,
},
["Dent de sabre vicieux"] = {
394737,
394738,
},
["L’art d’élever un Draconien"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Lumière de la Création"] = {
394927,
},
["Némésis des cieux"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Épée de l’avant-garde"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Fixe toutes les compétences de métier à 100"] = {
395235,
},
["Orbe foudroyant"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Ajouter l’affixe Foudroiement à la clé mythique"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Ensemble : armure de l’aspirant cosmique en plaques"] = {
395515,
},
["Ensemble : armure de l’aspirant cosmique en mailles"] = {
395520,
},
["Ensemble : armure de l’aspirant cosmique en cuir"] = {
395522,
},
["Ensemble : armure de l’aspirant cosmique en étoffe"] = {
395523,
},
["Ensemble : armure de guerrier du gladiateur cosmique"] = {
395524,
},
["Ensemble : armure de démoniste du gladiateur cosmique"] = {
395525,
},
["Ensemble : armure de chaman du gladiateur cosmique"] = {
395526,
},
["Ensemble : armure de voleur du gladiateur cosmique"] = {
395527,
},
["Ensemble : armure de prêtre du gladiateur cosmique"] = {
395528,
},
["Ensemble : armure de paladin du gladiateur cosmique"] = {
395529,
},
["Ensemble : armure de moine du gladiateur cosmique"] = {
395530,
},
["Ensemble : armure de mage du gladiateur cosmique"] = {
395533,
},
["Ensemble : armure de chasseur du gladiateur cosmique"] = {
395534,
},
["Ensemble : armure de druide du gladiateur cosmique"] = {
395536,
},
["Ensemble : armure de chasseur de démons du gladiateur cosmique"] = {
395537,
},
["Ensemble : armure de chevalier de la mort du gladiateur cosmique"] = {
395538,
},
["Ensemble : armure de l’aspirant déchaîné en plaques"] = {
395539,
},
["Ensemble : armure de l’aspirant déchaîné en mailles"] = {
395575,
},
["Ensemble : armure de l’aspirant déchaîné en cuir"] = {
395576,
},
["Ensemble : armure de l’aspirant déchaîné en étoffe"] = {
395577,
},
["Ensemble : armure du gladiateur déchaîné en plaques"] = {
395579,
},
["Ensemble : armure du gladiateur déchaîné en mailles"] = {
395580,
},
["Ensemble : armure du gladiateur déchaîné en cuir"] = {
395581,
},
["Ensemble : armure du gladiateur déchaîné en étoffe"] = {
395583,
},
["Ensemble : armure de l’aspirant impénitent en plaques"] = {
395585,
},
["Ensemble : armure de l’aspirant impénitent en mailles"] = {
395587,
},
["Ensemble : armure de l’aspirant impénitent en cuir"] = {
395588,
},
["Ensemble : armure de l’aspirant impénitent en étoffe"] = {
395589,
},
["Ensemble : armure du gladiateur impénitent en plaques"] = {
395590,
},
["Ensemble : armure du gladiateur impénitent en mailles"] = {
395591,
},
["Ensemble : armure du gladiateur impénitent en cuir"] = {
395592,
},
["Ensemble : armure du gladiateur impénitent en étoffe"] = {
395593,
},
["Arsenal : armes du gladiateur cosmique"] = {
395595,
},
["Temps de préparation"] = {
395601,
},
["Arsenal : armes de l’aspirant cosmique"] = {
395614,
},
["Arsenal : armes du gladiateur déchaîné"] = {
395615,
},
["Arsenal : armes de l’aspirant déchaîné"] = {
395616,
},
["Arsenal : armes de l’aspirant impénitent"] = {
395617,
},
["Arsenal : armes du gladiateur impénitent de Revendreth"] = {
395618,
},
["Arsenal : armes du gladiateur impénitent de Maldraxxus"] = {
395619,
},
["Arsenal : armes du gladiateur impénitent du Bastion"] = {
395620,
},
["Arsenal : armes du gladiateur impénitent de Sylvarden"] = {
395621,
},
["Insigne de Centaure maruuk"] = {
395660,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Assortiment d’arcanocristaux"] = {
395705,
},
["Canon à arc-électrique"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Prospection de noyaux runiques"] = {
395772,
},
["Pierre de foyer de Thrall"] = {
395792,
},
["Cœur distordu"] = {
396046,
},
["Drapeau de victoire du briseur"] = {
396058,
},
["Rations auto-chauffantes"] = {
396133,
},
["Arme primordiale aiguisée"] = {
396155,
396156,
396157,
},
["Il faut savoir persévérer"] = {
396172,
},
["Sables de perfection temporelle"] = {
396176,
},
["Tempête traqueuse"] = {
396219,
},
["Cerf-volant de Yennu"] = {
396236,
},
["Usine de poche"] = {
1216352,
},
["Plus cool que toi"] = {
396358,
},
["Saumon insaisissable"] = {
396381,
},
["Potion de vitesse fulgurante"] = {
396457,
},
["Morceau de bandage primordial"] = {
396481,
},
["Expérience désoxygénée"] = {
396509,
},
["Bourse de pièces égarée"] = {
396543,
},
["Bannière de guerre de courroux"] = {
396555,
},
["Téléportation : côte aux Joyaux"] = {
396591,
},
["Échos de la tempête"] = {
396597,
},
["Tilapia frétillant"] = {
396621,
},
["Fouiller le sac de marchandises utiles"] = {
396627,
},
["Capsule d’empressement offensif"] = {
396700,
},
["Donner le tonneau"] = {
396703,
},
["Retrait de bricolage"] = {
396767,
},
["Puissante flasque du renouveau"] = {
396776,
},
["Transmission transpositionnelle plénière"] = {
396781,
},
["Source gelée"] = {
432775,
},
["Armes fracassantes de l’écaille"] = {
396896,
},
["Bar bondissant"] = {
397012,
},
["Alignement matériel"] = {
397035,
},
["Déchirure corporelle"] = {
397040,
},
["Ensemble : ornements roses de voyage"] = {
397368,
},
["Ensemble : ornements roses de vagabondage"] = {
397371,
},
["Œil ténébreux de soigne-vide"] = {
397399,
},
["Gros orteil d’Ossegueule"] = {
397400,
},
["Siluridé merveilleux"] = {
397406,
},
["Ensemble : ornements carotte de voyage"] = {
397413,
},
["Ensemble : ornements carotte de vagabondage"] = {
397414,
},
["Projection d’acide"] = {
397455,
},
["Transoculaire céleste"] = {
397719,
},
["Manipulateur chargé par la tempête"] = {
397767,
},
["Flotteurs surdimensionnés"] = {
397827,
},
["Essence de forgeacier impressionnante"] = {
397853,
},
["Essence de forgeacier remarquable"] = {
397855,
},
["Essence de véracier impressionnante"] = {
397856,
},
["Essence de véracier remarquable"] = {
397857,
},
["Pignon autobloquant de Grasmaillon impressionnant"] = {
397858,
},
["Pignon autobloquant de Grasmaillon remarquable"] = {
397859,
},
["Gâchette en vérifer impressionnante"] = {
397860,
},
["Gâchette en vérifer remarquable"] = {
397861,
},
["Essence brunie impressionnante"] = {
397862,
},
["Essence brunie remarquable"] = {
397863,
},
["Essence de trame-sort impressionnante"] = {
397864,
},
["Essence de trame-sort remarquable"] = {
397865,
},
["Cristal d’arme impressionnant"] = {
397866,
},
["Cristal d’arme remarquable"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Divinobidules"] = {
398013,
417726,
},
["Forme de Furbolg crin-d’hiver"] = {
398168,
},
["Vagabond"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Défenseur des Crins-d’Hiver"] = {
398250,
},
["Totem crin-d’hiver"] = {
398292,
398322,
},
["Jet de pièces d’or"] = {
398341,
},
["Coup de totem curatif"] = {
398393,
},
["Correction excessive"] = {
398404,
},
["+10 en dépeçage classique"] = {
398413,
},
["+10 en dépeçage de Cataclysm"] = {
398414,
},
["+10 en dépeçage de Draenor"] = {
398416,
},
["+5 en minage classique"] = {
398424,
},
["+4 en minage de Pandarie"] = {
398426,
},
["+10 en récolte du Norfendre"] = {
398432,
},
["+10 en récolte de Draenor"] = {
398434,
},
["+5 en herboristerie classique"] = {
398436,
},
["Sorbet d’eau-de-feu"] = {
398438,
},
["Lancer le jouet 01 P1"] = {
398485,
},
["Lancer le jouet 01 P2"] = {
398489,
},
["Lancer le jouet 01 P3"] = {
398490,
},
["Lancer le jouet 02 P1"] = {
398491,
},
["Lancer le jouet 02 P2"] = {
398492,
},
["Lancer le jouet 02 P3"] = {
398493,
},
["Rusziona est proche"] = {
398502,
},
["Appareil de l’apocalypse défectueux"] = {
398572,
},
["Lancer l’appareil de l’apocalypse"] = {
398573,
},
["Porte l’appareil de l’apocalypse"] = {
398576,
},
["Écholocalisateur"] = {
398593,
},
["Obtenir un nouveau jouet"] = {
398642,
},
["« Pêcher »"] = {
398703,
},
["Dispositif d’arc"] = {
398714,
},
["+15 en pêche des îles aux Dragons"] = {
398763,
},
["Nourriture…"] = {
398851,
},
["Zalethgos est proche"] = {
398866,
},
["Ondin"] = {
398871,
},
["Tremblor"] = {
398873,
},
["Dés de Sombrelune"] = {
398932,
},
["Liquide de corruption aberrant"] = {
398948,
},
["Liquide de refroidissement aberrant"] = {
398949,
},
["Liquide de fonte aberrant"] = {
398950,
},
["Liquide de mélange aberrant"] = {
398951,
},
["Liquide de ventilation aberrant"] = {
398952,
},
["Zhusadormu est proche"] = {
398967,
},
["Posidriss est proche"] = {
398993,
},
["Belastrasza est proche"] = {
398995,
},
["Boussole perdue"] = {
399041,
},
["Jouet pour familier – Poisson en caoutchouc – Lancer"] = {
399046,
},
["Charge détoxifiante"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Signal des soigneurs"] = {
399300,
},
["Attraper un escargot au lasso"] = {
399344,
},
["Reniflage profond"] = {
399500,
},
["Lancer de nourriture pour poissons"] = {
399695,
},
["Dracamandre imprégnée de foudre"] = {
399708,
},
["Armure ancestrale du Lion"] = {
399729,
399730,
399731,
},
["Armure ancestrale de Draenor"] = {
399732,
399734,
399735,
},
["Médaillon du combattant écarlate"] = {
400026,
},
["Insigne d’empressement du combattant écarlate"] = {
400027,
},
["Emblème du combattant écarlate"] = {
400028,
},
["Discussion diplomatique"] = {
400115,
},
["Poudre de neutralisation draconique"] = {
400270,
},
["Diapason en cristal"] = {
400812,
},
["Bourse d’épices pétillantes"] = {
400807,
},
["Marque-page de cristal luminescent"] = {
400809,
},
["Pièce en cuir renforcé intacte"] = {
400814,
},
["Rune dissipante des arcanes"] = {
400811,
},
["Trident cérémoniel antique"] = {
400808,
},
["Boîte vocale gnome"] = {
400810,
},
["Rations réparties chronologiquement"] = {
400379,
},
["Cerf-volant de Morqut traditionnel"] = {
400815,
},
["Desceller le parchemin"] = {
400399,
400401,
400402,
400403,
},
["Fournaise en fusion"] = {
469813,
},
["Planter des bannières"] = {
407453,
},
["Potion purifiante"] = {
400537,
},
["Source de chaleur"] = {
400568,
},
["Création de spallières"] = {
400673,
421765,
},
["Poudre d’embellissement multifonction d’Eskrokar"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armes de l’écaille"] = {
400722,
},
["Déchiqueteur lance-roquettes 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Friction temporelle"] = {
400813,
},
["Montre en argent"] = {
400913,
},
["Potion d’invisibilité empruntée"] = {
400915,
},
["Grappin zaqali du chaos"] = {
400955,
},
["Grappin empaleur"] = {
400956,
},
["Plaque d’effroi fortifiée"] = {
400962,
},
["Bête lunaire resplendissante"] = {
400976,
},
["Plaque d’acier infernal"] = {
400986,
},
["Ensemble : armure de tourbillon de poussière"] = {
401039,
},
["Ensemble : tenue de combat cyclonique"] = {
401041,
},
["Ensemble : tenue de parade d’explosion nuageuse"] = {
401042,
},
["Ensemble : armure tempête de feu"] = {
401044,
},
["Dissolvant à pierre"] = {
401093,
},
["Surcharge de tempête"] = {
401100,
443772,
443834,
},
["Invocation de Gliss"] = {
401118,
},
["Cœur fondu de Rashok"] = {
401183,
},
["Distributeur de bombes de feu draconique"] = {
408667,
408671,
},
["Sceau frémissant"] = {
401238,
},
["Sceau de colère sans-visage"] = {
401239,
},
["Bannière de tonnerre des Aspects"] = {
401253,
},
["Enclume de poche en élémentium"] = {
401303,
},
["Pistolet pétaréclair"] = {
401321,
},
["Pack draconique expérimental"] = {
401375,
},
["Calice d’ombre incendiaire"] = {
401395,
},
["Vol hurlant"] = {
401468,
},
["Fiole de flammes"] = {
401470,
},
["Filet de chasse à l’escargot"] = {
401485,
},
["Orbe chromatique scintillant"] = {
401513,
},
["Résonance chromatique"] = {
401515,
},
["Fusée parfaitement sûre"] = {
401538,
},
["Restaurer le bijou hakkari"] = {
401544,
},
["Clés du gyrocoptère"] = {
401654,
},
["Brasero de la Folie"] = {
401672,
},
["Pierre de vent sculptée"] = {
401678,
},
["Glyphe du glaive élu"] = {
408277,
},
["Glaive élu"] = {
401758,
},
["Arme brandie"] = {
401772,
},
["Glyphe de l’arme brandie"] = {
408273,
},
["Chapel gurubashi"] = {
402118,
},
["Trancheuse gurubashi"] = {
402123,
},
["Tisonnier gurubashi"] = {
402125,
},
["Broyeur gurubashi"] = {
402126,
},
["Maléficieur gurubashi"] = {
402128,
},
["Sceptre de maléfication"] = {
402129,
},
["Écraseur gurubashi"] = {
402130,
},
["Fourche de folie mojo"] = {
402131,
},
["Saccage-venin"] = {
402133,
},
["Portesang"] = {
402134,
},
["Déchireuse du seigneur sanglant"] = {
402135,
},
["Vengeance embrasée"] = {
402136,
},
["Réédition des lames de guerre des Hakkari"] = {
402137,
},
["Tranchoir gurubashi"] = {
402138,
},
["Emprise de charme-esprit"] = {
402139,
},
["Bâton houdou gurubashi"] = {
402140,
},
["Jugement des Gurubashi"] = {
402141,
},
["Bâton de cérémonie gurubashi"] = {
402142,
},
["Bottillons d’animiste"] = {
402143,
},
["Garde-jambes d’animiste"] = {
402144,
},
["Gants de tourmente"] = {
402146,
},
["Gantelets irejungles"] = {
402147,
},
["Jambières irejungles"] = {
402148,
},
["Poignées gurubashi"] = {
402150,
},
["Étreinte du seigneur sanglant"] = {
402151,
},
["Cape en peau de tigre gurubashi"] = {
402152,
},
["Coiffure gurubashi"] = {
402155,
},
["Chauffe-jambes rituels"] = {
402156,
},
["Pépite d’or"] = {
402218,
},
["Urne du savoir"] = {
402238,
},
["An’shuul, le vagabond cosmique"] = {
402574,
402583,
},
["Corde de têtes réduites"] = {
402615,
},
["Ensemble : haruspice zandalar"] = {
402640,
},
["Essence sporeliée"] = {
402642,
},
["Ensemble : prédateur zandalar"] = {
402650,
},
["Ensemble : illusionniste zandalar"] = {
402651,
},
["Ensemble : libre-penseur zandalar"] = {
402652,
},
["Ensemble : confesseur zandalar"] = {
402653,
},
["Ensemble : insensé zandalar"] = {
402654,
},
["Ensemble : augure zandalar"] = {
402655,
},
["Ensemble : démoniaque zandalar"] = {
402656,
},
["Ensemble : redresseur de torts zandalar"] = {
402657,
},
["Ensemble : armure en tissu teintée de sang"] = {
402658,
},
["Ensemble : armure en cuir inondée de sang"] = {
402659,
},
["Ensemble : armure de mailles maculée de sang"] = {
402660,
},
["Ensemble : armure de plaques imprégnée de sang"] = {
402661,
},
["Poisson-globe de lave ardente"] = {
402666,
},
["Brûlure volcanique"] = {
402685,
},
["Pierre-des-Marées ignée"] = {
402813,
},
["Focalisateur de cristal"] = {
403011,
},
["Œufs mimosas mirobolants"] = {
403018,
},
["Mécagrenouille dorée"] = {
403072,
},
["Bannière de clan"] = {
403127,
},
["Amulette du combattant d’obsidienne sertie de joyaux"] = {
403131,
},
["Chevalière du combattant d’obsidienne sertie de joyaux"] = {
403132,
},
["Masque résistant du combattant d’obsidienne"] = {
403133,
},
["Plastron résistant du combattant d’obsidienne"] = {
403134,
},
["Chausses résistantes du combattant d’obsidienne"] = {
403135,
},
["Protège-épaules résistants du combattant d’obsidienne"] = {
403136,
},
["Gants résistants du combattant d’obsidienne"] = {
403137,
},
["Bottes résistantes du combattant d’obsidienne"] = {
403138,
},
["Bandelettes résistantes du combattant d’obsidienne"] = {
403139,
},
["Ceinture résistante du combattant d’obsidienne"] = {
403140,
},
["Capuche adamantine du combattant d’obsidienne"] = {
403141,
},
["Cotte de mailles adamantine du combattant d’obsidienne"] = {
403142,
},
["Jambières adamantines du combattant d’obsidienne"] = {
403143,
},
["Épaulettes adamantines du combattant d’obsidienne"] = {
403144,
},
["Gantelets adamantins du combattant d’obsidienne"] = {
403145,
},
["Bottines adamantines du combattant d’obsidienne"] = {
403146,
},
["Crispins adamantins du combattant d’obsidienne"] = {
403147,
},
["Ceinturon adamantin du combattant d’obsidienne"] = {
403148,
},
["Pelisse du combattant d’obsidienne en trame-sauvage"] = {
403149,
},
["Tunique du combattant d’obsidienne en trame-sauvage"] = {
403150,
},
["Bottines du combattant d’obsidienne en trame-sauvage"] = {
403151,
},
["Gants du combattant d’obsidienne en trame-sauvage"] = {
403152,
},
["Chaperon du combattant d’obsidienne en trame-sauvage"] = {
403153,
},
["Jambières du combattant d’obsidienne en trame-sauvage"] = {
403154,
},
["Protège-épaules du combattant d’obsidienne en trame-sauvage"] = {
403155,
},
["Écharpe du combattant d’obsidienne en trame-sauvage"] = {
403156,
},
["Poignets du combattant d’obsidienne en trame-sauvage"] = {
403157,
},
["Garde-bras du combattant d’obsidienne en draconium"] = {
403158,
},
["Cuirasse du combattant d’obsidienne en draconium"] = {
403159,
},
["Gantelets du combattant d’obsidienne en draconium"] = {
403160,
},
["Grèves du combattant d’obsidienne en draconium"] = {
403161,
},
["Heaume du combattant d’obsidienne en draconium"] = {
403162,
},
["Espauliers du combattant d’obsidienne en draconium"] = {
403163,
},
["Solerets du combattant d’obsidienne en draconium"] = {
403164,
},
["Sangle du combattant d’obsidienne en draconium"] = {
403165,
},
["Médaillon du combattant d’obsidienne"] = {
403166,
},
["Insigne d’empressement du combattant d’obsidienne"] = {
403167,
},
["Emblème du combattant d’obsidienne"] = {
403168,
},
["Boîte à outils autonome instable"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Appel au chaos de Neltharion"] = {
403366,
},
["Appel à la domination de Neltharion"] = {
403368,
},
["Appel à la souffrance de Neltharion"] = {
403385,
},
["Récupération de parchemin"] = {
403400,
},
["Pulvérisation primordiale"] = {
403464,
},
["Clairvoyance de Nasz’uro"] = {
405061,
},
["Élémentium instable"] = {
403483,
},
["La volonté inflexible de Hraxian"] = {
403491,
},
["Carte perforée prismatique"] = {
403541,
},
["Flamme ancienne"] = {
403545,
408821,
},
["Récupération des glyphes"] = {
403610,
},
["Préparation de chaudron de flasques draconiques"] = {
403613,
406000,
406001,
},
["Invocation d’Azshara mécanique"] = {
403635,
},
["Magie d’ombre de sirotâme"] = {
403620,
},
["Magie spirituelle de sirotâme"] = {
403637,
},
["Magie féroce de sirotâme"] = {
403638,
},
["La Reine écarlate"] = {
403711,
},
["La Dame des rêves"] = {
403733,
},
["L’Intemporelle"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Napalm de la Griffe noire"] = {
403906,
},
["Friandise pour Dragonnet rubis"] = {
404012,
},
["Bakar à fourrure noire"] = {
404018,
},
["Collier de piranha mille-morsures"] = {
404089,
},
["Morceaux de malabar"] = {
404090,
},
["Huile de foie de Skrog"] = {
404091,
},
["Poudre de poisson multifonction de Norukk"] = {
404092,
},
["Pâte de maquereau fermentée"] = {
404093,
},
["Encre de calmar des profondeurs"] = {
404094,
},
["Chair de crabe des îles séchée"] = {
404095,
},
["Œil de bar"] = {
404096,
},
["Bruffalon aux sept épices"] = {
404097,
},
["Argali flambe-dragon"] = {
404098,
},
["Côtelettes de mammouth triplement calcinées"] = {
404099,
},
["Canard volcanique"] = {
404100,
},
["Baie verte"] = {
404101,
},
["Fruit du Dragon frais"] = {
404102,
},
["Baie résurgente juteuse"] = {
404103,
},
["Sagittée de Morsebise séchée"] = {
404104,
},
["Pomme de terre exquise d’Ohn’ahra"] = {
404105,
},
["Pâte feuilletée"] = {
404106,
},
["Cacao amer en poudre de Thaldraszus"] = {
404107,
},
["Assortiment de quatre fromages"] = {
404108,
},
["Rations : surprise du scorpide"] = {
404109,
},
["Rations : soupe de palourdes de Terremine"] = {
404110,
},
["Rations : ragoût de la marche de l’Ouest"] = {
404111,
},
["Rations : chili de souffle de dragon"] = {
404112,
},
["Arme de base"] = {
404459,
},
["Pierres primordiales"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Viande séchée douteuse"] = {
404578,
},
["Négociation"] = {
404583,
},
["Combiner les fragments de recette"] = {
404592,
407373,
},
["Récupérer feuille, extérieur"] = {
404641,
},
["Siphonnage de pouvoir élémentaire"] = {
404696,
},
["Dérouler la feuille argentée"] = {
404670,
},
["Combiner la gelée"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Potion lumineuse puante"] = {
404840,
405832,
},
["Porte-spores"] = {
404859,
},
["Noyau élémentaire assombri"] = {
405064,
},
["Cœur d’orbe bourdonnant"] = {
405066,
},
["Auréole d’ombreflamme"] = {
405076,
},
["Eau curative"] = {
405097,
},
["Noyau élémentaire de poche"] = {
405165,
},
["Ours empaillé"] = {
405203,
},
["Montures carrées"] = {
405205,
},
["Adaptabilité sporiférique"] = {
405226,
},
["Renforcement de pierre primordiale"] = {
405335,
},
["Bâton d’Azuregos"] = {
405346,
},
["Imprégnation d’émeraude"] = {
405351,
},
["Habits du Vol draconique noir"] = {
405356,
},
["Imprégnation écarlate"] = {
405420,
},
["Siphon des éléments"] = {
405424,
},
["Imprégnation temporelle"] = {
405444,
},
["Imprégnation prismatique"] = {
405449,
},
["Imprégnation de pierre"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Totem de foyer morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
411375,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Ensemble de classe de paladin Vindicte 10.1 (2 pièces)"] = {
405549,
},
["Ensemble de classe de paladin Vindicte 10.1 (4 pièces)"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Ensemble de classe de guerrier Armes 10.1 (2 pièces)"] = {
405577,
},
["Ensemble de classe de guerrier Armes 10.1 (4 pièces)"] = {
405578,
},
["Ensemble de classe de guerrier Fureur 10.1 (2 pièces)"] = {
405579,
},
["Ensemble de classe de guerrier Fureur 10.1 (4 pièces)"] = {
405580,
},
["Ensemble de classe de guerrier Protection 10.1 (2 pièces)"] = {
405581,
},
["Ensemble de classe de guerrier Protection 10.1 (4 pièces)"] = {
405582,
},
["Vol à dos de Dragon stup-œuf-iant"] = {
405634,
},
["Parchemin de perception du reliquaire"] = {
405637,
},
["Essence de divination"] = {
405638,
},
["Cristal de divination d’azur"] = {
405639,
},
["Parure illusoire : spores"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Inversion de pétrification"] = {
405737,
},
["Enchantement d’œuf"] = {
405747,
},
["Éclosion d’œuf"] = {
405750,
},
["Maturation accélérée"] = {
405783,
},
["Éveil de mammouth"] = {
405795,
},
["Bâton de garde-spore"] = {
405803,
},
["Transmutation : dracothyste"] = {
405847,
},
["Gagner une première feuille"] = {
405852,
},
["Chaudron d’extrait de putrescence"] = {
405879,
405892,
},
["Matrice d’entraînement des Titans V"] = {
405937,
},
["Descente bouillonnante"] = {
405940,
},
["Sac de composants crin-d’hiver fait patte"] = {
405974,
},
["Cor de bataille en obsidienne"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Chaudron de flasques draconiques"] = {
406106,
},
["Écu d’ombreflamme de Dragonnet enchanté"] = {
406108,
},
["Renfort d’armure diapré"] = {
406214,
},
["Pierres-écailles adaptatives"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Spores de putréfaction persistante"] = {
406244,
},
["Ombreflamme agitée"] = {
406254,
},
["Garde-épaules couverts de spores"] = {
406266,
},
["Garde-bras en dracothyste adaptatifs"] = {
406267,
},
["Pièce d’armure trempée dans l’ombreflamme"] = {
406275,
},
["Application de renfort d’armure diapré"] = {
406295,
406298,
406299,
},
["Créer une étincelle d’ombreflamme"] = {
406381,
},
["Traqueur de récompense d’objectif public"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Écu d’ombreflamme de wyrm enchanté"] = {
406413,
},
["Écu d’ombreflamme d’Aspect enchanté"] = {
406418,
},
["Sacoche de spores guérisseuses"] = {
406448,
406823,
},
["Encens de l’amitié"] = {
406459,
},
["Encensoir de l’amitié"] = {
406477,
},
["Tables de vantardise djaradines"] = {
406610,
},
["Armoredon ardent"] = {
406637,
},
["Parchemin de téléportation : caveaux de Zskera"] = {
406714,
},
["Gouttelette sulfurique en suspension"] = {
406743,
},
["Mortier colvert"] = {
406870,
408230,
},
["Bombe de polarité"] = {
406905,
407005,
},
["Bombe de polarité EV-Lan"] = {
407019,
},
["Cailloux au gravier"] = {
407063,
407066,
},
["Cheddar charitable"] = {
407089,
407100,
},
["Ensemble : tenue de parade de diplomate saintevague"] = {
407401,
},
["Outil de minage des Titans"] = {
407410,
},
["Carte de contrôle des Titans"] = {
407418,
},
["Érosion de rocher"] = {
407422,
},
["Éclat de braise instable"] = {
407431,
},
["Atténuation de feu"] = {
407434,
},
["Anneaux de lien"] = {
407440,
},
["Éclat de braise tempéré"] = {
407446,
},
["Roland"] = {
407492,
},
["Jet d’échantillon"] = {
469242,
},
["Déchaînement de chaleur"] = {
407512,
},
["Focalisateur de mandefeu"] = {
407523,
},
["Embrasement astral"] = {
468717,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Caméra d’Éric"] = {
407886,
},
["Rochers drogbars"] = {
407895,
},
["Pierres drogbars"] = {
407903,
},
["Puissance des Drogbars"] = {
407939,
},
["Blaise"] = {
407918,
},
["Ambre"] = {
407921,
},
["Bufflouille azur"] = {
407926,
},
["Bufflouille émeraude"] = {
407930,
},
["Annuna"] = {
407932,
},
["Bufflouille écarlate"] = {
407933,
},
["Bufflouille de bronze"] = {
407935,
},
["Laitue"] = {
407946,
},
["Fusées d’ombreflamme"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Fredonate de jade"] = {
408023,
},
["Seigneur Stantley"] = {
408027,
},
["Homstrok sauvage"] = {
408032,
},
["Cheddar"] = {
408036,
},
["Homstrok dévoreur"] = {
408039,
},
["Rôdeur abyssal"] = {
408048,
},
["Bricolage : fusées d’ombreflamme"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Rôdeur gueule d’acier"] = {
408062,
},
["Poing contre poing de broufs"] = {
408067,
408231,
},
["Paulie"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Amador"] = {
408108,
},
["Brouf"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Coquille-de-diamant"] = {
408150,
},
["Timide"] = {
408153,
},
["Ti Poucet"] = {
408158,
},
["Sournois"] = {
408161,
},
["Coquille-de-rose"] = {
408163,
},
["Flambos"] = {
408165,
},
["Glissedrake méandrique : armure de couleur bleue et argent"] = {
408218,
},
["Glissedrake méandrique : armure de couleur jaune et argent"] = {
408220,
},
["Glissedrake méandrique : crinière blanche"] = {
408221,
},
["Glissedrake méandrique : corne de menton recourbée"] = {
408222,
},
["Glissedrake méandrique : gorge avec petits ailerons"] = {
408223,
},
["Conférer la pierre de weyrn"] = {
410504,
},
["Activation de pierre de weyrn"] = {
408234,
},
["Aile-de-schiste strié"] = {
408251,
},
["Aile-de-schiste tachée de suie"] = {
408252,
},
["Aile-de-schiste vorace"] = {
408253,
},
["Aile-de-schiste dévoreur"] = {
408254,
},
["Vipierre"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Vipère d’escarpe jade"] = {
408265,
},
["Rune sifflante"] = {
408271,
409654,
409659,
409660,
},
["Rune de Vantus : Aberrus, le creuset de l’Ombre"] = {
408272,
409611,
410290,
410291,
},
["Contrat : Flairans de Terreau"] = {
408278,
409664,
409665,
409666,
},
["Alliage de l’ombre"] = {
408282,
},
["Annihilateur redoutable de l’ombre"] = {
408283,
408711,
},
["Boucle de ceinture de l’ombre"] = {
408288,
},
["Anneau de sauvetage résistant à la chaleur"] = {
408299,
},
["Aquapo"] = {
408308,
},
["Phalène cherche-cœur"] = {
408311,
},
["Gliss, le roi de la glisse"] = {
408313,
},
["Terralène"] = {
408314,
},
["Larmalène"] = {
408317,
},
["Cape de spores ondulante"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Targe d’impact de l’ombre"] = {
408326,
408392,
},
["Sénéga"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Statuette de puissance anticipée"] = {
408397,
},
["Figurine de la tempête imminente"] = {
408398,
},
["Faucheur flairan"] = {
408467,
},
["Combiner les fragments de dracothyste"] = {
408595,
},
["Globe terradiance"] = {
408607,
},
["Éclat de cristal instable"] = {
408609,
},
["Scutelle de flagelleur des profondeurs robuste"] = {
408612,
},
["Épine de cristalépine fracturée"] = {
408625,
},
["Aile-de-schiste ignée"] = {
408627,
},
["Amulette de magma drake-forgée"] = {
408631,
},
["Braise du crépuscule attisée"] = {
408641,
408644,
},
["Aile-de-schiste de cobalt"] = {
408647,
},
["Aile-de-schiste incandescent"] = {
408648,
},
["Aile-de-schiste ombreflamme"] = {
408649,
},
["Aile-de-schiste cataloguée"] = {
408651,
},
["Hurlement fumant"] = {
408652,
},
["Porte-roche"] = {
408653,
},
["Aile-de-schiste sablonneuse"] = {
408654,
},
["Museau"] = {
408655,
},
["Ashkandur, Fléau de la Confrérie"] = {
408790,
},
["Appât de magma ancien"] = {
408913,
},
["Appât de magma"] = {
408915,
},
["Roggy"] = {
408949,
},
["Glissedrake du gladiateur d’obsidienne"] = {
408977,
},
["Escargot de guerre vicieux"] = {
409032,
409034,
},
["Objet de valeur des Flairans de Terreau"] = {
409074,
},
["Souvenir de liens renoués"] = {
409092,
},
["Boussole d’explorateur honoraire"] = {
409125,
},
["Mitaines d’excavation flairanes"] = {
409147,
},
["Conférer des souvenirs anciens"] = {
409218,
},
["Appât à pince-de-magma"] = {
409265,
409269,
},
["Explosion extinctrice"] = {
419278,
419282,
},
["Appât à flagelleur des profondeurs"] = {
409308,
409309,
},
["Lunettes du combattant d’obsidienne en tissu"] = {
409351,
},
["Lunettes du combattant d’obsidienne en cuir"] = {
409353,
},
["Lunettes du combattant d’obsidienne en mailles"] = {
409355,
},
["Lunettes du combattant d’obsidienne en plaques"] = {
409356,
},
["Étoile silencieuse"] = {
409434,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Insigne des Flairans de Terreau"] = {
409490,
409643,
411580,
425591,
},
["Ensemble : tenue expérimentale de Dragon noir ouvragée"] = {
409603,
},
["Trousse médicale de campagne"] = {
409839,
409923,
},
["Cendres d’ombreflamme flamboyantes"] = {
409891,
},
["Tambour de Dinn"] = {
410127,
},
["Brouette de recherches"] = {
410132,
},
["Écaille de Dragon perdue"] = {
410137,
410148,
},
["Rituel magmatique"] = {
410172,
},
["Encas déchirant"] = {
410267,
},
["Pince claquante"] = {
410288,
},
["Globule de paillettes gélatineuses"] = {
410322,
},
["Bravoure"] = {
410530,
413922,
},
["Réserve de lave en fusion"] = {
410610,
},
["Secousses telluriques"] = {
410792,
},
["Pince claquante colorée"] = {
410931,
},
["Pierre d’âme de madame Ombre"] = {
412234,
},
["Invocation de la sagesse de Sénégos"] = {
410944,
},
["Ajouter l’affixe Enchevêtré à la clé mythique"] = {
411013,
},
["Ajouter l’affixe Affligé à la clé mythique"] = {
411014,
},
["Ajouter l’affixe Incorporel à la clé mythique"] = {
411015,
},
["Nouveau tonique flairan « Anti-sniff »"] = {
411060,
},
["Linfo"] = {
411110,
},
["Examiner l’appareil"] = {
411137,
},
["Ensemble : parure du renouveau azur"] = {
411139,
},
["Sels à renifler"] = {
411211,
},
["Ysergle"] = {
411448,
},
["Désamorçage élémentaire"] = {
411472,
},
["Bout de rocher"] = {
411474,
},
["Donner la carte à Myrrit"] = {
411553,
414403,
},
["Scorpion gangrecristal"] = {
411565,
},
["Symbole d’amitié"] = {
411602,
},
["Lier la clé mythique au donjon de la cime du Vortex"] = {
411613,
},
["Sculpte-volcans"] = {
411634,
},
["Bannière du cauchemar"] = {
411653,
},
["Récupération des dessins"] = {
411656,
411662,
411663,
411665,
},
["Baa’lial"] = {
411791,
},
["Création de Vipierre"] = {
411706,
},
["Ensemble : chaperon et cape d’inimitié"] = {
411727,
},
["Combinaison de fragments"] = {
411729,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Anneau flamboyant d’ostentation"] = {
411794,
},
["Granule de Nasz’uro"] = {
411800,
},
["Frénésie de Fyrakka"] = {
411812,
},
["Appliquer une boucle de ceinture de l’ombre"] = {
411897,
411898,
411899,
},
["Pennon d’obsidienne"] = {
412015,
},
["Drake de l’Aile-du-Néant cavernicole"] = {
412088,
},
["Frappe temporelle"] = {
419290,
},
["Ajouter l’affixe Protection à la clé mythique"] = {
412150,
},
["Tulle temporel renforcé"] = {
412350,
},
["Pennon de légende d’obsidienne"] = {
412530,
},
["Voie des Naaru"] = {
412555,
},
["Transmogrifieur éthérien"] = {
412643,
},
["Cinq écus d’ombreflamme de Dragonnet"] = {
412767,
},
["Dix écus d’ombreflamme de Dragonnet"] = {
412773,
},
["Quinze écus d’ombreflamme de Dragonnet"] = {
412776,
},
["Dix écus d’ombreflamme de Drake"] = {
412779,
},
["Cinq écus d’ombreflamme de Drake"] = {
412780,
},
["Quinze écus d’ombreflamme de Drake"] = {
412786,
},
["Charme d’intelligence"] = {
412909,
1239890,
},
["Pennon de légende écarlate"] = {
412912,
},
["Ensemble : ornements radieux de vagabondage"] = {
412949,
},
["Ensemble : ornements aquatiques de vagabondage"] = {
412950,
},
["Ensemble : ornements prune de vagabondage"] = {
412951,
},
["Ensemble : ornements décolorés de vagabondage"] = {
412952,
},
["Ensemble : ornements bruns de vagabondage"] = {
412953,
},
["Ensemble : ornements camouflage de vagabondage"] = {
412954,
},
["Ensemble : ornements profonds de vagabondage"] = {
412955,
},
["Ensemble : ornements nuageux de vagabondage"] = {
412956,
},
["Ensemble : ornements herbeux de vagabondage"] = {
412957,
},
["Ensemble : ornements vifs de vagabondage"] = {
412958,
},
["Ensemble : ornements sépia de vagabondage"] = {
412960,
},
["Ensemble : ornements radieux d’errance"] = {
412966,
},
["Ensemble : ornements aquatiques d’errance"] = {
412967,
},
["Ensemble : ornements prune d’errance"] = {
412968,
},
["Ensemble : ornements décolorés d’errance"] = {
412969,
},
["Ensemble : ornements bruns d’errance"] = {
412970,
},
["Ensemble : ornements camouflage d’errance"] = {
412971,
},
["Ensemble : ornements profonds d’errance"] = {
412973,
},
["Ensemble : ornements nuageux d’errance"] = {
412974,
},
["Ensemble : ornements herbeux d’errance"] = {
412975,
},
["Ensemble : ornements vifs d’errance"] = {
412976,
},
["Ensemble : ornements sépia d’errance"] = {
412977,
},
["Charme de mannequin"] = {
413025,
},
["Combiner les flammes"] = {
413033,
},
["Sifflet de Sentinelle"] = {
413061,
},
["Renforcer l’essence spectrale"] = {
413086,
},
["Piège temporel !"] = {
413111,
},
["Accomplit un rituel"] = {
413113,
417799,
},
["Réparation de brevet de l’Aube d’argent"] = {
413253,
},
["Détruire le sceau de Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glyphe des Shath’Yar"] = {
416125,
416137,
},
["Cœur tonnerre"] = {
413419,
},
["Chapeau glaciaire"] = {
413490,
},
["Épaulettes glaciaires"] = {
413491,
},
["Attache glaciaire"] = {
413492,
},
["Jambières glaciaires"] = {
413494,
},
["Chaussures glaciaires"] = {
413495,
},
["Casque polaire"] = {
413496,
},
["Spallières polaires"] = {
413497,
},
["Ceinture polaire"] = {
413498,
},
["Jambières polaires"] = {
413499,
},
["Chauffe-pieds polaires"] = {
413500,
},
["Couronne glacécaille"] = {
413501,
},
["Protège-épaules glacécaille"] = {
413502,
},
["Baudrier glacécaille"] = {
413503,
},
["Jambières glacécaille"] = {
413504,
},
["Croquenots glacécaille"] = {
413505,
},
["Camail plaie-de-glace"] = {
413506,
},
["Mantelet plaie-de-glace"] = {
413507,
},
["Sangle plaie-de-glace"] = {
413508,
},
["Jambières plaie-de-glace"] = {
413509,
},
["Pataugeurs plaie-de-glace"] = {
413510,
},
["Épée de guerre de Caer Darrow"] = {
413511,
},
["Dague de Darrow"] = {
413512,
},
["Protecteur de Comté-de-Darrow"] = {
413513,
},
["Berceuse de Mirah"] = {
413514,
},
["Esquille changeante"] = {
413515,
},
["Heaume de puissance rémanente"] = {
413516,
},
["Coiffure de fureur-du-ciel"] = {
413517,
},
["Force de Menethil"] = {
413518,
},
["Scrute-âme"] = {
413519,
},
["Pâture de Minuit"] = {
413520,
},
["Croc de la tisseuse"] = {
413521,
},
["Larme de la veuve"] = {
413522,
},
["Lame d’ombre"] = {
413523,
},
["Édit du croisé racheté"] = {
413524,
},
["Fabrication de grappin"] = {
413666,
},
["Ranger le grappin"] = {
413668,
},
["Fragment paracausal de Seschenal"] = {
413711,
418896,
},
["Distribuer l’équipement"] = {
413724,
},
["Persuasion nérubienne"] = {
413738,
},
["Lame de pouvoir impie"] = {
413739,
},
["Hache des os fracassés"] = {
413740,
},
["Le rote-peste"] = {
413741,
},
["Brassards de vengeance"] = {
413742,
},
["Gemme des Nérubiens"] = {
413743,
},
["Le dernier rêve"] = {
413744,
},
["Cage thoracique d’assemblage en plaques"] = {
413745,
},
["Lame du séraphin déchu"] = {
413746,
},
["Manchettes de l’âme moissonnée"] = {
413747,
},
["Cœur algide enchâssé"] = {
413748,
},
["Le visage du destin funeste"] = {
413749,
},
["Héraut de mort"] = {
413750,
},
["Regard glacé du wyrm de givre"] = {
413751,
},
["Regard algide du wyrm de givre"] = {
413752,
},
["Aube du décès"] = {
413753,
},
["Robe longue nécrotique"] = {
413754,
},
["Gantelets de l’Implacable"] = {
413755,
},
["Bottes de déplacement"] = {
413756,
},
["Pari de la mort"] = {
413757,
},
["Ceinture du mentor"] = {
413758,
},
["Servobras remplacé"] = {
413759,
},
["Semelles perdues de Lucien"] = {
413761,
},
["Voile de magie interdite"] = {
413788,
},
["Céréales pestiférées"] = {
413824,
},
["Pterreurdactyle écarlate"] = {
413825,
},
["Griffon du port"] = {
413827,
},
["Révéler un parchemin ancien"] = {
413869,
413906,
},
["Identifier un casque"] = {
413876,
},
["Identifier des épaulettes"] = {
413877,
},
["Identifier un plastron"] = {
413878,
},
["Identifier des brassards"] = {
413879,
},
["Identifier des gantelets"] = {
413880,
},
["Identifier une ceinture"] = {
413881,
},
["Identifier des jambières"] = {
413882,
},
["Identifier des bottes"] = {
413883,
},
["Mantelet glacial singulier"] = {
413903,
},
["Extraction d’essence perdue dans le temps"] = {
413920,
},
["Profanation avec étoffe maudite"] = {
414097,
},
["Profanation avec cuir dépéri"] = {
414098,
},
["Profanation avec écailles flagellées"] = {
414099,
},
["Profanation avec métal de non-mort"] = {
414100,
},
["Coiffe de réflexion élaborée"] = {
414103,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
