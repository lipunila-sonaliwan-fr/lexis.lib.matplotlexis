&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : barres et statistiques (données fictives).

procedure EX_BARRES_GROUPEES
  && Barres groupées et étiquettes de valeurs (bar_label)
  locale especes = {"Adélie", "Jugulaire", "Papou"}
  locale mesures = {{"bec", {38.8, 48.8, 47.5}}, {"aile", {18.3, 18.4, 14.9}}, {"nageoire", {189.9, 195.8, 217.2}}}
  locale x = np.arange(3)
  locale larg = 0.25
  locale r = plt.subplots({figsize = {8, 4.5}})
  locale ax = r.ax
  pour i = 1 a #mesures
    locale decal = larg * (i - 1)
    locale b = ax:bar(np.add(x, decal), mesures[i][2], larg, {label = mesures[i][1]})
    ax:bar_label(b, {padding = 3, fmt = "%.1f", fontsize = 8})
  suivant
  ax:set_ylabel("longueur (mm)")
  ax:set_title("Mesures moyennes de manchots imaginaires")
  ax:set_xticks(np.add(x, larg), especes)
  ax:legend({loc = "upper left", ncols = 3})
  ax:set_ylim(0, 250)
retourner

procedure EX_BARRES_EMPILEES
  && Barres empilées (bottom)
  locale annees = {"2021", "2022", "2023", "2024", "2025"}
  locale series = {{"produit A", {20, 35, 30, 35, 27}}, {"produit B", {25, 32, 34, 20, 25}}, {"produit C", {12, 15, 18, 22, 30}}}
  locale bas = {0, 0, 0, 0, 0}
  locale r = plt.subplots({figsize = {7, 4.5}})
  pour chaque s dans series
    locale b = r.ax:bar(annees, s[2], 0.6, {bottom = copier(bas), label = s[1]})
    r.ax:bar_label(b, {label_type = "center", color = "white", fontsize = 9})
    pour i = 1 a 5
      bas[i] += s[2][i]
    suivant
  suivant
  r.ax:set_title("Ventes empilées par produit (unités fictives)")
  r.ax:legend({loc = "upper left"})
  r.ax:set_ylim(0, 100)
retourner

procedure EX_BARRES_HORIZONTALES
  && Barres horizontales triées, couleurs d'une carte
  locale noms = {"Lyra", "Orion", "Vega", "Altaïr", "Deneb", "Rigel", "Sirius", "Castor"}
  locale valeurs = {23, 45, 12, 67, 34, 89, 56, 41}
  locale ordre = np.argsort(valeurs)
  locale n2 = {}, v2 = {}, c2 = {}
  locale cm = plt.get_cmap("viridis")
  pour k = 1 a #ordre
    inserer(n2, noms[ordre[k]])
    inserer(v2, valeurs[ordre[k]])
    inserer(c2, cm:couleur(k / #ordre))
  suivant
  locale r = plt.subplots({figsize = {7, 4.5}})
  locale b = r.ax:barh(n2, v2, {color = c2})
  r.ax:bar_label(b, {padding = 3})
  r.ax:set_xlabel("score")
  r.ax:set_title("Classement (barh)")
  r.ax.spines.right:set_visible(faux)
  r.ax.spines.top:set_visible(faux)
  r.ax:set_xlim(0, 100)
retourner

procedure EX_HACHURES
  && Hachures des barres
  locale motifs = {"/", "\\", "|", "-", "+", "x", "o", ".", "//", "xx"}
  locale r = plt.subplots({figsize = {8, 3.8}})
  pour i = 1 a #motifs
    r.ax:bar(i, 3 + mod(i * 7, 5), {color = "white", edgecolor = "C" + chaine(mod(i - 1, 10)), hatch = motifs[i], label = motifs[i]})
  suivant
  r.ax:set_xticks(np.arange(1, 11), motifs)
  r.ax:set_title("Motifs de hachures")
retourner

procedure EX_GANTT
  && Diagramme de Gantt avec broken_barh
  locale r = plt.subplots({figsize = {8, 3.5}})
  locale ax = r.ax
  locale taches = {{"Conception", {{0, 3}}}, {"Développement", {{2, 6}, {9, 2}}}, {"Tests", {{6, 2}, {10, 2}}}, {"Livraison", {{12, 1}}}}
  pour i = 1 a #taches
    ax:broken_barh(taches[i][2], {(#taches - i) * 10 + 2, 7}, {facecolors = "C" + chaine(i - 1)})
  suivant
  locale pos = {}, noms = {}
  pour i = 1 a #taches
    inserer(pos, (#taches - i) * 10 + 5.5)
    inserer(noms, taches[i][1])
  suivant
  ax:set_yticks(pos, noms)
  ax:set_xlabel("semaine")
  ax:set_xlim(0, 14)
  ax:grid(vrai, {axis = "x", alpha = 0.4})
  ax:set_title("Planning (broken_barh)")
retourner

procedure EX_HISTOGRAMME
  && Histogramme normalisé et densité théorique
  np.seed(19680801)
  locale mu = 100, sigma = 15
  locale x = np.normal(mu, sigma, 600)
  locale r = plt.subplots({figsize = {7, 4.3}})
  locale h = r.ax:hist(x, 30, {density = vrai, color = "C0", alpha = 0.75, edgecolor = "white", label = "échantillon"})
  locale bins = h.bins
  locale y = {}
  pour chaque b dans bins
    inserer(y, 1 / (racine(2 * pi()) * sigma) * exp(-0.5 * ((b - mu) / sigma) ^ 2))
  suivant
  r.ax:plot(bins, y, "--", {color = "C3", lw = 2, label = "loi normale"})
  r.ax:set_xlabel("valeur")
  r.ax:set_ylabel("densité")
  r.ax:set_title("Histogramme : $\\mu = 100$, $\\sigma = 15$")
  r.ax:legend()
retourner

procedure EX_HISTOGRAMMES_MULTIPLES
  && Histogrammes : superposés, empilés, en traits, cumulés
  np.seed(2)
  locale a = np.normal(0, 1, 400), b = np.normal(1.5, 0.7, 300), c = np.normal(-1, 1.3, 250)
  locale r = plt.subplots(2, 2, {figsize = {8.5, 6}})
  r.axs[1][1]:hist({a, b, c}, 20, {label = {"A", "B", "C"}})
  r.axs[1][1]:set_title("côte à côte")
  r.axs[1][1]:legend()
  r.axs[1][2]:hist({a, b, c}, 20, {stacked = vrai, label = {"A", "B", "C"}})
  r.axs[1][2]:set_title("empilés")
  r.axs[2][1]:hist(a, 25, {histtype = "step", lw = 2, label = "A"})
  r.axs[2][1]:hist(b, 25, {histtype = "stepfilled", alpha = 0.4, label = "B"})
  r.axs[2][1]:set_title("step et stepfilled")
  r.axs[2][1]:legend()
  r.axs[2][2]:hist(a, 40, {cumulative = vrai, density = vrai, histtype = "step", lw = 2})
  r.axs[2][2]:set_title("fonction de répartition")
  r.axs[2][2]:grid(vrai, {alpha = 0.3})
retourner

procedure EX_HIST2D_HEXBIN
  && Densités à deux dimensions : hist2d et hexbin
  np.seed(5)
  locale d = np.multivariate_normal({0, 0}, {{1, 0.7}, {0.7, 1.5}}, 3000)
  locale r = plt.subplots(1, 2, {figsize = {10, 4.2}})
  locale h = r.axs[1][1]:hist2d(d.x, d.y, 30, {cmap = "Blues"})
  r.fig:colorbar(h.image, {ax = r.axs[1][1], label = "effectif"})
  r.axs[1][1]:set_title("hist2d")
  locale hb = r.axs[1][2]:hexbin(d.x, d.y, {gridsize = 22, cmap = "inferno"})
  r.fig:colorbar(hb, {ax = r.axs[1][2]})
  r.axs[1][2]:set_title("hexbin")
retourner

procedure EX_BOITES
  && Boîtes à moustaches
  np.seed(10)
  locale donnees = {np.normal(0, 1, 100), np.normal(1, 1.5, 100), np.exponential(1, 100), np.uniform(-2, 3, 100)}
  locale r = plt.subplots(1, 2, {figsize = {9, 4}})
  r.axs[1][1]:boxplot(donnees, {tick_labels = {"normale", "large", "expo.", "uniforme"}})
  r.axs[1][1]:set_title("boxplot")
  r.axs[1][2]:boxplot(donnees, {patch_artist = vrai, notch = vrai, showmeans = vrai, vert = faux, ;
                               tick_labels = {"normale", "large", "expo.", "uniforme"}})
  r.axs[1][2]:set_title("remplies, encochées, horizontales")
retourner

procedure EX_VIOLONS
  && Diagrammes en violon
  np.seed(11)
  locale donnees = {}
  pour i = 1 a 4
    inserer(donnees, np.normal(0, i * 0.5 + 0.3, 200))
  suivant
  inserer(donnees, np.concatenate(np.normal(-2, 0.5, 100), np.normal(2, 0.6, 100)))
  locale r = plt.subplots({figsize = {8, 4.2}})
  r.ax:violinplot(donnees, {showmedians = vrai})
  r.ax:set_xticks({1, 2, 3, 4, 5}, {"σ=0,8", "σ=1,3", "σ=1,8", "σ=2,3", "bimodale"})
  r.ax:set_title("violinplot : estimation de densité par noyau")
  r.ax:grid(vrai, {axis = "y", alpha = 0.3})
retourner

procedure EX_NUAGE_COULEUR
  && Nuage de points coloré par une valeur, tailles variables, barre de couleurs
  np.seed(19680801)
  locale n = 120
  locale x = np.rand(n), y = np.rand(n)
  locale c = {}, s = {}
  pour i = 1 a n
    inserer(c, racine((x[i] - 0.5) ^ 2 + (y[i] - 0.5) ^ 2))
    inserer(s, 30 + 400 * np.rand())
  suivant
  locale r = plt.subplots({figsize = {7, 5}})
  locale sc = r.ax:scatter(x, y, s, c, {cmap = "plasma", alpha = 0.75, edgecolors = "black", linewidths = 0.5})
  r.fig:colorbar(sc, {label = "distance au centre"})
  r.ax:set_title("scatter : couleur et taille")
  r.ax:set_aspect("equal")
retourner

procedure EX_REGRESSION
  && Régression linéaire (polyfit) et ajustement de degré 3
  np.seed(4)
  locale x = np.linspace(0, 10, 40)
  locale y = {}
  pour chaque v dans x
    inserer(y, 0.05 * v ^ 3 - 0.6 * v ^ 2 + 2 * v + 3 + np.normal(0, 1.2))
  suivant
  locale p1 = np.polyfit(x, y, 1)
  locale p3 = np.polyfit(x, y, 3)
  locale xx = np.linspace(0, 10, 200)
  plt.figure({figsize = {7, 4.3}})
  plt.scatter(x, y, {color = "k", s = 18, label = "mesures", zorder = 3})
  plt.plot(xx, np.polyval(p1, xx), {label = "degré 1 : y = " + plt.formater(p1[1], "%.2f") + " x + " + plt.formater(p1[2], "%.2f")})
  plt.plot(xx, np.polyval(p3, xx), {label = "degré 3"})
  plt.legend()
  plt.title("Ajustements polynomiaux (np.polyfit)")
  plt.text(0.98, 0.04, "r = " + plt.formater(np.corrcoef(x, y), "%.3f"), {transform = "axes", ha = "right"})
retourner

procedure EX_CAMEMBERT
  && Camembert : secteur détaché, pourcentages, ombre
  locale parts = {35, 25, 20, 12, 8}
  locale noms = {"Énergie", "Transport", "Logement", "Alimentation", "Loisirs"}
  locale r = plt.subplots({figsize = {6.5, 5}})
  r.ax:pie(parts, {labels = noms, autopct = "%1.1f%%", explode = {0.08, 0, 0, 0, 0}, startangle = 90, shadow = vrai, ;
                  wedgeprops = {edgecolor = "white", linewidth = 1.5}})
  r.ax:set_title("Répartition d'un budget fictif")
retourner

procedure EX_ANNEAUX
  && Anneaux imbriqués (wedgeprops width)
  locale ext = {60, 32, 38}
  locale int = {25, 35, 12, 20, 18, 20}
  locale cm = plt.get_cmap("tab20c")
  locale ce = {cm:couleur(0), cm:couleur(0.2), cm:couleur(0.4)}
  locale ci = {cm:couleur(0.05), cm:couleur(0.1), cm:couleur(0.25), cm:couleur(0.3), cm:couleur(0.45), cm:couleur(0.5)}
  locale r = plt.subplots({figsize = {6, 5}})
  r.ax:pie(ext, {radius = 1, colors = ce, labels = {"A", "B", "C"}, wedgeprops = {width = 0.3, edgecolor = "w"}})
  r.ax:pie(int, {radius = 0.7, colors = ci, wedgeprops = {width = 0.3, edgecolor = "w"}})
  r.ax:set_title("Anneaux imbriqués")
retourner

procedure EX_AIRES_EMPILEES
  && stackplot
  locale annees = np.arange(2000, 2026)
  locale a = {}, b = {}, c = {}
  pour chaque v dans annees
    locale t = v - 2000
    inserer(a, 10 + t * 0.5)
    inserer(b, 5 + 4 * sin(t / 3) + t * 0.2)
    inserer(c, 2 + t * t * 0.03)
  suivant
  plt.figure({figsize = {7.5, 4.2}})
  plt.stackplot(annees, {a, b, c}, {labels = {"source A", "source B", "source C"}, alpha = 0.85})
  plt.legend({loc = "upper left"})
  plt.margins(0, 0)
  plt.title("stackplot : contributions cumulées")
  plt.xlabel("année")
retourner

procedure EX_EVENEMENTS
  && eventplot : instants d'événements (« raster »)
  np.seed(8)
  locale trains = {}
  pour i = 1 a 6
    inserer(trains, np.sort(np.uniform(0, 10, 15 + i * 4)))
  suivant
  plt.figure({figsize = {7.5, 3.8}})
  plt.eventplot(trains, {colors = {"C0", "C1", "C2", "C3", "C4", "C5"}, linelengths = 0.7})
  plt.xlabel("temps (s)")
  plt.ylabel("neurone")
  plt.title("eventplot")
retourner
