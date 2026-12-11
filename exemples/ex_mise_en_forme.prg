&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : styles, mises en page, formats, pièces, tableaux, animation.

procedure EX_STYLE_GGPLOT
  && Feuille de style « ggplot » (plt.style_use)
  plt.style_use("ggplot")
  np.seed(12)
  locale r = plt.subplots(1, 2, {figsize = {9, 3.8}})
  locale x = np.linspace(0, 10, 100)
  pour k = 1 a 4
    r.axs[1][1]:plot(x, np.add(np.sin(np.add(x, k)), k * 0.5), {label = "série " + chaine(k)})
  suivant
  r.axs[1][1]:legend()
  r.axs[1][1]:set_title("courbes")
  r.axs[1][2]:hist(np.normal(0, 1, 500), 25)
  r.axs[1][2]:set_title("histogramme")
  r.fig:suptitle("style ggplot")
  && le style est rétabli par la galerie après chaque exemple
retourner

procedure EX_STYLE_SOMBRE
  && Fond sombre (dark_background)
  plt.style_use("dark_background")
  locale x = np.linspace(0, 4 * pi(), 300)
  plt.figure({figsize = {7, 4}})
  pour k = 1 a 5
    plt.plot(x, np.multiply(np.sin(np.multiply(x, 1 + k * 0.15)), 1 - k * 0.12), {lw = 2})
  suivant
  plt.title("dark_background")
  plt.xlabel("t")
retourner

procedure EX_STYLES_COMPARES
  && Même graphique dans plusieurs styles
  locale styles = {"default", "seaborn-darkgrid", "bmh", "fivethirtyeight", "Solarize_Light2", "grayscale"}
  locale x = np.linspace(0, 10, 50)
  locale fig = plt.figure({figsize = {11, 6.5}})
  pour i = 1 a #styles
    plt.style_use(styles[i])
    locale ax = fig:add_subplot(2, 3, i)
    pour k = 1 a 3
      ax:plot(x, np.add(np.sin(np.add(x, k)), k), {label = "k=" + chaine(k)})
    suivant
    ax:set_title(styles[i], {fontsize = 11})
  suivant
retourner

procedure EX_MOSAIQUE
  && subplot_mosaic : mise en page nommée
  np.seed(6)
  locale r = plt.subplot_mosaic("AAB;CDB", {figsize = {9, 5.5}})
  locale d = r.axd
  d.A:plot(np.cumsum(np.normal(0, 1, 200)))
  d.A:set_title("A : marche aléatoire")
  d.B:barh({"x", "y", "z"}, {3, 7, 5}, {color = {"C1", "C2", "C3"}})
  d.B:set_title("B")
  d.C:scatter(np.rand(50), np.rand(50), {c = "C4"})
  d.C:set_title("C")
  d.D:pie({1, 2, 3})
  d.D:set_title("D")
  r.fig:suptitle("subplot_mosaic(\"AAB;CDB\")")
retourner

procedure EX_GRILLE_IRREGULIERE
  && subplot2grid et rapports de largeurs
  np.seed(9)
  plt.figure({figsize = {8.5, 5.5}})
  locale a1 = plt.subplot2grid({3, 3}, {0, 0}, {colspan = 3})
  locale a2 = plt.subplot2grid({3, 3}, {1, 0}, {colspan = 2})
  locale a3 = plt.subplot2grid({3, 3}, {1, 2}, {rowspan = 2})
  locale a4 = plt.subplot2grid({3, 3}, {2, 0})
  locale a5 = plt.subplot2grid({3, 3}, {2, 1})
  locale x = np.linspace(0, 6, 100)
  a1:plot(x, np.sin(x))
  a1:set_title("colspan = 3")
  a2:plot(x, np.cos(x), "C1")
  a2:set_title("colspan = 2")
  a3:hist(np.normal(0, 1, 300), 15, {orientation = "horizontal", color = "C2"})
  a3:set_title("rowspan = 2")
  a4:scatter(np.rand(30), np.rand(30), {color = "C3"})
  a5:bar({"a", "b", "c"}, {2, 5, 3}, {color = "C4"})
retourner

fonction EUROS(v, pos)
  && formateur de graduation personnalisé
retourner plt.formater(v / 1000, "{:,.0f}") + " k€"

procedure EX_FORMATS
  && Formateurs et localisateurs de graduations
  locale r = plt.subplots(1, 3, {figsize = {11, 3.6}})
  locale x = np.linspace(0, 1, 50)
  r.axs[1][1]:plot(x, np.power(x, 2))
  r.axs[1][1].yaxis:set_major_formatter(plt.percentformatter(1))
  r.axs[1][1].xaxis:set_major_locator(plt.multiplelocator(0.25))
  r.axs[1][1]:set_title("PercentFormatter")
  locale ca = {120000, 185000, 240000, 310000, 290000, 360000}
  r.axs[1][2]:bar({"2020", "2021", "2022", "2023", "2024", "2025"}, ca, {color = "C2"})
  r.axs[1][2].yaxis:set_major_formatter(plt.funcformatter(@EUROS))
  r.axs[1][2]:set_title("FuncFormatter")
  locale f = np.logspace(1, 6, 30)
  r.axs[1][3]:semilogx(f, np.sin(np.log10(f)))
  r.axs[1][3].xaxis:set_major_formatter(plt.engformatter("Hz"))
  r.axs[1][3]:set_title("EngFormatter")
  pour chaque ax dans r.axs[1]
    ax:grid(vrai, {alpha = 0.3})
  suivant
retourner

procedure EX_PIECES
  && Pièces géométriques (patches)
  locale r = plt.subplots({figsize = {7, 5.5}})
  locale ax = r.ax
  ax:add_patch(plt.rectangle({0.1, 0.1}, 0.3, 0.2, {facecolor = "C0", edgecolor = "k", angle = 15}))
  ax:add_patch(plt.circle({0.7, 0.3}, 0.15, {facecolor = "C1", alpha = 0.7}))
  ax:add_patch(plt.ellipse({0.3, 0.65}, 0.35, 0.15, {angle = -30, facecolor = "C2", edgecolor = "k", hatch = "//"}))
  ax:add_patch(plt.polygon({{0.6, 0.6}, {0.9, 0.65}, {0.8, 0.9}, {0.55, 0.85}}, {facecolor = "C3", alpha = 0.6}))
  ax:add_patch(plt.wedge({0.85, 0.15}, 0.12, 30, 300, {facecolor = "C4"}))
  ax:add_patch(plt.regularpolygon({0.15, 0.85}, 6, 0.1, {facecolor = "C5", edgecolor = "k"}))
  ax:add_patch(plt.arc({0.5, 0.45}, 0.3, 0.3, {theta1 = 0, theta2 = 270, color = "C6", linewidth = 3}))
  ax:add_patch(plt.fancybboxpatch({0.38, 0.9}, 0.12, 0.05, {boxstyle = "round,pad=0.02", facecolor = "#ffffcc", edgecolor = "0.5"}))
  ax:set_xlim(0, 1)
  ax:set_ylim(0, 1)
  ax:set_aspect("equal")
  ax:set_title("Rectangle, Circle, Ellipse, Polygon, Wedge, RegularPolygon, Arc")
retourner

procedure EX_TABLEAU
  && Barres empilées avec un tableau de valeurs (ax.table)
  locale donnees = {{66386, 174296, 75131, 577908, 32015}, {58230, 381139, 78045, 99308, 160454}, {89135, 80552, 152558, 497981, 603535}}
  locale colonnes = {"Gel", "Vent", "Inondation", "Séisme", "Grêle"}
  locale lignes = {"an 1", "an 2", "an 3"}
  locale r = plt.subplots({figsize = {8, 5}})
  locale bas = {0, 0, 0, 0, 0}
  locale texte_cel = {}
  pour i = 1 a 3
    r.ax:bar(np.add(np.arange(5), 0.5), np.divide(donnees[i], 1000), 0.5, {bottom = np.divide(copier(bas), 1000), color = "C" + chaine(i - 1), label = lignes[i]})
    locale l = {}
    pour j = 1 a 5
      bas[j] += donnees[i][j]
      inserer(l, plt.formater(donnees[i][j] / 1000, "%.1f"))
    suivant
    inserer(texte_cel, l)
  suivant
  r.ax:table({cellText = texte_cel, rowLabels = lignes, colLabels = colonnes, rowColours = {"C0", "C1", "C2"}, loc = "bottom"})
  r.ax:set_xticks({})
  r.ax:set_ylabel("pertes (milliers)")
  r.ax:set_title("Pertes par catastrophe (données fictives)")
  r.ax:set_xlim(0, 5)
retourner

procedure EX_LEGENDE_EXTERIEURE
  && Légende hors du cadre (bbox_to_anchor) et légende de figure
  locale x = np.linspace(0, 10, 100)
  locale r = plt.subplots({figsize = {8, 4}})
  pour k = 1 a 6
    r.ax:plot(x, np.multiply(np.sin(np.add(x, k * 0.6)), 1 + k * 0.15), {label = "courbe " + chaine(k)})
  suivant
  r.ax:legend({loc = "upper left", bbox_to_anchor = {1.02, 1}, title = "Séries", frameon = faux})
  r.ax:set_title("Légende à l'extérieur, à droite")
retourner

procedure EX_TEXTES
  && Textes : alignements, rotations, couleurs, boîtes
  locale r = plt.subplots({figsize = {7.5, 5}})
  locale ax = r.ax
  ax:set_xlim(0, 10)
  ax:set_ylim(0, 10)
  pour chaque ha dans {{"left", 2}, {"center", 5}, {"right", 8}}
    ax:axvline(ha[2], {color = "0.85", lw = 0.8})
    ax:text(ha[2], 8.5, "ha = " + ha[1], {ha = ha[1], fontsize = 11})
    ax:plot({ha[2]}, {8.5}, "r.")
  suivant
  pour k = 0 a 5
    ax:text(1 + k * 1.6, 4.5, "rotation " + chaine(k * 30) + "°", {rotation = k * 30, fontsize = 10, color = "C" + chaine(k)})
    ax:plot({1 + k * 1.6}, {4.5}, "k.")
  suivant
  ax:text(5, 1.5, "Texte encadré", {ha = "center", fontsize = 14, fontweight = "bold", color = "white", ;
          bbox = {boxstyle = "round,pad=0.5", facecolor = "C0", edgecolor = "none"}})
  ax:text(0.98, 0.02, "transform = ax.transAxes", {transform = ax.transAxes, ha = "right", va = "bottom", style = "italic", color = "0.4"})
  ax:set_title("Placement des textes")
retourner

variable_anim_ligne = nul
variable_anim_x = nul

procedure EX_ANIMATION
  && FuncAnimation : onde progressive (bouton « Animer » de la galerie, ou anim:save)
  variable_anim_x = np.linspace(0, 2 * pi(), 150)
  locale fig = plt.figure({figsize = {7, 3.8}})
  locale ax = fig:add_subplot(1, 1, 1)
  variable_anim_ligne = ax:plot(variable_anim_x, np.sin(variable_anim_x), {lw = 2})
  ax:set_ylim(-1.2, 1.2)
  ax:set_title("FuncAnimation : onde progressive")
  globale ANIMATION_COURANTE
  ANIMATION_COURANTE = plt.funcanimation(fig, @ANIM_IMAGE, 60, {interval = 60})
retourner

procedure ANIM_IMAGE(i)
  locale y = {}
  pour chaque v dans variable_anim_x
    inserer(y, sin(v - i * 0.1) * (0.6 + 0.4 * cos(i * 0.05)))
  suivant
  variable_anim_ligne:set_ydata(y)
retourner
