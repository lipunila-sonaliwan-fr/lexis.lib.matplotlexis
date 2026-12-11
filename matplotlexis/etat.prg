&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : état de pyplot (figures, axes courants), paramètres rc, styles,
&& création des figures et des axes, objets (métatables).

procedure MPL_INIT
  globale MPL
  MPL = {figures = {}, fig = nul, num = 0, hasard = 12345, mesures = {}, np = nul, gauss_reserve = nul, ;
         animations = {}, interactif = faux}
  MPL.couleurs = MPL_COULEURS_NOMMEES()
  MPL.cartes = MPL_CARTES_DONNEES()
  MPL.styles = MPL_STYLES_DONNEES()
  MPL.rc = MPL_RC_DEFAUT()
  && métatables
  MPL.mt_fig = {}
  MPL.mt_fig.__index = MPL.mt_fig
  MPL.mt_ax = {}
  MPL.mt_ax.__index = MPL.mt_ax
  MPL.mt_carte = {}
  MPL.mt_carte.__index = MPL.mt_carte
  MPL.mt_spine = {}
  MPL.mt_spine.__index = MPL.mt_spine
  MPL.mt_axis = {}
  MPL.mt_axis.__index = MPL.mt_axis
  MPL.mt_artiste = {}
  MPL.mt_artiste.__index = MPL.mt_artiste
  MPL.mt_anim = {}
  MPL.mt_anim.__index = MPL.mt_anim
  MPL_METHODES()
retourner

fonction MPL_NAN()
retourner exp(1000) - exp(1000)

fonction MPL_EST_NAN(v)
retourner v = nul ou type(v) <> "nombre" ou v <> v ou v > 1e300 ou v < -1e300

&& ---------------------------------------------------------------- paramètres rc

fonction MPL_RC_DEFAUT()
  locale r = {}
  r["figure.figsize"] = {6.4, 4.8}
  r["figure.dpi"] = 100
  r["figure.facecolor"] = "white"
  r["figure.edgecolor"] = "white"
  r["figure.titlesize"] = "large"
  r["figure.titleweight"] = "normal"
  r["figure.labelsize"] = "large"
  r["figure.constrained_layout.use"] = vrai
  r["font.size"] = 10
  r["font.family"] = "sans-serif"
  r["text.color"] = "black"
  r["axes.facecolor"] = "white"
  r["axes.edgecolor"] = "black"
  r["axes.linewidth"] = 0.8
  r["axes.grid"] = faux
  r["axes.grid.axis"] = "both"
  r["axes.grid.which"] = "major"
  r["axes.titlesize"] = "large"
  r["axes.titleweight"] = "normal"
  r["axes.titlelocation"] = "center"
  r["axes.titlepad"] = 6
  r["axes.titlecolor"] = "auto"
  r["axes.labelsize"] = "medium"
  r["axes.labelpad"] = 4
  r["axes.labelcolor"] = "black"
  r["axes.labelweight"] = "normal"
  r["axes.axisbelow"] = "line"
  r["axes.prop_cycle"] = {"#1f77b4", "#ff7f0e", "#2ca02c", "#d62728", "#9467bd", "#8c564b", "#e377c2", "#7f7f7f", "#bcbd22", "#17becf"}
  r["axes.spines.left"] = vrai
  r["axes.spines.right"] = vrai
  r["axes.spines.top"] = vrai
  r["axes.spines.bottom"] = vrai
  r["axes.xmargin"] = 0.05
  r["axes.ymargin"] = 0.05
  r["axes.unicode_minus"] = vrai
  r["axes.formatter.limits"] = {-5, 6}
  r["lines.linewidth"] = 1.5
  r["lines.linestyle"] = "-"
  r["lines.marker"] = "None"
  r["lines.markersize"] = 6
  r["lines.markeredgewidth"] = 1
  r["patch.facecolor"] = "C0"
  r["patch.edgecolor"] = "black"
  r["patch.linewidth"] = 1
  r["patch.force_edgecolor"] = faux
  r["grid.color"] = "#b0b0b0"
  r["grid.linestyle"] = "-"
  r["grid.linewidth"] = 0.8
  r["grid.alpha"] = 1
  pour chaque a dans {"xtick", "ytick"}
    r[a + ".color"] = "black"
    r[a + ".labelcolor"] = "inherit"
    r[a + ".labelsize"] = "medium"
    r[a + ".direction"] = "out"
    r[a + ".major.size"] = 3.5
    r[a + ".minor.size"] = 2
    r[a + ".major.width"] = 0.8
    r[a + ".minor.width"] = 0.6
    r[a + ".major.pad"] = 3.5
    r[a + ".minor.visible"] = faux
  suivant
  r["xtick.top"] = faux
  r["xtick.bottom"] = vrai
  r["ytick.left"] = vrai
  r["ytick.right"] = faux
  r["legend.loc"] = "best"
  r["legend.frameon"] = vrai
  r["legend.framealpha"] = 0.8
  r["legend.facecolor"] = "inherit"
  r["legend.edgecolor"] = "0.8"
  r["legend.fancybox"] = vrai
  r["legend.fontsize"] = "medium"
  r["legend.title_fontsize"] = nul
  r["legend.shadow"] = faux
  r["legend.numpoints"] = 1
  r["legend.scatterpoints"] = 1
  r["legend.handlelength"] = 2
  r["legend.borderpad"] = 0.4
  r["legend.labelspacing"] = 0.5
  r["legend.handletextpad"] = 0.8
  r["legend.borderaxespad"] = 0.5
  r["legend.columnspacing"] = 2
  r["image.cmap"] = "viridis"
  r["image.origin"] = "upper"
  r["image.aspect"] = "equal"
  r["scatter.marker"] = "o"
  r["scatter.edgecolors"] = "face"
  r["hist.bins"] = 10
  r["errorbar.capsize"] = 0
  r["boxplot.whiskers"] = 1.5
  r["contour.negative_linestyle"] = "dashed"
  r["contour.linewidth"] = nul
  r["polaraxes.grid"] = vrai
  r["axes3d.grid"] = vrai
  r["savefig.dpi"] = "figure"
  r["savefig.facecolor"] = "auto"
  r["savefig.transparent"] = faux
  r["savefig.bbox"] = nul
  r["savefig.pad_inches"] = 0.1
  r["svg.fonttype"] = "none"
retourner r

fonction RCPARAMS()
  && table des paramètres : plt.rcparams()["lines.linewidth"] = 2
retourner MPL.rc

procedure RC(groupe, opts)
  && plt.rc("lines", {linewidth = 2, color = "r"})
  pour chaque k, v dans opts
    MPL.rc[minuscule(groupe) + "." + minuscule(k)] = v
  suivant
retourner

procedure RCDEFAULTS
  MPL.rc = MPL_RC_DEFAUT()
retourner

fonction MPL_RC(k)
  locale v = MPL.rc[k]
  si v = nul
    v = MPL.rc[minuscule(k)]
  finsi
retourner v

fonction MPL_RC_VALEUR(s)
  && les valeurs restent des textes (couleurs « 0.8 », tailles « large ») sauf les logiques
  si s = "True"
    retourner vrai
  finsi
  si s = "False"
    retourner faux
  finsi
  si s = "None"
    retourner "none"
  finsi
retourner s

fonction STYLE_AVAILABLE()
  locale l = {"default"}
  pour chaque k, v dans MPL.styles
    inserer(l, k)
  suivant
  trier(l)
retourner l

procedure STYLE_USE(nom)
  && plt.style_use("ggplot") ; plusieurs styles : {"seaborn", "dark_background"}
  si type(nom) = "table" et #nom > 0
    MPL.rc = MPL_RC_DEFAUT()
    pour chaque n dans nom
      MPL_APPLIQUER_STYLE(n)
    suivant
    retourner
  finsi
  si type(nom) = "table"
    pour chaque k, v dans nom
      MPL.rc[minuscule(k)] = v
    suivant
    retourner
  finsi
  MPL.rc = MPL_RC_DEFAUT()
  MPL_APPLIQUER_STYLE(nom)
retourner

procedure MPL_APPLIQUER_STYLE(nom)
  locale s = minuscule(nom ou "default")
  s = remplacertexte(s, "seaborn-v0_8", "seaborn")
  si s = "default" ou s = "classic" et MPL.styles[s] = nul
    retourner
  finsi
  locale d = MPL.styles[s]
  si d = nul
    retourner
  finsi
  pour chaque k, v dans d
    && les clefs des données sont écrites avec leur casse d'origine : copie en minuscules
    locale cle = minuscule(k)
    si cle = "axes.prop_cycle"
      MPL.rc[cle] = decouper(v, " ")
    sinon
      MPL.rc[cle] = MPL_RC_VALEUR(v)
    finsi
  suivant
  && quand la carte des données a ses clefs en majuscules (table construite en littéral)
retourner

&& ---------------------------------------------------------------- utilitaires d'options

fonction OPT(o, a, b, c, d)
  && valeur de la première option présente (noms matplotlib et alias)
  si o = nul
    retourner nul
  finsi
  pour chaque nom dans {a, b, c, d}
    si nom <> nul
      locale v = o[majuscule(nom)]
      si v <> nul
        retourner v
      finsi
    finsi
  suivant
retourner nul

fonction MPL_EST_OPTIONS(v)
  && une table d'options (et non une liste de données)
  si type(v) <> "table"
    retourner faux
  finsi
  si #v > 0
    retourner faux
  finsi
  si obtenirmetatable(v) <> nul
    retourner faux
  finsi
retourner nbelements(v) > 0

fonction MPL_EST_LISTE(v)
retourner type(v) = "table" et (#v > 0 ou nbelements(v) = 0) et obtenirmetatable(v) = nul

fonction MPL_TAILLE_POLICE(v, base)
  && « large », 12, nul -> points
  base = base ou MPL_NUM(MPL.rc["font.size"])
  si v = nul
    retourner base
  finsi
  si type(v) = "nombre"
    retourner v
  finsi
  locale n = nombre(v)
  si n <> nul
    retourner n
  finsi
  locale f = {}
  f["xx-small"] = 0.579
  f["x-small"] = 0.694
  f["small"] = 0.833
  f["medium"] = 1
  f["large"] = 1.2
  f["x-large"] = 1.44
  f["xx-large"] = 1.728
  f["larger"] = 1.2
  f["smaller"] = 0.833
retourner MPL_NUM(MPL.rc["font.size"]) * (f[minuscule(v)] ou 1)

fonction MPL_NUM(v)
  si type(v) = "nombre"
    retourner v
  finsi
  si v = nul
    retourner nul
  finsi
retourner nombre(chaine(v)) ou 0

fonction MPL_VRAI(v)
  && valeur logique d'une option ou d'un paramètre ("True", "line"…)
  si v = nul
    retourner faux
  finsi
  si type(v) = "logique"
    retourner v
  finsi
  si type(v) = "nombre"
    retourner v <> 0
  finsi
  locale s = minuscule(chaine(v))
retourner s = "true" ou s = "on" ou s = "line" ou s = "1" ou s = "yes"

&& ---------------------------------------------------------------- figures

fonction FIGURE(a, b)
  && figure(), figure(num), figure({figsize = {8, 4}, dpi = 100, facecolor = "w", num = 2})
  locale o = nul
  locale num = nul
  si MPL_EST_OPTIONS(a)
    o = a
  sinon
    num = a
    o = b
  finsi
  si num = nul
    num = OPT(o, "num")
  finsi
  si num <> nul
    pour chaque f dans MPL.figures
      si f.num = num ou f.etiquette = num
        MPL.fig = f
        retourner f
      finsi
    suivant
  finsi
  locale fs = OPT(o, "figsize") ou MPL.rc["figure.figsize"]
  MPL.num += 1
  locale f = {num = sisinon(type(num) = "nombre", num, MPL.num), etiquette = num, l = fs[1], h = fs[2], ;
              dpi = OPT(o, "dpi") ou MPL_NUM(MPL.rc["figure.dpi"]), facecolor = OPT(o, "facecolor", "fc") ou MPL.rc["figure.facecolor"], ;
              edgecolor = OPT(o, "edgecolor", "ec"), linewidth = OPT(o, "linewidth") ou 0, ;
              axes = {}, artistes = {}, suptitre = nul, supx = nul, supy = nul, ajuste = nul, ;
              layout = OPT(o, "layout") ou sisinon(MPL_VRAI(MPL.rc["figure.constrained_layout.use"]), "constrained", "none"), ;
              legendes = {}, transfigure = "figure"}
  f.transFigure = "figure"
  si OPT(o, "tight_layout") = vrai
    f.layout = "tight"
  finsi
  fixermetatable(f, MPL.mt_fig)
  inserer(MPL.figures, f)
  MPL.fig = f
retourner f

fonction GCF()
  si MPL.fig = nul
    FIGURE()
  finsi
retourner MPL.fig

fonction GCA()
  locale f = GCF()
  si f.courant = nul
    retourner FIG_ADD_SUBPLOT(f, 1, 1, 1)
  finsi
retourner f.courant

procedure SCA(ax)
  ax.fig.courant = ax
  MPL.fig = ax.fig
retourner

fonction FIGNUMS()
  locale l = {}
  pour chaque f dans MPL.figures
    inserer(l, f.num)
  suivant
retourner l

procedure CLF
  locale f = GCF()
  f.axes = {}
  f.artistes = {}
  f.courant = nul
  f.suptitre = nul
  f.supx = nul
  f.supy = nul
  f.legendes = {}
retourner

procedure CLA
  AX_CLA(GCA())
retourner

procedure CLOSE(quoi)
  && close(), close(fig), close("all"), close(num)
  si quoi = "all"
    MPL.figures = {}
    MPL.fig = nul
    retourner
  finsi
  locale cible = quoi
  si quoi = nul
    cible = MPL.fig
  finsi
  locale reste = {}
  pour chaque f dans MPL.figures
    si f <> cible et f.num <> cible
      inserer(reste, f)
    finsi
  suivant
  MPL.figures = reste
  MPL.fig = sisinon(#reste > 0, reste[#reste], nul)
retourner

&& ---------------------------------------------------------------- axes

fonction MPL_NOUVEL_AXE(fig, spec, o)
  locale ax = {fig = fig, spec = spec, artistes = {}, cycle = 0, titres = {}, xlabel = nul, ylabel = nul, ;
               xlim = nul, ylim = nul, xscale = "linear", yscale = "linear", xticks = nul, yticks = nul, ;
               xticklabels = nul, yticklabels = nul, grille = {x = nul, y = nul}, legende = nul, ;
               projection = OPT(o, "projection") ou "rect", aspect = OPT(o, "aspect") ou "auto", axe_visible = vrai, ;
               facecolor = OPT(o, "facecolor", "fc"), marges = {x = nul, y = nul}, ;
               cat = {x = nul, y = nul}, jumeau = nul, partage = {x = nul, y = nul}, cbars = {}, ;
               minor = {x = MPL_VRAI(MPL.rc["xtick.minor.visible"]), y = MPL_VRAI(MPL.rc["ytick.minor.visible"])}, ;
               masque_lbl = {x = faux, y = faux}, tick = {x = {}, y = {}}, loc = {x = nul, y = nul}, ;
               fmt = {x = nul, y = nul}, minloc = {x = nul, y = nul}, cote = {x = "bottom", y = "left"}, ;
               auto = {x = vrai, y = vrai}, serre = {x = faux, y = faux}, offset_lbl = {x = vrai, y = vrai}, ;
               zlim = nul, zlabel = nul, zscale = "linear", azim = -60, elev = 30, roll = 0, ;
               theta0 = 0, theta_dir = 1, rlim = nul, rticks = nul, thetagrids = nul, rlabel_pos = 22.5, ;
               tables = {}, polaire_lim = nul}
  si OPT(o, "polar") = vrai
    ax.projection = "polar"
  finsi
  ax.projection = minuscule(ax.projection)
  ax.transAxes = "axes"
  ax.transData = "data"
  ax.spines = {}
  pour chaque nom dans {"left", "right", "top", "bottom"}
    locale sp = {nom = nom, ax = ax, visible = MPL_VRAI(MPL.rc["axes.spines." + nom]), couleur = nul, epaisseur = nul, position = nul, ;
                 limites = nul}
    fixermetatable(sp, MPL.mt_spine)
    ax.spines[majuscule(nom)] = sp
  suivant
  ax.xaxis = fixermetatable({ax = ax, a = "x"}, MPL.mt_axis)
  ax.yaxis = fixermetatable({ax = ax, a = "y"}, MPL.mt_axis)
  ax.zaxis = fixermetatable({ax = ax, a = "z"}, MPL.mt_axis)
  fixermetatable(ax, MPL.mt_ax)
  inserer(fig.axes, ax)
  fig.courant = ax
  MPL.fig = fig
  && options passées à la création
  si o <> nul
    si OPT(o, "title") <> nul
      AX_SET_TITLE(ax, OPT(o, "title"))
    finsi
    si OPT(o, "xlabel") <> nul
      AX_SET_XLABEL(ax, OPT(o, "xlabel"))
    finsi
    si OPT(o, "ylabel") <> nul
      AX_SET_YLABEL(ax, OPT(o, "ylabel"))
    finsi
    si OPT(o, "xlim") <> nul
      AX_SET_XLIM(ax, OPT(o, "xlim"))
    finsi
    si OPT(o, "ylim") <> nul
      AX_SET_YLIM(ax, OPT(o, "ylim"))
    finsi
    si OPT(o, "sharex") <> nul et type(OPT(o, "sharex")) = "table"
      AX_SHAREX(ax, OPT(o, "sharex"))
    finsi
    si OPT(o, "sharey") <> nul et type(OPT(o, "sharey")) = "table"
      AX_SHAREY(ax, OPT(o, "sharey"))
    finsi
  finsi
  si ax.projection = "3d"
    ax.zaxis.visible = vrai
  finsi
retourner ax

fonction FIG_ADD_SUBPLOT(fig, nr, nc, idx, o)
  && add_subplot(2, 2, 1), add_subplot(221), add_subplot(2, 2, {1, 2}) (fusion de cases)
  si MPL_EST_OPTIONS(nr)
    o = nr
    nr = 1
    nc = 1
    idx = 1
  finsi
  si nc = nul ou MPL_EST_OPTIONS(nc)
    si MPL_EST_OPTIONS(nc)
      o = nc
    finsi
    locale code_ = nr ou 111
    nr = entier(code_ / 100)
    nc = entier(mod(code_, 100) / 10)
    idx = mod(code_, 10)
  finsi
  locale i1 = idx, i2 = idx
  si type(idx) = "table"
    i1 = idx[1]
    i2 = idx[2]
  finsi
  locale r0 = entier((i1 - 1) / nc), c0 = mod(i1 - 1, nc)
  locale r1 = entier((i2 - 1) / nc), c1 = mod(i2 - 1, nc)
  locale spec = {nr = nr, nc = nc, r0 = min(r0, r1), r1 = max(r0, r1), c0 = min(c0, c1), c1 = max(c0, c1)}
  && axe existant à la même place : il redevient courant (comme subplot de pyplot)
  pour chaque ax dans fig.axes
    locale s = ax.spec
    si s <> nul et s.nr = nr et s.nc = nc et s.r0 = spec.r0 et s.c0 = spec.c0 et s.r1 = spec.r1 et s.c1 = spec.c1 et ax.cbar_de = nul et ax.hote = nul
      si o = nul ou OPT(o, "projection") = nul ou OPT(o, "projection") = ax.projection
        fig.courant = ax
        retourner ax
      finsi
    finsi
  suivant
retourner MPL_NOUVEL_AXE(fig, spec, o)

fonction FIG_ADD_AXES(fig, rect, o)
  && rect = {gauche, bas, largeur, hauteur} en fraction de la figure
  locale ax = MPL_NOUVEL_AXE(fig, nul, o)
  ax.rect = rect
retourner ax

fonction AXES(rect, o)
  && plt.axes() ou plt.axes({0.1, 0.1, 0.8, 0.8}) ou plt.axes({projection = "3d"})
  si MPL_EST_OPTIONS(rect)
    retourner FIG_ADD_SUBPLOT(GCF(), 1, 1, 1, rect)
  finsi
  si rect = nul
    retourner FIG_ADD_SUBPLOT(GCF(), 1, 1, 1, o)
  finsi
retourner FIG_ADD_AXES(GCF(), rect, o)

fonction SUBPLOT(nr, nc, idx, o)
retourner FIG_ADD_SUBPLOT(GCF(), nr, nc, idx, o)

fonction SUBPLOT2GRID(forme, loc, o)
  && subplot2grid({3, 3}, {0, 0}, {colspan = 2}) : positions à partir de 0 comme matplotlib
  locale rs = OPT(o, "rowspan") ou 1, cs = OPT(o, "colspan") ou 1
  locale f = GCF()
  locale spec = {nr = forme[1], nc = forme[2], r0 = loc[1], c0 = loc[2], r1 = loc[1] + rs - 1, c1 = loc[2] + cs - 1}
retourner MPL_NOUVEL_AXE(f, spec, o)

fonction FIG_ADD_GRIDSPEC(fig, nr, nc, o)
  && gs = fig:add_gridspec(3, 3) puis fig:add_subplot(gs:case(1, 1, 2, 3))
  locale gs = {nr = nr, nc = nc, wr = OPT(o, "width_ratios"), hr = OPT(o, "height_ratios"), fig = fig, ;
               wspace = OPT(o, "wspace"), hspace = OPT(o, "hspace")}
  gs.case = @GRIDSPEC_CASE
retourner gs

fonction GRIDSPEC(nr, nc, o)
retourner FIG_ADD_GRIDSPEC(GCF(), nr, nc, o)

fonction GRIDSPEC_CASE(gs, l0, c0, l1, c1)
  && cases de la ligne l0 à l1 et de la colonne c0 à c1 (à partir de 1, bornes comprises)
  l1 = l1 ou l0
  c1 = c1 ou c0
retourner {gridspec = gs, nr = gs.nr, nc = gs.nc, r0 = l0 - 1, r1 = l1 - 1, c0 = c0 - 1, c1 = c1 - 1, wr = gs.wr, hr = gs.hr}

fonction FIG_ADD_SUBPLOT_SPEC(fig, spec, o)
retourner MPL_NOUVEL_AXE(fig, spec, o)

fonction SUBPLOTS(nr, nc, o)
  && r = plt.subplots(2, 2, {figsize = {8, 6}, sharex = vrai})
  && r.fig, r.ax (axe unique, ou liste à plat si une seule ligne ou colonne), r.axs[ligne][colonne]
  si MPL_EST_OPTIONS(nr)
    o = nr
    nr = nul
  finsi
  si MPL_EST_OPTIONS(nc)
    o = nc
    nc = nul
  finsi
  nr = nr ou OPT(o, "nrows") ou 1
  nc = nc ou OPT(o, "ncols") ou 1
  locale f = FIGURE(o)
  locale skw = OPT(o, "subplot_kw") ou {}
  locale gkw = OPT(o, "gridspec_kw") ou {}
  locale wr = OPT(o, "width_ratios") ou OPT(gkw, "width_ratios")
  locale hr = OPT(o, "height_ratios") ou OPT(gkw, "height_ratios")
  locale sx = OPT(o, "sharex"), sy = OPT(o, "sharey")
  locale axs = {}
  locale plat = {}
  pour i = 0 a nr - 1
    locale ligne = {}
    pour j = 0 a nc - 1
      locale ax = MPL_NOUVEL_AXE(f, {nr = nr, nc = nc, r0 = i, r1 = i, c0 = j, c1 = j, wr = wr, hr = hr}, skw)
      inserer(ligne, ax)
      inserer(plat, ax)
    suivant
    inserer(axs, ligne)
  suivant
  si OPT(gkw, "wspace") <> nul ou OPT(gkw, "hspace") <> nul
    f.espaces = {w = OPT(gkw, "wspace"), h = OPT(gkw, "hspace")}
  finsi
  && axes partagés
  pour i = 1 a nr
    pour j = 1 a nc
      locale ax = axs[i][j]
      si sx = vrai ou sx = "all"
        si not_premier(i, j)
          AX_SHAREX(ax, axs[1][1])
        finsi
        ax.masque_lbl.x = i < nr
      sinonsi sx = "col"
        si i > 1
          AX_SHAREX(ax, axs[1][j])
        finsi
        ax.masque_lbl.x = i < nr
      sinonsi sx = "row" et j > 1
        AX_SHAREX(ax, axs[i][1])
      finsi
      si sy = vrai ou sy = "all"
        si not_premier(i, j)
          AX_SHAREY(ax, axs[1][1])
        finsi
        ax.masque_lbl.y = j > 1
      sinonsi sy = "row"
        si j > 1
          AX_SHAREY(ax, axs[i][1])
        finsi
        ax.masque_lbl.y = j > 1
      sinonsi sy = "col" et i > 1
        AX_SHAREY(ax, axs[1][j])
      finsi
    suivant
  suivant
  f.courant = axs[1][1]
  locale unique = sisinon(nr = 1 et nc = 1, axs[1][1], sisinon(nr = 1, axs[1], sisinon(nc = 1, NP_TRANSPOSE(axs)[1], axs)))
  locale r = {fig = f, ax = unique, axs = axs, axes = plat}
  r[1] = f
  r[2] = unique
retourner r

fonction not_premier(i, j)
retourner i > 1 ou j > 1

fonction SUBPLOT_MOSAIC(motif, o)
  && subplot_mosaic({{"A", "A", "B"}, {"C", "D", "B"}}) ou "AAB;CDB" -> r.axd.A, r.axd["B"]…
  locale lignes = motif
  si type(motif) = "chaine"
    lignes = {}
    pour chaque l dans decouper(motif, ";")
      inserer(lignes, caracteres(rogner(l)))
    suivant
  finsi
  locale f = FIGURE(o)
  locale nr = #lignes, nc = #lignes[1]
  locale vus = {}
  locale ordre = {}
  pour i = 1 a nr
    pour j = 1 a nc
      locale k = lignes[i][j]
      si k <> "." et k <> ""
        si vus[k] = nul
          vus[k] = {r0 = i - 1, r1 = i - 1, c0 = j - 1, c1 = j - 1}
          inserer(ordre, k)
        sinon
          vus[k].r1 = max(vus[k].r1, i - 1)
          vus[k].c1 = max(vus[k].c1, j - 1)
        finsi
      finsi
    suivant
  suivant
  locale axd = {}
  pour chaque k dans ordre
    locale s = vus[k]
    locale ax = MPL_NOUVEL_AXE(f, {nr = nr, nc = nc, r0 = s.r0, r1 = s.r1, c0 = s.c0, c1 = s.c1, ;
                                   wr = OPT(o, "width_ratios"), hr = OPT(o, "height_ratios")}, OPT(o, "subplot_kw"))
    axd[k] = ax
    axd[majuscule(k)] = ax
  suivant
retourner {fig = f, axd = axd, ordre = ordre}

procedure AX_SHAREX(ax, autre)
  locale g = autre.partage.x
  si g = nul
    g = {autre}
    autre.partage.x = g
  finsi
  inserer(g, ax)
  ax.partage.x = g
retourner

procedure AX_SHAREY(ax, autre)
  locale g = autre.partage.y
  si g = nul
    g = {autre}
    autre.partage.y = g
  finsi
  inserer(g, ax)
  ax.partage.y = g
retourner

fonction TWINX(ax)
  ax = ax ou GCA()
  locale t = MPL_NOUVEL_AXE(ax.fig, ax.spec, nul)
  t.rect = ax.rect
  t.hote = ax
  t.jumeau_genre = "x"
  t.cote.y = "right"
  t.spines.left.visible = faux
  t.spines.top.visible = faux
  t.spines.bottom.visible = faux
  t.spines.right.visible = vrai
  t.fond_transparent = vrai
  AX_SHAREX(t, ax)
  t.masque_lbl.x = vrai
  t.sans_ticks_x = vrai
  ax.jumeau = t
  ax.fig.courant = t
retourner t

fonction TWINY(ax)
  ax = ax ou GCA()
  locale t = MPL_NOUVEL_AXE(ax.fig, ax.spec, nul)
  t.rect = ax.rect
  t.hote = ax
  t.jumeau_genre = "y"
  t.cote.x = "top"
  t.spines.left.visible = faux
  t.spines.right.visible = faux
  t.spines.bottom.visible = faux
  t.spines.top.visible = vrai
  t.fond_transparent = vrai
  AX_SHAREY(t, ax)
  t.masque_lbl.y = vrai
  t.sans_ticks_y = vrai
  ax.jumeau = t
  ax.fig.courant = t
retourner t

procedure AX_CLA(ax)
  ax.artistes = {}
  ax.cycle = 0
  ax.titres = {}
  ax.xlabel = nul
  ax.ylabel = nul
  ax.xlim = nul
  ax.ylim = nul
  ax.legende = nul
  ax.cat = {x = nul, y = nul}
retourner

fonction AX_GET_FIGURE(ax)
retourner ax.fig

&& ---------------------------------------------------------------- figure : textes globaux, mise en page

procedure SUPTITLE(t, o)
  FIG_SUPTITLE(GCF(), t, o)
retourner

procedure FIG_SUPTITLE(fig, t, o)
  fig.suptitre = {texte = t, o = o}
retourner

procedure SUPXLABEL(t, o)
  GCF().supx = {texte = t, o = o}
retourner

procedure SUPYLABEL(t, o)
  GCF().supy = {texte = t, o = o}
retourner

procedure FIG_SUPXLABEL(fig, t, o)
  fig.supx = {texte = t, o = o}
retourner

procedure FIG_SUPYLABEL(fig, t, o)
  fig.supy = {texte = t, o = o}
retourner

procedure FIGTEXT(x, y, t, o)
  FIG_TEXT(GCF(), x, y, t, o)
retourner

procedure FIG_TEXT(fig, x, y, t, o)
  inserer(fig.artistes, {genre = "texte", x = x, y = y, texte = t, o = o ou {}})
retourner

procedure TIGHT_LAYOUT(o)
  FIG_TIGHT_LAYOUT(GCF(), o)
retourner

procedure FIG_TIGHT_LAYOUT(fig, o)
  fig.layout = "tight"
  fig.ajuste = nul
  fig.pad_tight = OPT(o, "pad")
retourner

procedure SUBPLOTS_ADJUST(o)
  FIG_SUBPLOTS_ADJUST(GCF(), o)
retourner

procedure FIG_SUBPLOTS_ADJUST(fig, o)
  && left, right, bottom, top (fractions de la figure), wspace, hspace (fractions de la taille moyenne des axes)
  fig.layout = "none"
  fig.ajuste = {left = OPT(o, "left"), right = OPT(o, "right"), bottom = OPT(o, "bottom"), top = OPT(o, "top"), ;
                wspace = OPT(o, "wspace"), hspace = OPT(o, "hspace")}
retourner

procedure FIG_SET_SIZE_INCHES(fig, l, h)
  si type(l) = "table"
    h = l[2]
    l = l[1]
  finsi
  fig.l = l
  fig.h = h
retourner

procedure FIG_SET_FACECOLOR(fig, c)
  fig.facecolor = c
retourner

procedure FIG_SET_DPI(fig, d)
  fig.dpi = d
retourner

fonction FIG_GCA(fig)
  si fig.courant = nul
    retourner FIG_ADD_SUBPLOT(fig, 1, 1, 1)
  finsi
retourner fig.courant

fonction FIG_GET_AXES(fig)
retourner fig.axes

fonction FIG_SUBPLOTS(fig, nr, nc, o)
  && fig:subplots(2, 2) sur une figure existante
  MPL.fig = fig
  locale axs = {}
  pour i = 0 a (nr ou 1) - 1
    locale ligne = {}
    pour j = 0 a (nc ou 1) - 1
      inserer(ligne, MPL_NOUVEL_AXE(fig, {nr = nr ou 1, nc = nc ou 1, r0 = i, r1 = i, c0 = j, c1 = j}, OPT(o, "subplot_kw")))
    suivant
    inserer(axs, ligne)
  suivant
  si (nr ou 1) = 1 et (nc ou 1) = 1
    retourner axs[1][1]
  finsi
retourner axs

&& ---------------------------------------------------------------- compatibilité (mode interactif)

procedure ION
  MPL.interactif = vrai
retourner

procedure IOFF
  MPL.interactif = faux
retourner

fonction ISINTERACTIVE()
retourner MPL.interactif

procedure DRAW
retourner

procedure PAUSE(s)
retourner
