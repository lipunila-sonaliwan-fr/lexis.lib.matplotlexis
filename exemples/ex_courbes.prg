&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : courbes, axes, annotations.
&& Toutes les données sont calculées ou tirées au hasard (graine fixe) : aucune donnée réelle.

procedure EX_LIGNES
  && Courbes simples, légende et grille
  locale x = np.linspace(0, 2 * pi(), 200)
  plt.figure({figsize = {7, 4.2}})
  plt.plot(x, np.sin(x), {label = "sin(x)"})
  plt.plot(x, np.cos(x), {label = "cos(x)"})
  plt.plot(x, np.multiply(0.5, np.sin(np.multiply(3, x))), "--", {label = "0,5 sin(3x)"})
  plt.title("Fonctions trigonométriques")
  plt.xlabel("x (radians)")
  plt.ylabel("y")
  plt.xlim(0, 2 * pi())
  plt.xticks({0, pi() / 2, pi(), 3 * pi() / 2, 2 * pi()}, {"0", "$\\pi/2$", "$\\pi$", "$3\\pi/2$", "$2\\pi$"})
  plt.grid(vrai, {alpha = 0.4})
  plt.legend({loc = "lower left"})
retourner

procedure EX_STYLES_TRAITS
  && Styles de trait, marqueurs et chaînes de format « r--o »
  locale x = np.linspace(0, 10, 11)
  plt.figure({figsize = {7, 4.5}})
  locale formats = {"o-", "s--", "^-.", "D:", "v-", "*--", "p-", "h:", "x-", "+-"}
  pour i = 1 a #formats
    locale y = {}
    pour chaque v dans x
      inserer(y, v * 0.1 + i)
    suivant
    plt.plot(x, y, formats[i], {label = formats[i], markersize = 7})
  suivant
  plt.title("Marqueurs et styles de trait")
  plt.legend({ncol = 2, loc = "upper left", fontsize = "small", title = "format"})
  plt.ylim(0, 13.5)
retourner

procedure EX_SOUS_GRAPHES
  && Grille de 2 x 2 sous-graphes (subplots) avec titres
  locale r = plt.subplots(2, 2, {figsize = {8, 6}})
  locale axs = r.axs
  locale x = np.linspace(0, 4 * pi(), 300)
  axs[1][1]:plot(x, np.sin(x), "C0")
  axs[1][1]:set_title("Sinus")
  axs[1][2]:plot(x, np.exp(np.multiply(-0.2, x)), "C1")
  axs[1][2]:set_title("Exponentielle décroissante")
  locale amort = {}
  pour chaque v dans x
    inserer(amort, exp(-0.2 * v) * sin(2 * v))
  suivant
  axs[2][1]:plot(x, amort, "C2")
  axs[2][1]:set_title("Oscillation amortie")
  axs[2][1]:axhline(0, {color = "gray", lw = 0.8})
  axs[2][2]:plot(x, np.tanh(np.subtract(x, 2 * pi())), "C3")
  axs[2][2]:set_title("Tangente hyperbolique")
  pour chaque ligne dans axs
    pour chaque ax dans ligne
      ax:set_xlabel("t")
      ax:grid(vrai, {alpha = 0.3})
    suivant
  suivant
  r.fig:suptitle("Quatre fonctions", {fontsize = 14, fontweight = "bold"})
retourner

procedure EX_LOG
  && Échelles logarithmiques : loglog et semilogy
  locale r = plt.subplots(1, 2, {figsize = {9, 3.8}})
  locale x = np.logspace(0, 4, 50)
  r.axs[1][1]:loglog(x, x, {label = "x"})
  r.axs[1][1]:loglog(x, np.power(x, 2), {label = "x²"})
  r.axs[1][1]:loglog(x, np.sqrt(x), {label = "√x"})
  r.axs[1][1]:set_title("loglog")
  r.axs[1][1]:legend()
  r.axs[1][1]:grid(vrai, {which = "both", alpha = 0.3})
  locale t = np.linspace(0, 10, 100)
  r.axs[1][2]:semilogy(t, np.exp(t), "C3")
  r.axs[1][2]:set_title("semilogy : croissance exponentielle")
  r.axs[1][2]:set_xlabel("temps")
  r.axs[1][2]:grid(vrai, {alpha = 0.3})
retourner

procedure EX_AXES_PARTAGES
  && Axes x partagés (sharex) : les étiquettes ne restent qu'en bas
  np.seed(3)
  locale t = np.arange(0, 10, 0.05)
  locale r = plt.subplots(3, 1, {figsize = {7, 6}, sharex = vrai})
  locale signaux = {np.sin(np.multiply(2, t)), np.cumsum(np.normal(0, 0.3, #t)), np.multiply(np.sin(t), np.exp(np.multiply(-0.2, t)))}
  locale noms = {"périodique", "marche aléatoire", "amorti"}
  pour i = 1 a 3
    locale ax = r.axs[i][1]
    ax:plot(t, signaux[i], "C" + chaine(i - 1))
    ax:set_ylabel(noms[i])
    ax:grid(vrai, {alpha = 0.3})
  suivant
  r.axs[3][1]:set_xlabel("temps (s)")
  r.fig:suptitle("Trois signaux, un même axe du temps")
retourner

procedure EX_DEUX_AXES_Y
  && twinx : deux échelles verticales (données fictives)
  locale mois = {"jan", "fév", "mar", "avr", "mai", "juin", "juil", "août", "sep", "oct", "nov", "déc"}
  locale temp = {3.5, 4.8, 8.4, 11.6, 15.2, 18.6, 21.1, 20.8, 17.2, 12.9, 7.6, 4.2}
  locale pluie = {52, 44, 48, 53, 66, 58, 47, 50, 55, 68, 64, 60}
  locale r = plt.subplots({figsize = {8, 4.3}})
  locale ax = r.ax
  ax:bar(mois, pluie, {color = "#9ecae1", label = "précipitations"})
  ax:set_ylabel("précipitations (mm)", {color = "#3182bd"})
  ax:tick_params({axis = "y", labelcolor = "#3182bd"})
  locale ax2 = ax:twinx()
  ax2:plot(mois, temp, "o-", {color = "#e6550d", lw = 2, label = "température"})
  ax2:set_ylabel("température (°C)", {color = "#e6550d"})
  ax2:tick_params({axis = "y", labelcolor = "#e6550d"})
  ax2:set_ylim(0, 25)
  ax:set_title("Climat d'une ville imaginaire")
retourner

procedure EX_FILL_BETWEEN
  && Bande de confiance (fill_between) autour d'une moyenne bruitée
  np.seed(7)
  locale x = np.linspace(0, 10, 120)
  locale y = {}, bas = {}, haut = {}
  pour chaque v dans x
    locale m = sin(v) + 0.1 * v
    locale e = 0.2 + 0.05 * v
    inserer(y, m + np.normal(0, 0.08))
    inserer(bas, m - e)
    inserer(haut, m + e)
  suivant
  plt.figure({figsize = {7, 4}})
  plt.fill_between(x, bas, haut, {alpha = 0.25, color = "C0", label = "intervalle à 95 %"})
  plt.plot(x, y, "C0", {lw = 1.5, label = "mesures"})
  locale positif = {}
  pour chaque v dans y
    inserer(positif, v > 1)
  suivant
  plt.fill_between(x, y, 1, {where = positif, interpolate = vrai, color = "C3", alpha = 0.5, label = "au-dessus de 1"})
  plt.axhline(1, {color = "C3", ls = ":", lw = 1})
  plt.legend({loc = "upper left"})
  plt.title("fill_between : bande et zones conditionnelles")
retourner

procedure EX_MARCHES
  && step (pre, mid, post) et stairs
  locale x = np.arange(14)
  locale y = np.sin(np.divide(x, 2))
  locale r = plt.subplots(1, 2, {figsize = {9, 3.8}})
  locale ax = r.axs[1][1]
  ax:step(x, np.add(y, 2), {label = "pre (défaut)"})
  ax:plot(x, np.add(y, 2), "o--", {color = "grey", alpha = 0.3})
  ax:step(x, np.add(y, 1), {where = "mid", label = "mid"})
  ax:plot(x, np.add(y, 1), "o--", {color = "grey", alpha = 0.3})
  ax:step(x, y, {where = "post", label = "post"})
  ax:plot(x, y, "o--", {color = "grey", alpha = 0.3})
  ax:legend({title = "where"})
  ax:set_title("step")
  locale h = {3, 7, 4, 9, 12, 8, 5, 2}
  r.axs[1][2]:stairs(h, np.arange(9), {fill = vrai, color = "C2", alpha = 0.6})
  r.axs[1][2]:stairs(h, np.arange(9), {color = "C2", lw = 2})
  r.axs[1][2]:set_title("stairs")
retourner

procedure EX_ERRORBAR
  && Barres d'erreur symétriques et asymétriques
  locale x = np.arange(0.1, 4, 0.5)
  locale y = np.exp(np.multiply(-1, x))
  locale e = np.add(np.multiply(0.1, x), 0.1)
  locale bas = np.multiply(0.4, e)
  plt.figure({figsize = {7, 4}})
  plt.errorbar(x, y, e, {fmt = "-o", capsize = 4, label = "symétrique"})
  plt.errorbar(x, np.add(y, 0.5), {yerr = {bas, e}, xerr = 0.1, fmt = "s", capsize = 3, color = "C1", label = "asymétrique + xerr"})
  plt.legend()
  plt.title("errorbar")
retourner

procedure EX_ANNOTATIONS
  && Annotations avec flèches et boîtes de texte
  locale x = np.linspace(0, 5, 300)
  locale y = {}
  pour chaque v dans x
    inserer(y, cos(2 * pi() * v) * exp(-v))
  suivant
  plt.figure({figsize = {7.5, 4.2}})
  plt.plot(x, y, "C0", {lw = 2})
  plt.annotate("maximum local", {1, exp(-1)}, {xytext = {2, 0.6}, arrowprops = {arrowstyle = "->", color = "C3", lw = 1.5}, fontsize = 11})
  plt.annotate("minimum", {0.5, -exp(-0.5)}, {xytext = {1.5, -0.7}, ;
               arrowprops = {arrowstyle = "-|>", connectionstyle = "arc3,rad=0.3", color = "k"}, ;
               bbox = {boxstyle = "round", facecolor = "#ffffcc", edgecolor = "0.5"}})
  plt.text(3.5, 0.75, "$y = \\cos(2\\pi x)\\,e^{-x}$", {fontsize = 13, ha = "center", bbox = {boxstyle = "round", facecolor = "white", edgecolor = "C0"}})
  plt.ylim(-1, 1.1)
  plt.title("annotate et text")
retourner

procedure EX_AXES_ORIGINE
  && Axes passant par l'origine (spines déplacés)
  locale x = np.linspace(-pi(), pi(), 200)
  locale r = plt.subplots({figsize = {6.5, 4.5}})
  locale ax = r.ax
  ax:plot(x, np.sin(x), {label = "sin"})
  ax:plot(x, np.multiply(0.5, np.power(x, 2)), {label = "x²/2"})
  ax.spines.left:set_position("zero")
  ax.spines.bottom:set_position("zero")
  ax.spines.right:set_visible(faux)
  ax.spines.top:set_visible(faux)
  ax:set_ylim(-1.5, 3)
  ax:legend({loc = "upper center"})
  ax:set_title("Axes centrés sur l'origine")
retourner

procedure EX_MATHTEXT
  && Notation mathématique ($…$)
  plt.figure({figsize = {7, 4.5}})
  locale ax = plt.gca()
  ax:axis("off")
  locale formules = {"$E = mc^2$", "$\\sum_{i=1}^{n} x_i^2$", "$\\int_0^\\infty e^{-x^2}\\,dx = \\frac{\\sqrt{\\pi}}{2}$", ;
                     "$\\alpha + \\beta \\leq \\gamma$, $\\Delta T \\approx 3\\,^\\circ C$", "$f(x) = \\sin(\\omega t + \\phi)$", ;
                     "$\\nabla \\cdot \\vec{E} = \\rho / \\epsilon_0$", "$\\lim_{x \\to 0} \\frac{\\sin x}{x} = 1$"}
  pour i = 1 a #formules
    ax:text(0.05, 1 - i * 0.13, formules[i], {fontsize = 15, transform = ax.transAxes})
  suivant
  ax:set_title("mathtext : lettres grecques, exposants, indices, symboles")
retourner

procedure EX_DROITES_BANDES
  && axhline, axvline, axhspan, axvspan, axline
  np.seed(1)
  locale x = np.linspace(0, 10, 50)
  locale y = np.add(np.multiply(0.8, x), np.normal(0, 1, 50))
  plt.figure({figsize = {7, 4.2}})
  plt.axvspan(3, 5, {color = "C1", alpha = 0.2, label = "période d'intérêt"})
  plt.axhspan(2, 4, {xmin = 0.6, xmax = 1, color = "C2", alpha = 0.2})
  plt.scatter(x, y, {s = 20, color = "C0", label = "points"})
  plt.axline({0, 0}, {slope = 0.8, color = "C3", ls = "--", label = "y = 0,8 x"})
  plt.axhline(np.mean(y), {color = "k", lw = 1, label = "moyenne"})
  plt.axvline(8, {color = "grey", ls = ":"})
  plt.legend({loc = "upper left"})
  plt.title("Droites et bandes de repère")
retourner
