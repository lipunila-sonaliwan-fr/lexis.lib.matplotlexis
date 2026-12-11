&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : création des artistes (courbes, nuages, barres, histogrammes, aires, statistiques…).
&&
&& Les artistes sont décrits en coordonnées de données ; le rendu (rendu.prg) les transforme
&& et les découpe au cadre des axes. Chaque fonction accepte une table d'options en dernier
&& argument, avec les noms de matplotlib (color, linewidth/lw, linestyle/ls, marker, label, alpha…).

&& ---------------------------------------------------------------- outils communs

fonction MPL_ARTISTE(ax, genre, z, o)
  locale a = {genre = genre, ax = ax, zo = OPT(o, "zorder") ou z, label = OPT(o, "label"), visible = vrai, ;
              alpha = OPT(o, "alpha"), o = o ou {}, sticky = {x = {}, y = {}}, coords = "data"}
  si OPT(o, "visible") = faux
    a.visible = faux
  finsi
  fixermetatable(a, MPL.mt_artiste)
  inserer(ax.artistes, a)
retourner a

fonction MPL_COULEUR_SUIVANTE(ax)
  locale c = MPL_CYCLE()
  locale r = c[mod(ax.cycle, #c) + 1]
  ax.cycle += 1
retourner r

fonction MPL_LISTE(v)
  && nombre -> {nombre} ; nul -> {}
  si v = nul
    retourner {}
  finsi
  si type(v) <> "table"
    retourner {v}
  finsi
retourner v

fonction MPL_CONVERTIR(ax, axe, l)
  && valeurs numériques d'une liste (les textes deviennent des catégories 0, 1, 2…)
  si l = nul
    retourner {}
  finsi
  si type(l) <> "table"
    l = {l}
  finsi
  locale texte_ = faux
  pour chaque v dans l
    si type(v) = "chaine"
      texte_ = vrai
      sortir
    finsi
  suivant
  si non texte_
    retourner l
  finsi
  locale cat = ax.cat[majuscule(axe)]
  si cat = nul
    cat = {noms = {}, index = {}}
    ax.cat[majuscule(axe)] = cat
    && axes partagés : même dictionnaire de catégories
  finsi
  locale r = {}
  pour chaque v dans l
    locale k = chaine(v)
    si cat.index[k] = nul
      inserer(cat.noms, k)
      cat.index[k] = #cat.noms - 1
    finsi
    inserer(r, cat.index[k])
  suivant
retourner r

fonction MPL_SEQUENCE(n)
  locale r = {}
  pour i = 0 a n - 1
    inserer(r, i)
  suivant
retourner r

fonction MPL_LS(ls)
  && style de trait normalisé : "-", "--", "-.", ":", "none" ou une table de tirets
  si ls = nul
    retourner nul
  finsi
  si type(ls) = "table"
    retourner ls
  finsi
  locale s = minuscule(chaine(ls))
  faire cas
  cas s = "-" ou s = "solid"
    retourner "-"
  cas s = "--" ou s = "dashed"
    retourner "--"
  cas s = "-." ou s = "dashdot"
    retourner "-."
  cas s = ":" ou s = "dotted"
    retourner ":"
  cas s = "none" ou s = "" ou s = " "
    retourner "none"
  fincas
retourner "-"

fonction MPL_FMT(fmt)
  && "r--o", "C2:", "k.", "^" -> {couleur, ls, marker}
  locale r = {couleur = nul, ls = nul, marker = nul}
  si fmt = nul ou fmt = ""
    retourner r
  finsi
  locale s = fmt
  locale marqueurs = ".,ov^<>1234sp*hH+xXDd|_P8"
  locale couleurs = "bgrcmykw"
  tantque #s > 0
    si commencepar(s, "--") ou commencepar(s, "-.")
      r.ls = gauche(s, 2)
      s = souschaine(s, 3)
      boucler
    finsi
    locale ch = gauche(s, 1)
    si ch = "C" et #s >= 2 et nombre(souschaine(s, 2, 1)) <> nul
      r.couleur = gauche(s, 2)
      s = souschaine(s, 3)
      boucler
    finsi
    si ch = "-" ou ch = ":"
      r.ls = ch
    sinonsi position(ch, couleurs) > 0
      r.couleur = ch
    sinonsi position(ch, marqueurs) > 0
      r.marker = ch
    finsi
    s = souschaine(s, 2)
  fintantque
  si r.marker <> nul et r.ls = nul
    r.ls = "none"
  finsi
retourner r

fonction MPL_STYLE_LIGNE(ax, o, fmt)
  locale f = MPL_FMT(fmt)
  locale st = {}
  st.couleur = OPT(o, "color", "c") ou f.couleur
  si st.couleur = nul
    st.couleur = MPL_COULEUR_SUIVANTE(ax)
  finsi
  st.lw = OPT(o, "linewidth", "lw") ou MPL_NUM(MPL.rc["lines.linewidth"])
  st.ls = MPL_LS(OPT(o, "linestyle", "ls") ou f.ls ou MPL.rc["lines.linestyle"])
  st.dashes = OPT(o, "dashes")
  st.marker = OPT(o, "marker") ou f.marker
  si st.marker = "None" ou st.marker = "none" ou st.marker = ""
    st.marker = nul
  finsi
  st.ms = OPT(o, "markersize", "ms") ou MPL_NUM(MPL.rc["lines.markersize"])
  st.mfc = OPT(o, "markerfacecolor", "mfc")
  st.mec = OPT(o, "markeredgecolor", "mec")
  st.mew = OPT(o, "markeredgewidth", "mew") ou MPL_NUM(MPL.rc["lines.markeredgewidth"])
  st.markevery = OPT(o, "markevery")
  st.ds = OPT(o, "drawstyle", "ds") ou "default"
  st.fillstyle = OPT(o, "fillstyle")
  st.solid_capstyle = OPT(o, "solid_capstyle")
retourner st

fonction MPL_LIMITES(x, y)
  && {x0, x1, y0, y1} des valeurs finies
  locale r = {x0 = nul, x1 = nul, y0 = nul, y1 = nul}
  pour i = 1 a min(#x, #y)
    locale a = x[i], b = y[i]
    si non MPL_EST_NAN(a) et non MPL_EST_NAN(b)
      si r.x0 = nul
        r.x0 = a
        r.x1 = a
        r.y0 = b
        r.y1 = b
      sinon
        si a < r.x0
          r.x0 = a
        finsi
        si a > r.x1
          r.x1 = a
        finsi
        si b < r.y0
          r.y0 = b
        finsi
        si b > r.y1
          r.y1 = b
        finsi
      finsi
    finsi
  suivant
retourner r

procedure MPL_ETENDRE(lim, x, y)
  si MPL_EST_NAN(x) ou MPL_EST_NAN(y)
    retourner
  finsi
  si lim.x0 = nul
    lim.x0 = x
    lim.x1 = x
    lim.y0 = y
    lim.y1 = y
    retourner
  finsi
  lim.x0 = min(lim.x0, x)
  lim.x1 = max(lim.x1, x)
  lim.y0 = min(lim.y0, y)
  lim.y1 = max(lim.y1, y)
retourner

&& ---------------------------------------------------------------- plot

fonction AX_PLOT(ax, a1, a2, a3, a4, a5, a6, a7)
  && plot(y), plot(x, y), plot(x, y, "r--"), plot(x1, y1, "g", x2, y2, "b"), dernier argument : options
  si ax.projection = "3d" et type(a3) = "table" et #a3 > 0
    retourner AX_PLOT3D(ax, a1, a2, a3, a4, a5)
  finsi
  locale args = {}
  locale o = nul
  pour chaque v dans {a1, a2, a3, a4, a5, a6, a7}
    si v <> nul
      si MPL_EST_OPTIONS(v)
        o = v
      sinon
        inserer(args, v)
      finsi
    finsi
  suivant
  locale lignes = {}
  locale i = 1
  tantque i <= #args
    locale x = nul, y = nul, fmt = nul
    si type(args[i]) = "chaine"
      i += 1
      boucler
    finsi
    si i + 1 <= #args et type(args[i + 1]) = "table"
      x = args[i]
      y = args[i + 1]
      i += 2
    sinon
      y = args[i]
      i += 1
    finsi
    si i <= #args et type(args[i]) = "chaine"
      fmt = args[i]
      i += 1
    finsi
    && y en liste de listes : une courbe par liste
    si #y > 0 et type(y[1]) = "table"
      pour chaque yy dans y
        inserer(lignes, MPL_LIGNE(ax, x, yy, fmt, o))
      suivant
    sinon
      inserer(lignes, MPL_LIGNE(ax, x, y, fmt, o))
    finsi
  fintantque
  si #lignes = 1
    retourner lignes[1]
  finsi
retourner lignes

fonction MPL_LIGNE(ax, x, y, fmt, o)
  y = MPL_CONVERTIR(ax, "y", y)
  si x = nul
    x = MPL_SEQUENCE(#y)
  sinon
    x = MPL_CONVERTIR(ax, "x", x)
  finsi
  locale a = MPL_ARTISTE(ax, "ligne", 2, o)
  a.x = x
  a.y = y
  a.st = MPL_STYLE_LIGNE(ax, o, fmt)
  a.lim = MPL_LIMITES(x, y)
retourner a

fonction AX_LOGLOG(ax, a1, a2, a3, a4)
  ax.xscale = "log"
  ax.yscale = "log"
retourner AX_PLOT(ax, a1, a2, a3, a4)

fonction AX_SEMILOGX(ax, a1, a2, a3, a4)
  ax.xscale = "log"
retourner AX_PLOT(ax, a1, a2, a3, a4)

fonction AX_SEMILOGY(ax, a1, a2, a3, a4)
  ax.yscale = "log"
retourner AX_PLOT(ax, a1, a2, a3, a4)

fonction AX_STEP(ax, x, y, fmt, o)
  && marches : where = "pre" (défaut), "post", "mid"
  si MPL_EST_OPTIONS(fmt)
    o = fmt
    fmt = nul
  finsi
  locale ou_ = OPT(o, "where") ou "pre"
  locale o2 = copier(o ou {})
  o2.DRAWSTYLE = "steps-" + ou_
retourner AX_PLOT(ax, x, y, fmt, o2)

&& ---------------------------------------------------------------- scatter

fonction AX_SCATTER(ax, x, y, s, c, o)
  && scatter(x, y, s = taille (pt²), c = couleur ou valeurs, {marker, cmap, vmin, vmax, norm, alpha, edgecolors, linewidths, label})
  si ax.projection = "3d" et type(s) = "table" et #s > 0 et #s = #x
    retourner AX_SCATTER3D(ax, x, y, s, sisinon(MPL_EST_OPTIONS(c), c, o))
  finsi
  si MPL_EST_OPTIONS(s)
    o = s
    s = nul
  finsi
  si MPL_EST_OPTIONS(c)
    o = c
    c = nul
  finsi
  s = s ou OPT(o, "s")
  c = c ou OPT(o, "c", "color")
  x = MPL_CONVERTIR(ax, "x", x)
  y = MPL_CONVERTIR(ax, "y", y)
  locale a = MPL_ARTISTE(ax, "nuage", 1, o)
  a.x = x
  a.y = y
  a.s = s ou MPL_NUM(MPL.rc["lines.markersize"]) ^ 2
  a.marker = OPT(o, "marker") ou MPL.rc["scatter.marker"]
  a.ec = OPT(o, "edgecolors", "edgecolor", "ec")
  a.lw = OPT(o, "linewidths", "linewidth", "lw")
  a.lim = MPL_LIMITES(x, y)
  && couleurs : une couleur, une liste de couleurs, ou des valeurs à mettre en couleur
  si c = nul
    a.c = MPL_COULEUR_SUIVANTE(ax)
  sinonsi type(c) = "table" et #c > 0 et type(c[1]) = "nombre" et #c = #x
    a.valeurs = c
    MPL_MAPPABLE(ax, a, c, o)
  sinon
    a.c = c
  finsi
retourner a

fonction MPL_MAPPABLE(ax, a, valeurs, o)
  && carte de couleurs et normalisation d'un artiste coloré par des valeurs
  a.cmap = GET_CMAP(OPT(o, "cmap"))
  locale nm = OPT(o, "norm")
  locale plat = NP_FLATTEN(valeurs)
  locale finies = {}
  pour chaque v dans plat
    si non MPL_EST_NAN(v)
      inserer(finies, v)
    finsi
  suivant
  locale vmin = OPT(o, "vmin"), vmax = OPT(o, "vmax")
  si #finies > 0
    vmin = vmin ou NP_MIN(finies)
    vmax = vmax ou NP_MAX(finies)
  finsi
  si nm = nul
    nm = NORMALIZE(vmin ou 0, vmax ou 1)
  sinon
    nm = copier(nm)
    nm.vmin = nm.vmin ou vmin
    nm.vmax = nm.vmax ou vmax
    si nm.genre = "log" et nm.vmin <= 0
      locale m = nul
      pour chaque v dans finies
        si v > 0 et (m = nul ou v < m)
          m = v
        finsi
      suivant
      nm.vmin = m ou 1e-3
    finsi
  finsi
  a.norm = nm
  ax.mappable = a
  ax.fig.mappable = a
retourner a

fonction GCI()
  locale f = GCF()
retourner f.mappable

procedure CLIM(vmin, vmax)
  locale m = GCI()
  si m <> nul
    m.norm.vmin = vmin
    m.norm.vmax = vmax
  finsi
retourner

&& ---------------------------------------------------------------- barres

fonction AX_BAR(ax, x, h, larg, bas, o)
  && bar(x, hauteur, largeur = 0.8, bottom = 0, {color, edgecolor, linewidth, align, label, yerr, capsize, hatch, tick_label})
  si MPL_EST_OPTIONS(larg)
    o = larg
    larg = nul
  finsi
  si MPL_EST_OPTIONS(bas)
    o = bas
    bas = nul
  finsi
retourner MPL_BARRES(ax, x, h, larg ou OPT(o, "width") ou 0.8, bas ou OPT(o, "bottom"), o, faux)

fonction AX_BARH(ax, y, w, haut, gauche_, o)
  && barh(y, largeur, height = 0.8, left = 0, {…})
  si MPL_EST_OPTIONS(haut)
    o = haut
    haut = nul
  finsi
  si MPL_EST_OPTIONS(gauche_)
    o = gauche_
    gauche_ = nul
  finsi
retourner MPL_BARRES(ax, y, w, haut ou OPT(o, "height") ou 0.8, gauche_ ou OPT(o, "left"), o, vrai)

fonction MPL_BARRES(ax, pos, h, larg, base, o, horiz)
  pos = MPL_CONVERTIR(ax, sisinon(horiz, "y", "x"), MPL_LISTE(pos))
  h = MPL_LISTE(h)
  locale n = max(#pos, #h)
  locale couleur = OPT(o, "color", "facecolor", "fc")
  si couleur = nul
    couleur = MPL_COULEUR_SUIVANTE(ax)
  finsi
  locale ec = OPT(o, "edgecolor", "ec")
  locale lw = OPT(o, "linewidth", "lw")
  locale align = OPT(o, "align") ou "center"
  locale cont = {patches = {}, genre = "barres", horiz = horiz, datavalues = {}, ax = ax}
  pour i = 1 a n
    locale p = pos[min(i, #pos)]
    locale hv = h[min(i, #h)]
    locale lg = sisinon(type(larg) = "table", larg[min(i, #larg)], larg)
    locale b0 = sisinon(type(base) = "table", base[min(i, #base)], base ou 0)
    locale x0 = sisinon(align = "edge", p, p - lg / 2)
    locale x1 = x0 + lg
    locale y0 = b0, y1 = b0 + hv
    locale c = sisinon(type(couleur) = "table" et #couleur > 0 et type(couleur[1]) <> "nombre", couleur[mod(i - 1, max(1, #couleur)) + 1], couleur)
    locale pts = {}
    si horiz
      pts = {{y0, x0}, {y1, x0}, {y1, x1}, {y0, x1}}
    sinon
      pts = {{x0, y0}, {x1, y0}, {x1, y1}, {x0, y1}}
    finsi
    locale ob = copier(o ou {})
    si i > 1
      ob.LABEL = nul
    finsi
    locale a = MPL_POLY(ax, pts, ob, c, ec, lw, 1)
    a.rect_barre = {x0 = x0, x1 = x1, y0 = y0, y1 = y1, horiz = horiz, valeur = hv}
    a.hatch = OPT(o, "hatch")
    si horiz
      inserer(a.sticky.x, b0)
    sinon
      inserer(a.sticky.y, b0)
    finsi
    inserer(cont.patches, a)
    inserer(cont.datavalues, hv)
  suivant
  && étiquettes de graduation
  locale tl = OPT(o, "tick_label")
  si tl <> nul
    si horiz
      AX_SET_YTICKS(ax, pos, MPL_LISTE(tl))
    sinon
      AX_SET_XTICKS(ax, pos, MPL_LISTE(tl))
    finsi
  finsi
  && barres d'erreur
  locale err = OPT(o, sisinon(horiz, "xerr", "yerr"))
  si err <> nul
    locale cx = {}, cy = {}
    pour i = 1 a n
      locale p = pos[min(i, #pos)]
      locale centre = sisinon(align = "edge", p + sisinon(type(larg) = "table", larg[1], larg) / 2, p)
      locale base_i = sisinon(type(base) = "table", base[min(i, #base)], base ou 0)
      inserer(cx, centre)
      inserer(cy, base_i + h[min(i, #h)])
    suivant
    locale oe = {ecolor = OPT(o, "ecolor") ou "black", capsize = OPT(o, "capsize") ou MPL_NUM(MPL.rc["errorbar.capsize"])}
    si horiz
      AX_ERRORBAR(ax, cy, cx, nul, err, {fmt = "none", ecolor = oe.ECOLOR, capsize = oe.CAPSIZE})
    sinon
      AX_ERRORBAR(ax, cx, cy, err, nul, {fmt = "none", ecolor = oe.ECOLOR, capsize = oe.CAPSIZE})
    finsi
  finsi
  cont.label = OPT(o, "label")
retourner cont

fonction MPL_POLY(ax, pts, o, fc, ec, lw, z)
  && polygone en coordonnées de données (barres, aires, pièces, secteurs…)
  locale a = MPL_ARTISTE(ax, "poly", z ou 1, o)
  a.pts = pts
  a.fc = fc
  si OPT(o, "fill") = faux
    a.fc = "none"
    si ec = nul
      ec = OPT(o, "color") ou fc
    finsi
  finsi
  a.ec = ec
  a.lw = lw
  a.ls = MPL_LS(OPT(o, "linestyle", "ls"))
  a.hatch = OPT(o, "hatch")
  a.ferme = vrai
  locale lim = {x0 = nul}
  pour chaque p dans pts
    MPL_ETENDRE(lim, p[1], p[2])
  suivant
  a.lim = lim
retourner a

fonction AX_BAR_LABEL(ax, cont, labels, o)
  && étiquettes des barres : bar_label(barres, {fmt = "%.1f", padding = 3, label_type = "edge"|"center"})
  si MPL_EST_OPTIONS(labels)
    o = labels
    labels = nul
  finsi
  locale fmt = OPT(o, "fmt") ou "%g"
  locale pad = OPT(o, "padding") ou 0
  locale genre = OPT(o, "label_type") ou "edge"
  locale res = {}
  pour i = 1 a #cont.patches
    locale p = cont.patches[i]
    locale r = p.rect_barre
    locale t = sisinon(labels <> nul, labels[i], FORMATER(r.valeur, fmt))
    locale ot = {color = OPT(o, "color"), fontsize = OPT(o, "fontsize"), rotation = OPT(o, "rotation"), ;
                 fontweight = OPT(o, "fontweight")}
    locale a = MPL_ARTISTE(ax, "texte", 3, ot)
    a.texte = t
    a.etiquette_barre = {r = r, pad = pad, genre = genre}
    a.lim = {x0 = nul}
    inserer(res, a)
  suivant
retourner res

&& ---------------------------------------------------------------- histogrammes

fonction AX_HIST(ax, x, bins, o)
  && hist(données, bins = 10 | liste, {range, density, cumulative, histtype = "bar"|"step"|"stepfilled", orientation, stacked, color, label, alpha, weights, rwidth, log})
  si MPL_EST_OPTIONS(bins)
    o = bins
    bins = nul
  finsi
  bins = bins ou OPT(o, "bins") ou MPL_NUM(MPL.rc["hist.bins"])
  locale series = x
  si #x > 0 et type(x[1]) <> "table"
    series = {x}
  finsi
  locale plage = OPT(o, "range")
  si plage = nul et type(bins) <> "table"
    locale tout = NP_FLATTEN(series)
    plage = {NP_MIN(tout), NP_MAX(tout)}
  finsi
  locale densite = OPT(o, "density") = vrai
  locale cumul = OPT(o, "cumulative") = vrai
  locale genre = OPT(o, "histtype") ou "bar"
  locale horiz = OPT(o, "orientation") = "horizontal"
  locale empile = OPT(o, "stacked") = vrai
  locale couleurs = OPT(o, "color")
  locale labels = OPT(o, "label")
  locale poids = OPT(o, "weights")
  locale ns = #series
  locale rw = OPT(o, "rwidth")
  locale resultats = {}
  locale base = nul
  locale bords = nul
  pour k = 1 a ns
    locale h = NP_HISTOGRAM(series[k], bins, plage)
    bords = h.edges
    locale c = h.counts
    si poids <> nul
      && histogramme pondéré
      c = NP_ZEROS(#c)
      locale pw = sisinon(ns > 1, poids[k], poids)
      locale sx = series[k]
      pour i = 1 a #sx
        locale v = sx[i]
        pour j = 1 a #bords - 1
          si v >= bords[j] et (v < bords[j + 1] ou j = #bords - 1 et v = bords[j + 1])
            c[j] += pw[i]
            sortir
          finsi
        suivant
      suivant
    finsi
    si densite
      locale tot = NP_SUM(c)
      pour j = 1 a #c
        c[j] = c[j] / max(1e-300, tot * (bords[j + 1] - bords[j]))
      suivant
    finsi
    si cumul
      si densite
        && densité cumulée : fonction de répartition (la dernière valeur vaut 1)
        locale tot = NP_SUM(h.counts)
        locale fr = {}
        pour chaque v dans h.counts
          inserer(fr, v / max(1e-300, tot))
        suivant
        c = NP_CUMSUM(fr)
      sinon
        c = NP_CUMSUM(c)
      finsi
    finsi
    inserer(resultats, c)
  suivant
  && dessin
  locale conts = {}
  pour k = 1 a ns
    locale c = resultats[k]
    locale ob = copier(o ou {})
    ob.LABEL = sisinon(type(labels) = "table", labels[k], sisinon(k = 1, labels, nul))
    locale col = sisinon(type(couleurs) = "table" et #couleurs >= k et type(couleurs[1]) <> "nombre", couleurs[k], couleurs)
    si col = nul
      col = MPL_COULEUR_SUIVANTE(ax)
    finsi
    ob.COLOR = col
    locale b0 = {}
    pour j = 1 a #c
      inserer(b0, sisinon(empile et base <> nul, base[j], 0))
    suivant
    si genre = "step" ou genre = "stepfilled"
      locale pts = {}
      pour j = 1 a #c
        inserer(pts, {bords[j], b0[j] + c[j]})
        inserer(pts, {bords[j + 1], b0[j] + c[j]})
      suivant
      locale tour = {}
      inserer(tour, {bords[1], b0[1]})
      pour chaque p dans pts
        inserer(tour, p)
      suivant
      inserer(tour, {bords[#bords], b0[#b0]})
      si horiz
        tour = MPL_ECHANGER(tour)
      finsi
      locale a = nul
      si genre = "step"
        a = MPL_POLY(ax, tour, ob, "none", col, OPT(o, "linewidth", "lw") ou MPL_NUM(MPL.rc["lines.linewidth"]), 1)
        a.ferme = faux
        a.handle = "ligne"
      sinon
        a = MPL_POLY(ax, tour, ob, col, OPT(o, "edgecolor", "ec"), OPT(o, "linewidth", "lw"), 1)
      finsi
      si horiz
        inserer(a.sticky.x, 0)
      sinon
        inserer(a.sticky.y, 0)
      finsi
      inserer(conts, a)
    sinon
      && barres côte à côte (plusieurs séries non empilées) ou pleines
      locale centres = {}, larges = {}
      pour j = 1 a #c
        locale w = bords[j + 1] - bords[j]
        locale lw_ = w * (rw ou 1)
        locale x0 = bords[j] + (w - lw_) / 2
        si ns > 1 et non empile
          lw_ = lw_ / ns
          x0 = x0 + (k - 1) * lw_
        finsi
        inserer(centres, x0)
        inserer(larges, lw_)
      suivant
      ob.ALIGN = "edge"
      si OPT(o, "edgecolor", "ec") = nul et genre = "barstacked"
        ob.EDGECOLOR = nul
      finsi
      locale cont = MPL_BARRES(ax, centres, c, larges, b0, ob, horiz)
      inserer(conts, cont)
    finsi
    si base = nul
      base = NP_ZEROS(#c)
    finsi
    pour j = 1 a #c
      base[j] += c[j]
    suivant
  suivant
  si OPT(o, "log") = vrai
    si horiz
      ax.xscale = "log"
    sinon
      ax.yscale = "log"
    finsi
  finsi
  locale r = {n = sisinon(ns = 1, resultats[1], resultats), bins = bords, patches = conts}
  r[1] = r.n
  r[2] = bords
  r[3] = conts
retourner r

fonction MPL_ECHANGER(pts)
  locale r = {}
  pour chaque p dans pts
    inserer(r, {p[2], p[1]})
  suivant
retourner r

fonction AX_HIST2D(ax, x, y, bins, o)
  && histogramme à deux dimensions coloré (cmap) : hist2d(x, y, bins = 20 | {nx, ny})
  si MPL_EST_OPTIONS(bins)
    o = bins
    bins = nul
  finsi
  bins = bins ou OPT(o, "bins") ou 10
  locale nx = sisinon(type(bins) = "table", bins[1], bins)
  locale ny = sisinon(type(bins) = "table", bins[2], bins)
  locale lim = MPL_LIMITES(x, y)
  locale plage = OPT(o, "range")
  si plage <> nul
    lim = {x0 = plage[1][1], x1 = plage[1][2], y0 = plage[2][1], y1 = plage[2][2]}
  finsi
  locale grille = NP_ZEROS({ny, nx})
  pour i = 1 a min(#x, #y)
    si x[i] >= lim.x0 et x[i] <= lim.x1 et y[i] >= lim.y0 et y[i] <= lim.y1
      locale cx = min(nx, plancher((x[i] - lim.x0) / max(1e-300, lim.x1 - lim.x0) * nx) + 1)
      locale cy = min(ny, plancher((y[i] - lim.y0) / max(1e-300, lim.y1 - lim.y0) * ny) + 1)
      grille[cy][cx] += 1
    finsi
  suivant
  locale xe = NP_LINSPACE(lim.x0, lim.x1, nx + 1)
  locale ye = NP_LINSPACE(lim.y0, lim.y1, ny + 1)
  locale o2 = copier(o ou {})
  si OPT(o, "cmin") <> nul
    pour i = 1 a ny
      pour j = 1 a nx
        si grille[i][j] < OPT(o, "cmin")
          grille[i][j] = MPL_NAN()
        finsi
      suivant
    suivant
  finsi
  locale m = AX_PCOLORMESH(ax, xe, ye, grille, o2)
  locale r = {h = grille, xedges = xe, yedges = ye, image = m}
  r[1] = grille
  r[2] = xe
  r[3] = ye
  r[4] = m
retourner r

fonction AX_HEXBIN(ax, x, y, o)
  && hexagones colorés selon le nombre de points : hexbin(x, y, {gridsize = 20, cmap, mincnt, C, reduce})
  locale gs = OPT(o, "gridsize") ou 20
  locale lim = MPL_LIMITES(x, y)
  locale nx = gs
  locale dx = (lim.x1 - lim.x0) / nx
  locale ny = max(1, arrondi(nx / racine(3)))
  locale dy = (lim.y1 - lim.y0) / ny
  si dx = 0
    dx = 1
  finsi
  si dy = 0
    dy = 1
  finsi
  locale cases = {}
  locale cv = OPT(o, "C")
  pour i = 1 a min(#x, #y)
    locale px = (x[i] - lim.x0) / dx
    locale py = (y[i] - lim.y0) / dy
    && deux réseaux décalés : le centre le plus proche
    locale i1 = arrondi(px), j1 = arrondi(py)
    locale i2 = plancher(px) + 0.5, j2 = plancher(py) + 0.5
    locale d1 = (px - i1) ^ 2 + 3 * (py - j1) ^ 2
    locale d2 = (px - i2) ^ 2 + 3 * (py - j2) ^ 2
    locale k = ""
    locale cx = 0, cy = 0
    si d1 <= d2
      cx = i1
      cy = j1
    sinon
      cx = i2
      cy = j2
    finsi
    k = chaine(cx) + "|" + chaine(cy)
    si cases[k] = nul
      cases[k] = {x = lim.x0 + cx * dx, y = lim.y0 + cy * dy, n = 0, vals = {}}
    finsi
    cases[k].n += 1
    si cv <> nul
      inserer(cases[k].vals, cv[i])
    finsi
  suivant
  locale polys = {}, vals = {}
  locale mincnt = OPT(o, "mincnt") ou 1
  pour chaque k, c dans cases
    si c.n >= mincnt
      locale hx = {}
      pour a = 0 a 5
        locale t = pi() / 6 + a * pi() / 3
        inserer(hx, {c.x + cos(t) * dx / racine(3), c.y + sin(t) * dy * 2 / 3})
      suivant
      inserer(polys, hx)
      si cv <> nul
        inserer(vals, NP_MEAN(c.vals))
      sinon
        inserer(vals, c.n)
      finsi
    finsi
  suivant
  locale a = MPL_ARTISTE(ax, "cellules", 1, o)
  a.polys = polys
  a.valeurs = vals
  a.ec = OPT(o, "edgecolors", "edgecolor") ou "face"
  a.lw = OPT(o, "linewidths") ou 0.3
  si OPT(o, "bins") = "log"
    o = copier(o)
    o.NORM = LOGNORM()
  finsi
  MPL_MAPPABLE(ax, a, vals, o)
  a.lim = {x0 = lim.x0 - dx / 2, x1 = lim.x1 + dx / 2, y0 = lim.y0 - dy / 2, y1 = lim.y1 + dy / 2}
retourner a

&& ---------------------------------------------------------------- erreurs, aires, marches

fonction AX_ERRORBAR(ax, x, y, yerr, xerr, o)
  && errorbar(x, y, yerr, xerr, {fmt = "o", capsize = 3, ecolor, elinewidth, label, color, ms…})
  si MPL_EST_OPTIONS(yerr)
    o = yerr
    yerr = nul
  finsi
  si MPL_EST_OPTIONS(xerr)
    o = xerr
    xerr = nul
  finsi
  yerr = yerr ou OPT(o, "yerr")
  xerr = xerr ou OPT(o, "xerr")
  x = MPL_CONVERTIR(ax, "x", x)
  y = MPL_CONVERTIR(ax, "y", y)
  locale fmt = OPT(o, "fmt") ou ""
  locale ligne = nul
  locale couleur = OPT(o, "color", "c")
  si fmt <> "none"
    locale ol = copier(o ou {})
    ol.FMT = nul
    ligne = MPL_LIGNE(ax, x, y, fmt, ol)
    couleur = ligne.st.couleur
  sinon
    couleur = couleur ou OPT(o, "ecolor") ou MPL_COULEUR_SUIVANTE(ax)
  finsi
  locale ec = OPT(o, "ecolor") ou couleur
  locale elw = OPT(o, "elinewidth") ou sisinon(ligne <> nul, ligne.st.lw, MPL_NUM(MPL.rc["lines.linewidth"]))
  locale cap = OPT(o, "capsize") ou MPL_NUM(MPL.rc["errorbar.capsize"])
  locale segs = {}
  locale caps = {}
  locale lim = {x0 = nul}
  pour i = 1 a #x
    MPL_ETENDRE(lim, x[i], y[i])
    si yerr <> nul
      locale e = MPL_ERREUR(yerr, i)
      inserer(segs, {x[i], y[i] - e[1], x[i], y[i] + e[2]})
      inserer(caps, {x[i], y[i] - e[1], "h"})
      inserer(caps, {x[i], y[i] + e[2], "h"})
      MPL_ETENDRE(lim, x[i], y[i] - e[1])
      MPL_ETENDRE(lim, x[i], y[i] + e[2])
    finsi
    si xerr <> nul
      locale e = MPL_ERREUR(xerr, i)
      inserer(segs, {x[i] - e[1], y[i], x[i] + e[2], y[i]})
      inserer(caps, {x[i] - e[1], y[i], "v"})
      inserer(caps, {x[i] + e[2], y[i], "v"})
      MPL_ETENDRE(lim, x[i] - e[1], y[i])
      MPL_ETENDRE(lim, x[i] + e[2], y[i])
    finsi
  suivant
  locale a = MPL_ARTISTE(ax, "segments", 2.1, {})
  a.segs = segs
  a.couleur = ec
  a.lw = elw
  a.caps = caps
  a.capsize = cap
  a.capthick = OPT(o, "capthick") ou elw
  a.lim = lim
  a.alpha = OPT(o, "alpha")
  si ligne = nul et OPT(o, "label") <> nul
    a.label = OPT(o, "label")
    a.handle = "erreur"
  finsi
  si ligne <> nul
    ligne.erreurs = a
    ligne.handle = "erreur"
  finsi
  locale r = {ligne = ligne, barres = a}
  r[1] = ligne
retourner r

fonction MPL_ERREUR(e, i)
  && erreur symétrique (nombre ou liste) ou asymétrique {{basses}, {hautes}}
  si type(e) = "nombre"
    retourner {e, e}
  finsi
  si #e = 2 et type(e[1]) = "table"
    retourner {e[1][i], e[2][i]}
  finsi
retourner {e[i], e[i]}

fonction AX_FILL_BETWEEN(ax, x, y1, y2, o)
  && aire entre deux courbes : fill_between(x, y1, y2 = 0, {where, interpolate, step, color, alpha, label, hatch})
  si MPL_EST_OPTIONS(y2)
    o = y2
    y2 = nul
  finsi
retourner MPL_REMPLIR_ENTRE(ax, x, y1, y2 ou OPT(o, "y2") ou 0, o, faux)

fonction AX_FILL_BETWEENX(ax, y, x1, x2, o)
  si MPL_EST_OPTIONS(x2)
    o = x2
    x2 = nul
  finsi
retourner MPL_REMPLIR_ENTRE(ax, y, x1, x2 ou OPT(o, "x2") ou 0, o, vrai)

fonction MPL_REMPLIR_ENTRE(ax, x, y1, y2, o, horiz)
  x = MPL_CONVERTIR(ax, sisinon(horiz, "y", "x"), x)
  locale n = #x
  locale bas = {}, haut = {}
  pour i = 1 a n
    inserer(haut, sisinon(type(y1) = "table", y1[i], y1))
    inserer(bas, sisinon(type(y2) = "table", y2[i], y2))
  suivant
  locale ou_ = OPT(o, "where")
  locale marche = OPT(o, "step")
  si marche <> nul
    && aires en marches : points doublés
    locale x2 = {}, h2 = {}, b2 = {}
    pour i = 1 a n
      si marche = "post" ou marche = "pre"
        si i > 1
          locale xi = x[i]
          inserer(x2, xi)
          inserer(h2, sisinon(marche = "post", haut[i - 1], haut[i]))
          inserer(b2, sisinon(marche = "post", bas[i - 1], bas[i]))
        finsi
      finsi
      inserer(x2, x[i])
      inserer(h2, haut[i])
      inserer(b2, bas[i])
    suivant
    x = x2
    haut = h2
    bas = b2
    n = #x
  finsi
  locale couleur = OPT(o, "color", "facecolor", "fc")
  si couleur = nul
    couleur = MPL_COULEUR_SUIVANTE(ax)
  finsi
  && morceaux contigus où « where » est vrai (avec interpolation des croisements)
  locale morceaux = {}
  locale cur = nul
  pour i = 1 a n
    locale ok = ou_ = nul ou ou_[i] = vrai
    si ok et non MPL_EST_NAN(haut[i]) et non MPL_EST_NAN(bas[i])
      si cur = nul
        cur = {}
        inserer(morceaux, cur)
        si OPT(o, "interpolate") = vrai et i > 1 et ou_ <> nul
          locale t = MPL_CROISEMENT(haut[i - 1] - bas[i - 1], haut[i] - bas[i])
          inserer(cur, {x[i - 1] + t * (x[i] - x[i - 1]), bas[i - 1] + t * (bas[i] - bas[i - 1]), bas[i - 1] + t * (bas[i] - bas[i - 1])})
        finsi
      finsi
      inserer(cur, {x[i], haut[i], bas[i]})
    sinon
      si cur <> nul et OPT(o, "interpolate") = vrai et ou_ <> nul et i > 1
        locale t = MPL_CROISEMENT(haut[i - 1] - bas[i - 1], haut[i] - bas[i])
        inserer(cur, {x[i - 1] + t * (x[i] - x[i - 1]), bas[i - 1] + t * (bas[i] - bas[i - 1]), bas[i - 1] + t * (bas[i] - bas[i - 1])})
      finsi
      cur = nul
    finsi
  suivant
  locale res = {}
  locale premier = vrai
  pour chaque m dans morceaux
    locale pts = {}
    pour chaque p dans m
      inserer(pts, {p[1], p[2]})
    suivant
    pour k = #m a 1 pas -1
      inserer(pts, {m[k][1], m[k][3]})
    suivant
    si horiz
      pts = MPL_ECHANGER(pts)
    finsi
    locale ob = copier(o ou {})
    si non premier
      ob.LABEL = nul
    finsi
    premier = faux
    locale a = MPL_POLY(ax, pts, ob, couleur, OPT(o, "edgecolor", "ec"), OPT(o, "linewidth", "lw"), 1)
    inserer(res, a)
  suivant
  si #res = 1
    retourner res[1]
  finsi
retourner {patches = res}

fonction MPL_CROISEMENT(d1, d2)
  si d1 = d2
    retourner 0.5
  finsi
retourner max(0, min(1, d1 / (d1 - d2)))

fonction AX_FILL(ax, x, y, couleur, o)
  && polygone plein : fill(x, y, "r", {alpha})
  si MPL_EST_OPTIONS(couleur)
    o = couleur
    couleur = nul
  finsi
  locale pts = {}
  pour i = 1 a min(#x, #y)
    inserer(pts, {x[i], y[i]})
  suivant
  locale c = couleur ou OPT(o, "color", "facecolor", "fc")
  si c = nul
    c = MPL_COULEUR_SUIVANTE(ax)
  finsi
retourner MPL_POLY(ax, pts, o, c, OPT(o, "edgecolor", "ec"), OPT(o, "linewidth", "lw"), 1)

fonction AX_STACKPLOT(ax, x, ys, o)
  && aires empilées : stackplot(x, {y1, y2, y3}, {labels, colors, baseline = "zero"|"sym"|"wiggle", alpha})
  locale labels = OPT(o, "labels") ou {}
  locale couleurs = OPT(o, "colors")
  locale n = #x
  locale base = NP_ZEROS(n)
  si OPT(o, "baseline") = "sym"
    locale tot = NP_ZEROS(n)
    pour chaque y dans ys
      pour i = 1 a n
        tot[i] += y[i]
      suivant
    suivant
    pour i = 1 a n
      base[i] = -tot[i] / 2
    suivant
  finsi
  locale res = {}
  pour k = 1 a #ys
    locale y = ys[k]
    locale haut = {}
    pour i = 1 a n
      inserer(haut, base[i] + y[i])
    suivant
    locale ob = copier(o ou {})
    ob.LABEL = labels[k]
    ob.LABELS = nul
    ob.COLOR = sisinon(couleurs <> nul, couleurs[mod(k - 1, max(1, #couleurs)) + 1], nul)
    inserer(res, MPL_REMPLIR_ENTRE(ax, x, haut, copier(base), ob, faux))
    base = haut
  suivant
retourner res

fonction AX_STEM(ax, x, y, o)
  && tiges : stem(x, y, {linefmt = "C0-", markerfmt = "C0o", basefmt = "C3-", bottom = 0, orientation})
  si MPL_EST_OPTIONS(y) ou y = nul
    o = y
    y = x
    x = MPL_SEQUENCE(#y)
  finsi
  locale bas = OPT(o, "bottom") ou 0
  locale cyc = MPL_COULEUR_SUIVANTE(ax)
  locale lf = MPL_FMT(OPT(o, "linefmt") ou "-")
  locale mf = MPL_FMT(OPT(o, "markerfmt") ou "o")
  locale bf = MPL_FMT(OPT(o, "basefmt") ou "C3-")
  locale segs = {}
  pour i = 1 a #x
    inserer(segs, {x[i], bas, x[i], y[i]})
  suivant
  locale s = MPL_ARTISTE(ax, "segments", 2, {})
  s.segs = segs
  s.couleur = lf.couleur ou cyc
  s.lw = MPL_NUM(MPL.rc["lines.linewidth"])
  s.ls = MPL_LS(lf.ls ou "-")
  s.lim = MPL_LIMITES(x, y)
  MPL_ETENDRE(s.lim, x[1], bas)
  locale m = MPL_LIGNE(ax, x, y, nul, {color = mf.couleur ou cyc, marker = mf.marker ou "o", linestyle = "none", label = OPT(o, "label")})
  locale b = MPL_LIGNE(ax, {NP_MIN(x), NP_MAX(x)}, {bas, bas}, nul, {color = bf.couleur ou "C3", linestyle = bf.ls ou "-"})
  b.etendre_axe = vrai
retourner {markerline = m, stemlines = s, baseline = b}

fonction AX_STAIRS(ax, valeurs, bords, o)
  && stairs(valeurs, bords, {fill = faux, baseline = 0, color, label})
  si MPL_EST_OPTIONS(bords)
    o = bords
    bords = nul
  finsi
  bords = bords ou MPL_SEQUENCE(#valeurs + 1)
  locale base = OPT(o, "baseline") ou 0
  locale pts = {{bords[1], base}}
  pour i = 1 a #valeurs
    inserer(pts, {bords[i], valeurs[i]})
    inserer(pts, {bords[i + 1], valeurs[i]})
  suivant
  inserer(pts, {bords[#bords], base})
  locale c = OPT(o, "color")
  si c = nul
    c = MPL_COULEUR_SUIVANTE(ax)
  finsi
  locale a = nul
  si OPT(o, "fill") = vrai
    a = MPL_POLY(ax, pts, o, c, nul, nul, 1)
  sinon
    && sans remplissage : ligne ouverte (sans les deux descentes extrêmes si baseline = nul)
    a = MPL_POLY(ax, pts, o, "none", c, OPT(o, "linewidth", "lw") ou MPL_NUM(MPL.rc["lines.linewidth"]), 2)
    a.ferme = faux
    a.handle = "ligne"
  finsi
  inserer(a.sticky.y, base)
retourner a

&& ---------------------------------------------------------------- droites et bandes

fonction AX_HLINES(ax, y, xmin, xmax, o)
  && segments horizontaux : hlines(y, xmin, xmax, {colors, linestyles, linewidth, label})
  y = MPL_LISTE(y)
  locale segs = {}
  locale lim = {x0 = nul}
  pour i = 1 a #y
    locale a0 = sisinon(type(xmin) = "table", xmin[i], xmin)
    locale a1 = sisinon(type(xmax) = "table", xmax[i], xmax)
    inserer(segs, {a0, y[i], a1, y[i]})
    MPL_ETENDRE(lim, a0, y[i])
    MPL_ETENDRE(lim, a1, y[i])
  suivant
retourner MPL_SEGMENTS(ax, segs, lim, o)

fonction AX_VLINES(ax, x, ymin, ymax, o)
  x = MPL_LISTE(x)
  locale segs = {}
  locale lim = {x0 = nul}
  pour i = 1 a #x
    locale a0 = sisinon(type(ymin) = "table", ymin[i], ymin)
    locale a1 = sisinon(type(ymax) = "table", ymax[i], ymax)
    inserer(segs, {x[i], a0, x[i], a1})
    MPL_ETENDRE(lim, x[i], a0)
    MPL_ETENDRE(lim, x[i], a1)
  suivant
retourner MPL_SEGMENTS(ax, segs, lim, o)

fonction MPL_SEGMENTS(ax, segs, lim, o)
  locale a = MPL_ARTISTE(ax, "segments", 2, o)
  a.segs = segs
  a.couleur = OPT(o, "colors", "color") ou MPL_COULEUR_SUIVANTE(ax)
  a.lw = OPT(o, "linewidths", "linewidth", "lw") ou MPL_NUM(MPL.rc["lines.linewidth"])
  a.ls = MPL_LS(OPT(o, "linestyles", "linestyle", "ls") ou "-")
  a.lim = lim
  a.handle = "ligne"
retourner a

fonction AX_AXHLINE(ax, y, xmin, xmax, o)
  && droite horizontale sur toute la largeur (xmin, xmax en fraction des axes)
  si MPL_EST_OPTIONS(xmin)
    o = xmin
    xmin = nul
  finsi
  si MPL_EST_OPTIONS(y)
    o = y
    y = nul
  finsi
  locale a = MPL_ARTISTE(ax, "axligne", 2, o)
  a.sens = "h"
  a.v = y ou 0
  a.a0 = xmin ou OPT(o, "xmin") ou 0
  a.a1 = xmax ou OPT(o, "xmax") ou 1
  a.st = MPL_STYLE_LIGNE(ax, o, nul)
  a.lim = {x0 = nul, y0 = a.v, y1 = a.v, seul_y = vrai}
retourner a

fonction AX_AXVLINE(ax, x, ymin, ymax, o)
  si MPL_EST_OPTIONS(ymin)
    o = ymin
    ymin = nul
  finsi
  si MPL_EST_OPTIONS(x)
    o = x
    x = nul
  finsi
  locale a = MPL_ARTISTE(ax, "axligne", 2, o)
  a.sens = "v"
  a.v = x ou 0
  a.a0 = ymin ou OPT(o, "ymin") ou 0
  a.a1 = ymax ou OPT(o, "ymax") ou 1
  a.st = MPL_STYLE_LIGNE(ax, o, nul)
  a.lim = {x0 = a.v, x1 = a.v, y0 = nul, seul_x = vrai}
retourner a

fonction AX_AXHSPAN(ax, y0, y1, xmin, xmax, o)
  si MPL_EST_OPTIONS(xmin)
    o = xmin
    xmin = nul
  finsi
  locale a = MPL_ARTISTE(ax, "axbande", 1, o)
  a.sens = "h"
  a.v0 = y0
  a.v1 = y1
  a.a0 = xmin ou OPT(o, "xmin") ou 0
  a.a1 = xmax ou OPT(o, "xmax") ou 1
  a.fc = OPT(o, "color", "facecolor", "fc") ou MPL_COULEUR_SUIVANTE(ax)
  a.ec = OPT(o, "edgecolor", "ec")
  a.lim = {x0 = nul, y0 = y0, y1 = y1, seul_y = vrai}
retourner a

fonction AX_AXVSPAN(ax, x0, x1, ymin, ymax, o)
  si MPL_EST_OPTIONS(ymin)
    o = ymin
    ymin = nul
  finsi
  locale a = MPL_ARTISTE(ax, "axbande", 1, o)
  a.sens = "v"
  a.v0 = x0
  a.v1 = x1
  a.a0 = ymin ou OPT(o, "ymin") ou 0
  a.a1 = ymax ou OPT(o, "ymax") ou 1
  a.fc = OPT(o, "color", "facecolor", "fc") ou MPL_COULEUR_SUIVANTE(ax)
  a.ec = OPT(o, "edgecolor", "ec")
  a.lim = {x0 = x0, x1 = x1, y0 = nul, seul_x = vrai}
retourner a

fonction AX_AXLINE(ax, p1, p2, o)
  && droite infinie : axline({0, 0}, {1, 1}) ou axline({0, 1}, {slope = 0.5})
  si MPL_EST_OPTIONS(p2)
    o = p2
    p2 = nul
  finsi
  locale a = MPL_ARTISTE(ax, "droite", 2, o)
  a.p1 = p1
  a.p2 = p2
  a.pente = OPT(o, "slope")
  a.st = MPL_STYLE_LIGNE(ax, o, nul)
  a.lim = {x0 = nul}
retourner a

fonction AX_EVENTPLOT(ax, positions, o)
  && traits d'événements : eventplot({{…}, {…}}, {orientation, lineoffsets, linelengths, colors})
  si #positions > 0 et type(positions[1]) <> "table"
    positions = {positions}
  finsi
  locale horiz = OPT(o, "orientation") <> "vertical"
  locale offs = OPT(o, "lineoffsets") ou 1
  locale lens = OPT(o, "linelengths") ou 1
  locale cols = OPT(o, "colors")
  locale res = {}
  pour k = 1 a #positions
    locale off = sisinon(type(offs) = "table", offs[k], sisinon(#positions > 1 et type(offs) = "nombre" et OPT(o, "lineoffsets") = nul, k - 1, offs))
    locale ln = sisinon(type(lens) = "table", lens[k], lens)
    locale segs = {}
    locale lim = {x0 = nul}
    pour chaque p dans positions[k]
      si horiz
        inserer(segs, {p, off - ln / 2, p, off + ln / 2})
        MPL_ETENDRE(lim, p, off - ln / 2)
        MPL_ETENDRE(lim, p, off + ln / 2)
      sinon
        inserer(segs, {off - ln / 2, p, off + ln / 2, p})
        MPL_ETENDRE(lim, off - ln / 2, p)
        MPL_ETENDRE(lim, off + ln / 2, p)
      finsi
    suivant
    locale c = sisinon(type(cols) = "table", cols[mod(k - 1, max(1, #cols)) + 1], cols)
    inserer(res, MPL_SEGMENTS(ax, segs, lim, {color = c ou MPL_CYCLE()[1], linewidth = OPT(o, "linewidths", "linewidth")}))
  suivant
retourner res

fonction AX_BROKEN_BARH(ax, xranges, yrange, o)
  && broken_barh({{x, largeur}, …}, {y, hauteur}, {facecolors, edgecolor})
  locale fcs = OPT(o, "facecolors", "facecolor", "color")
  locale res = {}
  locale c0 = nul
  pour i = 1 a #xranges
    locale r = xranges[i]
    locale c = sisinon(type(fcs) = "table", fcs[mod(i - 1, max(1, #fcs)) + 1], fcs)
    si c = nul
      si c0 = nul
        c0 = MPL_COULEUR_SUIVANTE(ax)
      finsi
      c = c0
    finsi
    locale ob = copier(o ou {})
    si i > 1
      ob.LABEL = nul
    finsi
    inserer(res, MPL_POLY(ax, {{r[1], yrange[1]}, {r[1] + r[2], yrange[1]}, {r[1] + r[2], yrange[1] + yrange[2]}, ;
                               {r[1], yrange[1] + yrange[2]}}, ob, c, OPT(o, "edgecolor", "ec"), OPT(o, "linewidth", "lw"), 1))
  suivant
retourner res

&& ---------------------------------------------------------------- statistiques

fonction AX_BOXPLOT(ax, donnees, o)
  && boxplot(données, {labels | tick_labels, vert = vrai | orientation, widths, patch_artist, showmeans, meanline, showfliers, whis, positions, notch})
  si #donnees > 0 et type(donnees[1]) <> "table"
    donnees = {donnees}
  finsi
  locale vert = OPT(o, "vert") <> faux et OPT(o, "orientation") <> "horizontal"
  locale pos = OPT(o, "positions")
  locale larg = OPT(o, "widths") ou 0.5
  locale whis = OPT(o, "whis") ou MPL_NUM(MPL.rc["boxplot.whiskers"])
  locale remplir = OPT(o, "patch_artist") = vrai
  locale bprops = OPT(o, "boxprops") ou {}
  locale mprops = OPT(o, "medianprops") ou {}
  locale fprops = OPT(o, "flierprops") ou {}
  locale res = {boxes = {}, medians = {}, whiskers = {}, fliers = {}, means = {}}
  pour k = 1 a #donnees
    locale d = NP_SORT(donnees[k])
    locale p = sisinon(pos <> nul, pos[k], k)
    locale w = sisinon(type(larg) = "table", larg[k], larg)
    locale q1 = NP_QUANTILE(d, 0.25), q2 = NP_QUANTILE(d, 0.5), q3 = NP_QUANTILE(d, 0.75)
    locale iqr = q3 - q1
    locale lo = q1 - whis * iqr, hi = q3 + whis * iqr
    locale wlo = q1, whi = q3
    locale fl = {}
    pour chaque v dans d
      si v >= lo et v < wlo
        wlo = v
      finsi
      si v <= hi et v > whi
        whi = v
      finsi
    suivant
    && moustache : plus petite valeur >= lo
    wlo = q1
    pour chaque v dans d
      si v >= lo
        wlo = v
        sortir
      finsi
    suivant
    whi = q3
    pour i = #d a 1 pas -1
      si d[i] <= hi
        whi = d[i]
        sortir
      finsi
    suivant
    pour chaque v dans d
      si v < wlo ou v > whi
        inserer(fl, v)
      finsi
    suivant
    locale boite = {}
    si OPT(o, "notch") = vrai
      locale nh = 1.57 * iqr / racine(#d)
      boite = {{p - w / 2, q1}, {p + w / 2, q1}, {p + w / 2, q2 - nh}, {p + w / 4, q2}, {p + w / 2, q2 + nh}, ;
               {p + w / 2, q3}, {p - w / 2, q3}, {p - w / 2, q2 + nh}, {p - w / 4, q2}, {p - w / 2, q2 - nh}}
    sinon
      boite = {{p - w / 2, q1}, {p + w / 2, q1}, {p + w / 2, q3}, {p - w / 2, q3}}
    finsi
    si non vert
      boite = MPL_ECHANGER(boite)
    finsi
    locale fc = "none"
    si remplir
      fc = OPT(bprops, "facecolor", "color") ou "#1f77b4"
      si OPT(o, "colors") <> nul
        fc = OPT(o, "colors")[k]
      finsi
    finsi
    locale b = MPL_POLY(ax, boite, {}, fc, OPT(bprops, "edgecolor", "color") ou "black", OPT(bprops, "linewidth") ou 1, 2)
    inserer(res.boxes, b)
    && médiane
    locale mw = sisinon(OPT(o, "notch") = vrai, w / 4, w / 2)
    locale seg_m = sisinon(vert, {p - mw, q2, p + mw, q2}, {q2, p - mw, q2, p + mw})
    inserer(res.medians, MPL_SEGMENTS(ax, {seg_m}, {x0 = nul}, {color = OPT(mprops, "color") ou "#ff7f0e", linewidth = OPT(mprops, "linewidth") ou 1}))
    && moustaches et chapeaux
    locale segs = {}
    si vert
      segs = {{p, q1, p, wlo}, {p, q3, p, whi}, {p - w / 4, wlo, p + w / 4, wlo}, {p - w / 4, whi, p + w / 4, whi}}
    sinon
      segs = {{q1, p, wlo, p}, {q3, p, whi, p}, {wlo, p - w / 4, wlo, p + w / 4}, {whi, p - w / 4, whi, p + w / 4}}
    finsi
    locale lim = {x0 = nul}
    pour chaque sg dans segs
      MPL_ETENDRE(lim, sg[1], sg[2])
      MPL_ETENDRE(lim, sg[3], sg[4])
    suivant
    inserer(res.whiskers, MPL_SEGMENTS(ax, segs, lim, {color = "black", linewidth = 1}))
    && points aberrants
    si OPT(o, "showfliers") <> faux et #fl > 0
      locale fx = {}
      pour chaque v dans fl
        inserer(fx, p)
      suivant
      locale lf = nul
      si vert
        lf = MPL_LIGNE(ax, fx, fl, nul, {linestyle = "none", marker = OPT(fprops, "marker") ou "o", color = "black", ;
                                       markerfacecolor = OPT(fprops, "markerfacecolor") ou "none", markersize = OPT(fprops, "markersize") ou 6})
      sinon
        lf = MPL_LIGNE(ax, fl, fx, nul, {linestyle = "none", marker = OPT(fprops, "marker") ou "o", color = "black", ;
                                       markerfacecolor = OPT(fprops, "markerfacecolor") ou "none", markersize = OPT(fprops, "markersize") ou 6})
      finsi
      inserer(res.fliers, lf)
    finsi
    si OPT(o, "showmeans") = vrai
      locale m = NP_MEAN(d)
      si OPT(o, "meanline") = vrai
        inserer(res.means, MPL_SEGMENTS(ax, {sisinon(vert, {p - w / 2, m, p + w / 2, m}, {m, p - w / 2, m, p + w / 2})}, {x0 = nul}, ;
                                        {color = "#2ca02c", linestyle = "--", linewidth = 1}))
      sinon
        locale lm = MPL_LIGNE(ax, sisinon(vert, {p}, {m}), sisinon(vert, {m}, {p}), nul, ;
                              {linestyle = "none", marker = "^", color = "#2ca02c", markerfacecolor = "#2ca02c", markersize = 6})
        inserer(res.means, lm)
      finsi
    finsi
  suivant
  && étiquettes
  locale lbl = OPT(o, "tick_labels", "labels")
  locale ps = pos
  si ps = nul
    ps = {}
    pour k = 1 a #donnees
      inserer(ps, k)
    suivant
  finsi
  si vert
    AX_SET_XTICKS(ax, ps, lbl)
  sinon
    AX_SET_YTICKS(ax, ps, lbl)
  finsi
retourner res

fonction MPL_KDE(d, points, bw)
  && densité de noyau gaussien (largeur de Scott par défaut)
  locale n = #d
  locale s = NP_STD(d, 1)
  locale h = bw
  si h = nul
    h = s * n ^ (-1 / 5)
  sinonsi type(h) = "nombre" et h < 5
    h = s * h
  finsi
  si h <= 0
    h = 1
  finsi
  locale r = {}
  pour chaque x dans points
    locale t = 0
    pour chaque v dans d
      locale u = (x - v) / h
      t += exp(-0.5 * u * u)
    suivant
    inserer(r, t / (n * h * racine(2 * pi())))
  suivant
retourner r

fonction AX_VIOLINPLOT(ax, donnees, o)
  && violinplot(données, {positions, widths = 0.5, showmeans, showmedians, showextrema = vrai, vert | orientation, bw_method})
  si #donnees > 0 et type(donnees[1]) <> "table"
    donnees = {donnees}
  finsi
  locale vert = OPT(o, "vert") <> faux et OPT(o, "orientation") <> "horizontal"
  locale pos = OPT(o, "positions")
  locale larg = OPT(o, "widths") ou 0.5
  locale couleur = MPL_COULEUR_SUIVANTE(ax)
  locale res = {bodies = {}}
  pour k = 1 a #donnees
    locale d = donnees[k]
    locale p = sisinon(pos <> nul, pos[k], k)
    locale a = NP_MIN(d), b = NP_MAX(d)
    locale ys = NP_LINSPACE(a, b, 100)
    locale dens = MPL_KDE(d, ys, OPT(o, "bw_method"))
    locale dm = NP_MAX(dens)
    locale w = sisinon(type(larg) = "table", larg[k], larg)
    locale pts = {}
    pour i = 1 a #ys
      inserer(pts, {p + dens[i] / dm * w / 2, ys[i]})
    suivant
    pour i = #ys a 1 pas -1
      inserer(pts, {p - dens[i] / dm * w / 2, ys[i]})
    suivant
    si non vert
      pts = MPL_ECHANGER(pts)
    finsi
    locale corps = MPL_POLY(ax, pts, {alpha = 0.3}, couleur, couleur, 1, 1)
    inserer(res.bodies, corps)
    locale segs = {}
    si OPT(o, "showextrema") <> faux
      inserer(segs, {p - w / 4, a, p + w / 4, a})
      inserer(segs, {p - w / 4, b, p + w / 4, b})
      inserer(segs, {p, a, p, b})
    finsi
    si OPT(o, "showmedians") = vrai
      locale m = NP_MEDIAN(d)
      inserer(segs, {p - w / 4, m, p + w / 4, m})
    finsi
    si OPT(o, "showmeans") = vrai
      locale m = NP_MEAN(d)
      inserer(segs, {p - w / 4, m, p + w / 4, m})
    finsi
    si non vert
      locale s2 = {}
      pour chaque s dans segs
        inserer(s2, {s[2], s[1], s[4], s[3]})
      suivant
      segs = s2
    finsi
    si #segs > 0
      locale lim = {x0 = nul}
      pour chaque sg dans segs
        MPL_ETENDRE(lim, sg[1], sg[2])
        MPL_ETENDRE(lim, sg[3], sg[4])
      suivant
      MPL_SEGMENTS(ax, segs, lim, {color = couleur, linewidth = 1})
    finsi
  suivant
retourner res

fonction AX_PIE(ax, x, o)
  && pie(valeurs, {labels, colors, autopct = "%1.1f%%", explode, startangle = 0, counterclock = vrai, shadow,
  &&               pctdistance = 0.6, labeldistance = 1.1, radius = 1, wedgeprops = {width, edgecolor, linewidth}, textprops})
  locale tot = NP_SUM(x)
  locale labels = OPT(o, "labels")
  locale couleurs = OPT(o, "colors")
  locale autopct = OPT(o, "autopct")
  locale explode = OPT(o, "explode")
  locale ang = OPT(o, "startangle") ou 0
  locale sens = sisinon(OPT(o, "counterclock") = faux, -1, 1)
  locale rayon = OPT(o, "radius") ou 1
  locale pctd = OPT(o, "pctdistance") ou 0.6
  locale lbld = OPT(o, "labeldistance") ou 1.1
  locale wp = OPT(o, "wedgeprops") ou {}
  locale tp = OPT(o, "textprops") ou {}
  locale largeur = OPT(wp, "width")
  locale centre = OPT(o, "center") ou {0, 0}
  locale res = {wedges = {}, texts = {}, autotexts = {}}
  locale ombre = OPT(o, "shadow") = vrai
  pour i = 1 a #x
    locale frac = x[i] / tot
    locale a1 = ang, a2 = ang + sens * 360 * frac
    locale mil = (a1 + a2) / 2 * pi() / 180
    locale dec = sisinon(explode <> nul, explode[i], 0) * rayon
    locale cx = centre[1] + dec * cos(mil), cy = centre[2] + dec * sin(mil)
    locale c = sisinon(couleurs <> nul, couleurs[mod(i - 1, max(1, #couleurs)) + 1], MPL_COULEUR_SUIVANTE(ax))
    locale pts = MPL_SECTEUR(cx, cy, rayon, a1, a2, sisinon(largeur <> nul, rayon - largeur, 0))
    si ombre
      locale ps = {}
      pour chaque pt dans pts
        inserer(ps, {pt[1] + 0.02 * rayon, pt[2] - 0.02 * rayon})
      suivant
      MPL_POLY(ax, ps, {alpha = 0.5}, "#7f7f7f", nul, 0, 0.5)
    finsi
    locale ob = {label = sisinon(labels <> nul, labels[i], nul)}
    locale w = MPL_POLY(ax, pts, ob, c, OPT(wp, "edgecolor", "ec") ou "none", OPT(wp, "linewidth", "lw") ou 0, 1)
    w.label_legende = sisinon(labels <> nul, labels[i], nul)
    w.label = nul
    w.label_cache = sisinon(labels <> nul, labels[i], nul)
    w.secteur = vrai
    inserer(res.wedges, w)
    si labels <> nul
      locale lx = cx + lbld * rayon * cos(mil), ly = cy + lbld * rayon * sin(mil)
      locale t = MPL_ARTISTE(ax, "texte", 3, tp)
      t.x = lx
      t.y = ly
      t.texte = labels[i]
      t.ha = sisinon(cos(mil) >= 0, "left", "right")
      t.va = "center"
      t.lim = {x0 = nul}
      inserer(res.texts, t)
    finsi
    si autopct <> nul
      locale px = cx + pctd * rayon * cos(mil), py = cy + pctd * rayon * sin(mil)
      locale s = ""
      si type(autopct) = "procedure"
        s = appeler(autopct, frac * 100)
      sinon
        s = FORMATER(frac * 100, autopct)
      finsi
      locale t = MPL_ARTISTE(ax, "texte", 3, tp)
      t.x = px
      t.y = py
      t.texte = s
      t.ha = "center"
      t.va = "center"
      t.lim = {x0 = nul}
      inserer(res.autotexts, t)
    finsi
    ang = a2
  suivant
  ax.aspect = "equal"
  ax.camembert = vrai
  ax.axe_visible = faux
  && comme matplotlib : ±1,25 (plusieurs camemberts superposés gardent la plus grande étendue)
  locale m = max(1.25, rayon * 1.25, ax.pie_m ou 0)
  ax.pie_m = m
  AX_SET_XLIM(ax, centre[1] - m, centre[1] + m)
  AX_SET_YLIM(ax, centre[2] - m, centre[2] + m)
  locale r = res
  r[1] = res.wedges
  r[2] = res.texts
  r[3] = res.autotexts
retourner r

fonction MPL_SECTEUR(cx, cy, r, a1, a2, rint)
  && contour d'un secteur (ou d'une couronne si rint > 0), angles en degrés
  locale pts = {}
  locale n = max(4, plafond(abs(a2 - a1) / 3))
  pour i = 0 a n
    locale t = (a1 + (a2 - a1) * i / n) * pi() / 180
    inserer(pts, {cx + r * cos(t), cy + r * sin(t)})
  suivant
  si rint > 0
    pour i = n a 0 pas -1
      locale t = (a1 + (a2 - a1) * i / n) * pi() / 180
      inserer(pts, {cx + rint * cos(t), cy + rint * sin(t)})
    suivant
  sinonsi abs(a2 - a1) < 359.999
    inserer(pts, {cx, cy})
  finsi
retourner pts

&& ---------------------------------------------------------------- textes, annotations, flèches

fonction AX_TEXT(ax, x, y, s, o, o2)
  && text(x, y, "texte", {fontsize, color, ha, va, rotation, transform = ax.transAxes, bbox = {boxstyle, facecolor, alpha}})
  si ax.projection = "3d" et type(s) = "nombre" et type(o) = "chaine"
    retourner AX_TEXT3D(ax, x, y, s, o, o2)
  finsi
  locale a = MPL_ARTISTE(ax, "texte", 3, o)
  a.x = x
  a.y = y
  a.texte = chaine(s)
  a.coords = OPT(o, "transform") ou "data"
  a.lim = {x0 = nul}
retourner a

fonction AX_ANNOTATE(ax, s, xy, o)
  && annotate("texte", {x, y}, {xytext = {x, y}, textcoords = "offset points"|"data"|"axes fraction", xycoords,
  &&          arrowprops = {arrowstyle = "->", color, lw, connectionstyle = "arc3,rad=0.2", shrink}, ha, va, fontsize, bbox})
  locale a = MPL_ARTISTE(ax, "annotation", 3, o)
  a.texte = chaine(s)
  a.xy = xy
  a.xytext = OPT(o, "xytext") ou xy
  a.xycoords = OPT(o, "xycoords") ou "data"
  a.textcoords = OPT(o, "textcoords") ou a.xycoords
  a.fleche = OPT(o, "arrowprops")
  a.lim = {x0 = nul}
retourner a

fonction AX_ARROW(ax, x, y, dx, dy, o)
  && flèche en coordonnées de données : arrow(x, y, dx, dy, {width, head_width, head_length, color, length_includes_head})
  locale w = OPT(o, "width") ou 0
  locale hw = OPT(o, "head_width")
  locale hl = OPT(o, "head_length")
  locale long = racine(dx * dx + dy * dy)
  si long = 0
    retourner nul
  finsi
  si w = 0
    w = long * 0.02
  finsi
  hw = hw ou 3 * w
  hl = hl ou 1.5 * hw
  locale inclut = OPT(o, "length_includes_head") = vrai
  locale ux = dx / long, uy = dy / long
  locale nx = -uy, ny = ux
  locale corps = sisinon(inclut, long - hl, long)
  locale pts = {{x + nx * w / 2, y + ny * w / 2}, {x + ux * corps + nx * w / 2, y + uy * corps + ny * w / 2}, ;
                {x + ux * corps + nx * hw / 2, y + uy * corps + ny * hw / 2}, {x + ux * (corps + hl), y + uy * (corps + hl)}, ;
                {x + ux * corps - nx * hw / 2, y + uy * corps - ny * hw / 2}, {x + ux * corps - nx * w / 2, y + uy * corps - ny * w / 2}, ;
                {x - nx * w / 2, y - ny * w / 2}}
  locale c = OPT(o, "color", "facecolor", "fc") ou MPL_COULEUR_SUIVANTE(ax)
retourner MPL_POLY(ax, pts, o, c, OPT(o, "edgecolor", "ec") ou c, OPT(o, "linewidth", "lw") ou 0.5, 2)

&& ---------------------------------------------------------------- pièces (patches)

fonction RECTANGLE(xy, l, h, o)
  && Rectangle({x, y}, largeur, hauteur, {angle, facecolor, edgecolor, fill, linewidth, alpha, hatch})
  locale ang = (OPT(o, "angle") ou 0) * pi() / 180
  locale c = cos(ang), s = sin(ang)
  locale pts = {}
  pour chaque p dans {{0, 0}, {l, 0}, {l, h}, {0, h}}
    inserer(pts, {xy[1] + p[1] * c - p[2] * s, xy[2] + p[1] * s + p[2] * c})
  suivant
retourner {genre_piece = "poly", pts = pts, o = o ou {}}

fonction CIRCLE(xy, r, o)
  && Circle({x, y}, rayon, {…}) : en coordonnées de données (ellipse si les échelles diffèrent)
retourner ELLIPSE(xy, 2 * r, 2 * r, o)

fonction ELLIPSE(xy, l, h, o)
  locale ang = (OPT(o, "angle") ou 0) * pi() / 180
  locale pts = {}
  pour i = 0 a 89
    locale t = 2 * pi() * i / 90
    locale ex = l / 2 * cos(t), ey = h / 2 * sin(t)
    inserer(pts, {xy[1] + ex * cos(ang) - ey * sin(ang), xy[2] + ex * sin(ang) + ey * cos(ang)})
  suivant
retourner {genre_piece = "poly", pts = pts, o = o ou {}}

fonction POLYGON(pts, o)
  && Polygon({{x1, y1}, {x2, y2}, …}, {closed = vrai, …})
  locale p = {genre_piece = "poly", pts = pts, o = o ou {}}
  si OPT(o, "closed") = faux
    p.ouvert = vrai
  finsi
retourner p

fonction WEDGE(centre, r, t1, t2, o)
  && Wedge({x, y}, r, angle1, angle2, {width})
  locale w = OPT(o, "width")
retourner {genre_piece = "poly", pts = MPL_SECTEUR(centre[1], centre[2], r, t1, t2, sisinon(w <> nul, r - w, 0)), o = o ou {}}

fonction ARC(xy, l, h, o)
  && Arc({x, y}, largeur, hauteur, {angle, theta1, theta2}) : trait seul
  locale t1 = OPT(o, "theta1") ou 0, t2 = OPT(o, "theta2") ou 360
  locale ang = (OPT(o, "angle") ou 0) * pi() / 180
  locale pts = {}
  pour i = 0 a 90
    locale t = (t1 + (t2 - t1) * i / 90) * pi() / 180
    locale ex = l / 2 * cos(t), ey = h / 2 * sin(t)
    inserer(pts, {xy[1] + ex * cos(ang) - ey * sin(ang), xy[2] + ex * sin(ang) + ey * cos(ang)})
  suivant
  locale oo = copier(o ou {})
  oo.FILL = faux
retourner {genre_piece = "poly", pts = pts, o = oo, ouvert = vrai}

fonction REGULARPOLYGON(xy, n, r, o)
  && RegularPolygon({x, y}, nombre de côtés, rayon, {orientation})
  locale or_ = OPT(o, "orientation") ou 0
  locale pts = {}
  pour i = 0 a n - 1
    locale t = pi() / 2 + or_ + 2 * pi() * i / n
    inserer(pts, {xy[1] + r * cos(t), xy[2] + r * sin(t)})
  suivant
retourner {genre_piece = "poly", pts = pts, o = o ou {}}

fonction FANCYBBOXPATCH(xy, l, h, o)
  && boîte à coins arrondis : FancyBboxPatch({x, y}, l, h, {boxstyle = "round,pad=0.1", …})
  locale bs = OPT(o, "boxstyle") ou "round"
  locale pad = 0, rr = 0
  pour chaque morceau dans decouper(bs, ",")
    si commencepar(rogner(morceau), "pad=")
      pad = nombre(souschaine(rogner(morceau), 5)) ou 0
    finsi
    si commencepar(rogner(morceau), "rounding_size=")
      rr = nombre(souschaine(rogner(morceau), 15)) ou 0
    finsi
  suivant
  locale x0 = xy[1] - pad, y0 = xy[2] - pad, w = l + 2 * pad, hh = h + 2 * pad
  si rr = 0
    rr = sisinon(commencepar(bs, "round"), min(w, hh) * 0.15, 0)
  finsi
  locale pts = {}
  si rr <= 0
    pts = {{x0, y0}, {x0 + w, y0}, {x0 + w, y0 + hh}, {x0, y0 + hh}}
  sinon
    pour chaque c dans {{x0 + w - rr, y0 + rr, -90}, {x0 + w - rr, y0 + hh - rr, 0}, {x0 + rr, y0 + hh - rr, 90}, {x0 + rr, y0 + rr, 180}}
      pour i = 0 a 8
        locale t = (c[3] + 90 * i / 8) * pi() / 180
        inserer(pts, {c[1] + rr * cos(t), c[2] + rr * sin(t)})
      suivant
    suivant
  finsi
retourner {genre_piece = "poly", pts = pts, o = o ou {}}

fonction AX_ADD_PATCH(ax, p)
  locale o = p.o
  locale fc = OPT(o, "facecolor", "fc", "color")
  si fc = nul
    fc = sisinon(OPT(o, "fill") = faux, "none", MPL.rc["patch.facecolor"])
  finsi
  locale ec = OPT(o, "edgecolor", "ec")
  si ec = nul et OPT(o, "color") <> nul
    ec = OPT(o, "color")
  finsi
  locale a = MPL_POLY(ax, p.pts, o, fc, ec, OPT(o, "linewidth", "lw") ou MPL_NUM(MPL.rc["patch.linewidth"]), 1)
  si p.ouvert
    a.ferme = faux
    a.fc = "none"
    a.ec = ec ou OPT(o, "color") ou "black"
  finsi
  && une pièce ajoutée ne change pas les limites automatiques (comme matplotlib)
  a.lim = {x0 = nul}
  a.lim_piece = MPL_LIMITES_PTS(p.pts)
retourner a

fonction MPL_LIMITES_PTS(pts)
  locale lim = {x0 = nul}
  pour chaque q dans pts
    MPL_ETENDRE(lim, q[1], q[2])
  suivant
retourner lim

fonction AX_ADD_ARTIST(ax, p)
retourner AX_ADD_PATCH(ax, p)

fonction AX_AUTOSCALE_VIEW(ax)
  && les pièces ajoutées comptent alors dans les limites automatiques
  pour chaque a dans ax.artistes
    si a.lim_piece <> nul
      a.lim = a.lim_piece
    finsi
  suivant
retourner ax

&& ---------------------------------------------------------------- tableau

fonction AX_TABLE(ax, o)
  && table({cellText = {{…}}, rowLabels, colLabels, loc = "bottom"|"center"|"top", cellLoc, colWidths, cellColours})
  locale a = MPL_ARTISTE(ax, "tableau", 4, o)
  a.cellules = OPT(o, "cellText") ou {}
  a.lignes_lbl = OPT(o, "rowLabels")
  a.col_lbl = OPT(o, "colLabels")
  a.loc = OPT(o, "loc") ou "bottom"
  a.couleurs = OPT(o, "cellColours")
  a.coul_lignes = OPT(o, "rowColours")
  a.coul_cols = OPT(o, "colColours")
  a.lim = {x0 = nul}
  inserer(ax.tables, a)
retourner a
