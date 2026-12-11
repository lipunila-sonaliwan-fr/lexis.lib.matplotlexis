&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : titres, étiquettes, limites, échelles, graduations, grille, légende, axes,
&& bords (spines), localisateurs et formateurs, méthodes des artistes.

&& ---------------------------------------------------------------- titres et étiquettes

procedure AX_SET_TITLE(ax, t, o, o2)
  && set_title("texte", {loc = "left"|"center"|"right", fontsize, fontweight, color, pad})
  si type(o) = "chaine"
    && set_title(t, "left") : forme courte
    locale loc_ = o
    o = copier(o2 ou {})
    o.LOC = loc_
  finsi
  locale loc = OPT(o, "loc") ou MPL.rc["axes.titlelocation"]
  ax.titres[loc] = {texte = t, o = o}
retourner

procedure AX_SET_XLABEL(ax, t, o)
  ax.xlabel = {texte = t, o = o}
retourner

procedure AX_SET_YLABEL(ax, t, o)
  ax.ylabel = {texte = t, o = o}
retourner

procedure AX_SET_ZLABEL(ax, t, o)
  ax.zlabel = {texte = t, o = o}
retourner

fonction AX_GET_TITLE(ax)
  locale t = ax.titres["center"]
retourner sisinon(t = nul, "", t.texte)

&& ---------------------------------------------------------------- limites et échelles

fonction MPL_PAIRE(a, b)
  si type(a) = "table"
    retourner {a[1], a[2]}
  finsi
retourner {a, b}

procedure AX_SET_XLIM(ax, a, b, o)
  && set_xlim(0, 10), set_xlim({0, 10}), set_xlim({left = 0}), set_xlim(nul, 10)
  si MPL_EST_OPTIONS(a)
    ax.xlim = {OPT(a, "left", "xmin"), OPT(a, "right", "xmax")}
  sinon
    ax.xlim = MPL_PAIRE(a, b)
  finsi
retourner

procedure AX_SET_YLIM(ax, a, b)
  si MPL_EST_OPTIONS(a)
    ax.ylim = {OPT(a, "bottom", "ymin"), OPT(a, "top", "ymax")}
  sinon
    ax.ylim = MPL_PAIRE(a, b)
  finsi
retourner

procedure AX_SET_ZLIM(ax, a, b)
  ax.zlim = MPL_PAIRE(a, b)
retourner

fonction AX_GET_XLIM(ax)
  MPL_LIMITES_AXE(ax)
retourner {ax.vx[1], ax.vx[2]}

fonction AX_GET_YLIM(ax)
  MPL_LIMITES_AXE(ax)
retourner {ax.vy[1], ax.vy[2]}

procedure AX_SET_XSCALE(ax, s, o)
  ax.xscale = minuscule(s)
  ax.seuil_sym = {x = OPT(o, "linthresh") ou 1, y = (ax.seuil_sym ou {}).y ou 1}
retourner

procedure AX_SET_YSCALE(ax, s, o)
  ax.yscale = minuscule(s)
  ax.seuil_sym = {x = (ax.seuil_sym ou {}).x ou 1, y = OPT(o, "linthresh") ou 1}
retourner

procedure AX_INVERT_XAXIS(ax)
  ax.x_inverse = non (ax.x_inverse = vrai)
retourner

procedure AX_INVERT_YAXIS(ax)
  ax.y_inverse = non (ax.y_inverse = vrai)
retourner

procedure AX_MARGINS(ax, x, y)
  && margins(0.1) ou margins(0, 0.2) ou margins({x = 0, y = 0.1})
  si MPL_EST_OPTIONS(x)
    ax.marges = {x = OPT(x, "x"), y = OPT(x, "y")}
    retourner
  finsi
  ax.marges = {x = x, y = sisinon(y = nul, x, y)}
retourner

procedure AX_SET_ASPECT(ax, a, o)
  && "equal", "auto" ou un rapport (nombre)
  ax.aspect = a
  ax.adjustable = OPT(o, "adjustable") ou "box"
retourner

procedure AX_SET_BOX_ASPECT(ax, r)
  ax.box_aspect = r
retourner

procedure AX_SET_FACECOLOR(ax, c)
  ax.facecolor = c
retourner

procedure AX_SET_AXIS_OFF(ax)
  ax.axe_visible = faux
retourner

procedure AX_SET_AXIS_ON(ax)
  ax.axe_visible = vrai
retourner

fonction AX_AXIS(ax, quoi, o)
  && axis("off" | "on" | "equal" | "scaled" | "tight" | "square" | "image") ou axis({xmin, xmax, ymin, ymax})
  si type(quoi) = "table" et #quoi = 4
    ax.xlim = {quoi[1], quoi[2]}
    ax.ylim = {quoi[3], quoi[4]}
    retourner quoi
  finsi
  si quoi = faux ou quoi = "off"
    ax.axe_visible = faux
  sinonsi quoi = vrai ou quoi = "on"
    ax.axe_visible = vrai
  sinonsi quoi = "equal"
    ax.aspect = "equal"
    ax.adjustable = "datalim"
  sinonsi quoi = "scaled" ou quoi = "square"
    ax.aspect = "equal"
    ax.adjustable = "box"
    si quoi = "square"
      ax.box_aspect = 1
    finsi
  sinonsi quoi = "tight" ou quoi = "image"
    ax.marges = {x = 0, y = 0}
    si quoi = "image"
      ax.aspect = "equal"
    finsi
  finsi
retourner nul

procedure AX_SET(ax, o)
  && ax:set({title, xlabel, ylabel, xlim, ylim, xscale, yscale, xticks, yticks, aspect, facecolor})
  pour chaque k, v dans o
    locale c = minuscule(k)
    faire cas
    cas c = "title"
      AX_SET_TITLE(ax, v)
    cas c = "xlabel"
      AX_SET_XLABEL(ax, v)
    cas c = "ylabel"
      AX_SET_YLABEL(ax, v)
    cas c = "zlabel"
      AX_SET_ZLABEL(ax, v)
    cas c = "xlim"
      AX_SET_XLIM(ax, v)
    cas c = "ylim"
      AX_SET_YLIM(ax, v)
    cas c = "zlim"
      AX_SET_ZLIM(ax, v)
    cas c = "xscale"
      AX_SET_XSCALE(ax, v)
    cas c = "yscale"
      AX_SET_YSCALE(ax, v)
    cas c = "xticks"
      AX_SET_XTICKS(ax, v)
    cas c = "yticks"
      AX_SET_YTICKS(ax, v)
    cas c = "xticklabels"
      ax.xticklabels = v
    cas c = "yticklabels"
      ax.yticklabels = v
    cas c = "aspect"
      ax.aspect = v
    cas c = "facecolor"
      ax.facecolor = v
    fincas
  suivant
retourner

procedure AX_LABEL_OUTER(ax)
  && garde les étiquettes seulement sur les bords extérieurs de la grille
  locale s = ax.spec
  si s = nul
    retourner
  finsi
  si s.r1 < s.nr - 1
    ax.masque_lbl.x = vrai
    ax.xlabel_masque = vrai
  finsi
  si s.c0 > 0
    ax.masque_lbl.y = vrai
    ax.ylabel_masque = vrai
  finsi
retourner

&& ---------------------------------------------------------------- graduations

procedure AX_SET_XTICKS(ax, pos, labels, o)
  && set_xticks({0, 1, 2}, {"a", "b", "c"}, {rotation = 45, minor = faux})
  si MPL_EST_OPTIONS(labels)
    o = labels
    labels = nul
  finsi
  si OPT(o, "minor") = vrai
    ax.minticks_x = pos
    retourner
  finsi
  ax.xticks = MPL_CONVERTIR(ax, "x", pos ou {})
  si labels <> nul
    ax.xticklabels = labels
  finsi
  MPL_TICK_OPTIONS(ax, "x", o)
retourner

procedure AX_SET_YTICKS(ax, pos, labels, o)
  si MPL_EST_OPTIONS(labels)
    o = labels
    labels = nul
  finsi
  si OPT(o, "minor") = vrai
    ax.minticks_y = pos
    retourner
  finsi
  ax.yticks = MPL_CONVERTIR(ax, "y", pos ou {})
  si labels <> nul
    ax.yticklabels = labels
  finsi
  MPL_TICK_OPTIONS(ax, "y", o)
retourner

procedure AX_SET_ZTICKS(ax, pos)
  ax.zticks = pos
retourner

procedure AX_SET_XTICKLABELS(ax, labels, o)
  ax.xticklabels = labels
  MPL_TICK_OPTIONS(ax, "x", o)
retourner

procedure AX_SET_YTICKLABELS(ax, labels, o)
  ax.yticklabels = labels
  MPL_TICK_OPTIONS(ax, "y", o)
retourner

procedure MPL_TICK_OPTIONS(ax, a, o)
  si o = nul
    retourner
  finsi
  locale t = ax.tick[majuscule(a)]
  si OPT(o, "rotation") <> nul
    t.rotation = OPT(o, "rotation")
  finsi
  si OPT(o, "ha", "horizontalalignment") <> nul
    t.ha = OPT(o, "ha", "horizontalalignment")
  finsi
  si OPT(o, "fontsize", "size") <> nul
    t.labelsize = OPT(o, "fontsize", "size")
  finsi
  si OPT(o, "color") <> nul
    t.labelcolor = OPT(o, "color")
  finsi
  si OPT(o, "fontweight") <> nul
    t.gras = OPT(o, "fontweight")
  finsi
retourner

procedure AX_TICK_PARAMS(ax, o)
  && tick_params({axis = "x"|"y"|"both", which = "major"|"minor"|"both", direction, length, width, color, colors,
  &&              labelsize, labelcolor, labelrotation, pad, top, bottom, left, right, labeltop, labelbottom, labelleft, labelright})
  locale quel = OPT(o, "axis") ou "both"
  pour chaque a dans {"x", "y"}
    si quel = "both" ou quel = a
      locale t = ax.tick[majuscule(a)]
      locale mineur = OPT(o, "which") = "minor"
      pour chaque k, v dans o
        si non mineur ou (majuscule(k) <> "LENGTH" et majuscule(k) <> "WIDTH")
          t[majuscule(k)] = v
        finsi
      suivant
      si OPT(o, "colors") <> nul
        t.color = OPT(o, "colors")
        t.labelcolor = OPT(o, "colors")
      finsi
      si OPT(o, "labelrotation") <> nul
        t.rotation = OPT(o, "labelrotation")
      finsi
      si mineur
        t.minor_length = OPT(o, "length")
        t.minor_width = OPT(o, "width")
      finsi
    finsi
  suivant
retourner

procedure AX_MINORTICKS_ON(ax)
  ax.minor = {x = vrai, y = vrai}
retourner

procedure AX_MINORTICKS_OFF(ax)
  ax.minor = {x = faux, y = faux}
retourner

&& ---------------------------------------------------------------- grille

procedure AX_GRID(ax, visible, o, o2)
  && grid(), grid(vrai), grid(vrai, {which = "both", axis = "y", color, linestyle, linewidth, alpha})
  si MPL_EST_OPTIONS(visible)
    o = visible
    visible = vrai
  finsi
  si type(o) = "chaine"
    && grid(vrai, "minor")
    o = {which = o}
  finsi
  si visible = nul et o = nul
    && sans argument : bascule
    visible = non (ax.grille.x <> nul et ax.grille.x.visible)
  finsi
  si visible = nul
    visible = vrai
  finsi
  locale quel = OPT(o, "axis") ou "both"
  locale lequel = OPT(o, "which") ou "major"
  pour chaque a dans {"x", "y"}
    si quel = "both" ou quel = a
      locale g = {visible = visible, which = lequel, o = o}
      locale A_ = majuscule(a)
      si lequel = "minor"
        ax.grille[A_ + "MIN"] = g
        ax.minor[A_] = vrai
      sinonsi lequel = "both"
        ax.grille[A_] = g
        ax.grille[A_ + "MIN"] = g
        ax.minor[A_] = vrai
      sinon
        ax.grille[A_] = g
      finsi
    finsi
  suivant
retourner

&& ---------------------------------------------------------------- légende

fonction AX_LEGEND(ax, a1, a2, o)
  && legend(), legend({"a", "b"}), legend(handles, labels), legend({loc, ncol, title, frameon, fontsize, bbox_to_anchor, shadow, …})
  locale handles = nul, labels = nul
  pour chaque v dans {a1, a2, o}
    si v <> nul
      si MPL_EST_OPTIONS(v)
        o = v
      sinonsi type(v) = "table" et #v > 0 et type(v[1]) = "chaine"
        labels = v
      sinonsi type(v) = "table" et #v > 0
        handles = v
      finsi
    finsi
  suivant
  ax.legende = {o = o ou {}, handles = handles, labels = labels}
retourner ax.legende

fonction FIG_LEGEND(fig, a1, a2, o)
  && légende de la figure (toutes les courbes de tous les axes)
  locale handles = nul, labels = nul
  pour chaque v dans {a1, a2, o}
    si v <> nul
      si MPL_EST_OPTIONS(v)
        o = v
      sinonsi type(v) = "table" et #v > 0 et type(v[1]) = "chaine"
        labels = v
      sinonsi type(v) = "table" et #v > 0
        handles = v
      finsi
    finsi
  suivant
  inserer(fig.legendes, {o = o ou {}, handles = handles, labels = labels})
retourner fig.legendes[#fig.legendes]

fonction FIGLEGEND(a1, a2, o)
retourner FIG_LEGEND(GCF(), a1, a2, o)

fonction AX_GET_LEGEND_HANDLES_LABELS(ax)
  locale h = {}, l = {}
  pour chaque a dans ax.artistes
    locale lb = MPL_LABEL(a)
    si lb <> nul
      inserer(h, a)
      inserer(l, lb)
    finsi
  suivant
  locale r = {handles = h, labels = l}
  r[1] = h
  r[2] = l
retourner r

fonction MPL_LABEL(a)
  locale l = a.label
  si l = nul et a.label_legende <> nul
    l = a.label_legende
  finsi
  si l = nul ou type(l) <> "chaine" ou commencepar(l, "_") ou l = ""
    retourner nul
  finsi
retourner l

&& ---------------------------------------------------------------- bords (spines)

procedure SPINE_SET_VISIBLE(sp, v)
  sp.visible = v
retourner

procedure SPINE_SET_COLOR(sp, c)
  sp.couleur = c
retourner

procedure SPINE_SET_LINEWIDTH(sp, w)
  sp.epaisseur = w
retourner

procedure SPINE_SET_LINESTYLE(sp, s)
  sp.ls = MPL_LS(s)
retourner

procedure SPINE_SET_POSITION(sp, p, v)
  && set_position("zero"), set_position("center"), set_position({"data", 0}), set_position({"outward", 10}), set_position({"axes", 0.5})
  si type(p) = "table"
    sp.position = {p[1], p[2]}
  sinonsi p = "zero"
    sp.position = {"data", 0}
  sinonsi p = "center"
    sp.position = {"axes", 0.5}
  sinon
    sp.position = {p, v ou 0}
  finsi
retourner

procedure SPINE_SET_BOUNDS(sp, a, b)
  sp.limites = {a, b}
retourner

procedure AX_SET_SPINES(ax, o)
  && raccourci : ax:set_spines({top = faux, right = faux})
  pour chaque k, v dans o
    locale sp = ax.spines[majuscule(k)]
    si sp <> nul
      sp.visible = v
    finsi
  suivant
retourner

&& ---------------------------------------------------------------- axes (xaxis, yaxis) : localisateurs, formateurs

procedure AXIS_SET_MAJOR_LOCATOR(axe, loc)
  axe.ax.loc[majuscule(axe.a)] = loc
retourner

procedure AXIS_SET_MINOR_LOCATOR(axe, loc)
  axe.ax.minloc[majuscule(axe.a)] = loc
  axe.ax.minor[majuscule(axe.a)] = vrai
retourner

procedure AXIS_SET_MAJOR_FORMATTER(axe, f)
  axe.ax.fmt[majuscule(axe.a)] = f
retourner

procedure AXIS_SET_LABEL_POSITION(axe, p)
  axe.ax[majuscule("labelpos_" + axe.a)] = p
retourner

procedure AXIS_SET_TICKS_POSITION(axe, p)
  && "left", "right", "top", "bottom", "both", "none"
  si p = "none"
    axe.ax.tick[majuscule(axe.a)].length = 0
    retourner
  finsi
  axe.ax.cote[majuscule(axe.a)] = p
retourner

procedure AXIS_TICK_RIGHT(axe)
  axe.ax.cote.y = "right"
retourner

procedure AXIS_TICK_TOP(axe)
  axe.ax.cote.x = "top"
retourner

procedure AXIS_SET_VISIBLE(axe, v)
  si axe.a = "x"
    axe.ax.sans_ticks_x = non v
    axe.ax.masque_lbl.x = non v
  sinon
    axe.ax.sans_ticks_y = non v
    axe.ax.masque_lbl.y = non v
  finsi
retourner

procedure AXIS_GRID(axe, v, o)
  locale o2 = copier(o ou {})
  o2.AXIS = axe.a
  AX_GRID(axe.ax, v, o2)
retourner

procedure AXIS_SET_INVERTED(axe, v)
  axe.ax[majuscule(axe.a + "_inverse")] = v
retourner

fonction MULTIPLELOCATOR(base, offset)
retourner {genre = "multiple", base = base, offset = offset ou 0}

fonction MAXNLOCATOR(nbins, o)
  si MPL_EST_OPTIONS(nbins)
    o = nbins
    nbins = nul
  finsi
retourner {genre = "maxn", nbins = nbins ou OPT(o, "nbins") ou 9, entier = OPT(o, "integer") = vrai}

fonction FIXEDLOCATOR(l)
retourner {genre = "fixe", valeurs = l}

fonction NULLLOCATOR()
retourner {genre = "nul"}

fonction LINEARLOCATOR(n)
retourner {genre = "lineaire", n = n ou 11}

fonction LOGLOCATOR(base, subs)
retourner {genre = "log", base = base ou 10, subs = subs}

fonction AUTOMINORLOCATOR(n)
retourner {genre = "autominor", n = n}

fonction INDEXLOCATOR(base, offset)
retourner {genre = "multiple", base = base, offset = offset ou 0}

fonction FORMATSTRFORMATTER(f)
retourner {genre = "format", f = f}

fonction STRMETHODFORMATTER(f)
retourner {genre = "format", f = f}

fonction FUNCFORMATTER(p)
retourner {genre = "fonction", f = p}

fonction PERCENTFORMATTER(xmax, decimales, symbole)
retourner {genre = "pourcent", xmax = xmax ou 100, d = decimales, symbole = symbole ou "%"}

fonction ENGFORMATTER(unite, places)
retourner {genre = "ingenieur", unite = unite ou "", d = places}

fonction NULLFORMATTER()
retourner {genre = "nul"}

fonction FIXEDFORMATTER(l)
retourner {genre = "fixe", valeurs = l}

fonction SCALARFORMATTER(o)
retourner {genre = "scalaire", offset = OPT(o, "useOffset")}

fonction LOGFORMATTERSCIMATHTEXT()
retourner {genre = "logmath"}

&& ---------------------------------------------------------------- polaires et 3D (réglages)

procedure AX_SET_THETA_ZERO_LOCATION(ax, loc, decalage)
  && "E" (défaut), "N", "W", "S", "NE"…
  locale angles = {}
  angles["E"] = 0
  angles["N"] = 90
  angles["W"] = 180
  angles["S"] = 270
  angles["NE"] = 45
  angles["NW"] = 135
  angles["SW"] = 225
  angles["SE"] = 315
  ax.theta0 = (angles[majuscule(loc)] ou 0) + (decalage ou 0)
retourner

procedure AX_SET_THETA_DIRECTION(ax, d)
  && 1 : sens trigonométrique ; -1 : sens des aiguilles d'une montre
  si d = "clockwise"
    d = -1
  sinonsi d = "counterclockwise"
    d = 1
  finsi
  ax.theta_dir = d
retourner

procedure AX_SET_RLIM(ax, a, b)
  ax.rlim = MPL_PAIRE(a, b)
retourner

procedure AX_SET_RMAX(ax, m)
  ax.rlim = {(ax.rlim ou {0})[1] ou 0, m}
retourner

procedure AX_SET_RTICKS(ax, l)
  ax.rticks = l
retourner

procedure AX_SET_RLABEL_POSITION(ax, a)
  ax.rlabel_pos = a
retourner

procedure AX_SET_THETAGRIDS(ax, angles, labels)
  ax.thetagrids = {angles = angles, labels = labels}
retourner

procedure AX_SET_THETAMIN(ax, a)
  ax.thetamin = a
retourner

procedure AX_SET_THETAMAX(ax, a)
  ax.thetamax = a
retourner

procedure AX_VIEW_INIT(ax, elev, azim, roll)
  && point de vue 3D (degrés)
  si MPL_EST_OPTIONS(elev)
    azim = OPT(elev, "azim")
    roll = OPT(elev, "roll")
    elev = OPT(elev, "elev")
  finsi
  si elev <> nul
    ax.elev = elev
  finsi
  si azim <> nul
    ax.azim = azim
  finsi
  si roll <> nul
    ax.roll = roll
  finsi
retourner

&& ---------------------------------------------------------------- pyplot : décor de l'axe courant

procedure TITLE(t, o)
  AX_SET_TITLE(GCA(), t, o)
retourner

procedure XLABEL(t, o)
  AX_SET_XLABEL(GCA(), t, o)
retourner

procedure YLABEL(t, o)
  AX_SET_YLABEL(GCA(), t, o)
retourner

fonction XLIM(a, b)
  locale ax = GCA()
  si a = nul et b = nul
    retourner AX_GET_XLIM(ax)
  finsi
  AX_SET_XLIM(ax, a, b)
retourner ax.xlim

fonction YLIM(a, b)
  locale ax = GCA()
  si a = nul et b = nul
    retourner AX_GET_YLIM(ax)
  finsi
  AX_SET_YLIM(ax, a, b)
retourner ax.ylim

procedure XSCALE(s, o)
  AX_SET_XSCALE(GCA(), s, o)
retourner

procedure YSCALE(s, o)
  AX_SET_YSCALE(GCA(), s, o)
retourner

procedure XTICKS(pos, labels, o)
  si MPL_EST_OPTIONS(pos)
    MPL_TICK_OPTIONS(GCA(), "x", pos)
    retourner
  finsi
  AX_SET_XTICKS(GCA(), pos, labels, o)
retourner

procedure YTICKS(pos, labels, o)
  si MPL_EST_OPTIONS(pos)
    MPL_TICK_OPTIONS(GCA(), "y", pos)
    retourner
  finsi
  AX_SET_YTICKS(GCA(), pos, labels, o)
retourner

procedure GRID(v, o, o2)
  AX_GRID(GCA(), v, o, o2)
retourner

fonction LEGEND(a1, a2, o)
retourner AX_LEGEND(GCA(), a1, a2, o)

fonction AXIS(q, o)
retourner AX_AXIS(GCA(), q, o)

procedure MARGINS(x, y)
  AX_MARGINS(GCA(), x, y)
retourner

procedure TICK_PARAMS(o)
  AX_TICK_PARAMS(GCA(), o)
retourner

procedure MINORTICKS_ON
  AX_MINORTICKS_ON(GCA())
retourner

procedure MINORTICKS_OFF
  AX_MINORTICKS_OFF(GCA())
retourner

procedure BOX(v)
  locale ax = GCA()
  pour chaque nom dans {"left", "right", "top", "bottom"}
    ax.spines[majuscule(nom)].visible = (v <> faux)
  suivant
retourner

procedure THETAGRIDS(angles, labels)
  AX_SET_THETAGRIDS(GCA(), angles, labels)
retourner

procedure RGRIDS(r)
  AX_SET_RTICKS(GCA(), r)
retourner

fonction POLAR(theta, r, fmt, o)
  locale ax = GCA()
  si ax.projection <> "polar"
    ax = SUBPLOT(1, 1, 1, {projection = "polar"})
  finsi
retourner AX_PLOT(ax, theta, r, fmt, o)

&& ---------------------------------------------------------------- méthodes des artistes

procedure ART_SET_DATA(a, x, y)
  a.x = x
  a.y = y
  a.lim = MPL_LIMITES(x, y)
retourner

procedure ART_SET_XDATA(a, x)
  a.x = x
  a.lim = MPL_LIMITES(a.x, a.y)
retourner

procedure ART_SET_YDATA(a, y)
  a.y = y
  a.lim = MPL_LIMITES(a.x, a.y)
retourner

procedure ART_SET_COLOR(a, c)
  si a.st <> nul
    a.st.couleur = c
  finsi
  a.c = c
  a.couleur = c
  a.fc = sisinon(a.fc <> nul, c, nul)
  si a.o <> nul
    a.o.COLOR = c
  finsi
retourner

procedure ART_SET_FACECOLOR(a, c)
  a.fc = c
retourner

procedure ART_SET_EDGECOLOR(a, c)
  a.ec = c
retourner

procedure ART_SET_LABEL(a, l)
  a.label = l
retourner

procedure ART_SET_ALPHA(a, v)
  a.alpha = v
retourner

procedure ART_SET_VISIBLE(a, v)
  a.visible = v
retourner

procedure ART_SET_LINEWIDTH(a, w)
  si a.st <> nul
    a.st.lw = w
  finsi
  a.lw = w
retourner

procedure ART_SET_LINESTYLE(a, s)
  si a.st <> nul
    a.st.ls = MPL_LS(s)
  finsi
  a.ls = MPL_LS(s)
retourner

procedure ART_SET_MARKER(a, m)
  si a.st <> nul
    a.st.marker = m
  finsi
  a.marker = m
retourner

procedure ART_SET_ZORDER(a, z)
  a.zo = z
retourner

procedure ART_SET_TEXT(a, t)
  a.texte = chaine(t)
retourner

procedure ART_SET_POSITION(a, p)
  a.x = p[1]
  a.y = p[2]
retourner

procedure ART_SET_OFFSETS(a, pts)
  && nuage : nouvelles positions {{x, y}, …}
  locale xs = {}, ys = {}
  pour chaque p dans pts
    inserer(xs, p[1])
    inserer(ys, p[2])
  suivant
  a.x = xs
  a.y = ys
  a.lim = MPL_LIMITES(xs, ys)
retourner

procedure ART_SET_SIZES(a, s)
  a.s = s
retourner

procedure ART_SET_ARRAY(a, v)
  && nouvelles valeurs (nuage coloré, image)
  si a.genre = "image"
    a.z = v
  sinon
    a.valeurs = NP_FLATTEN(v)
  finsi
retourner

procedure ART_SET_CMAP(a, c)
  a.cmap = GET_CMAP(c)
retourner

procedure ART_SET_CLIM(a, vmin, vmax)
  a.norm.vmin = vmin
  a.norm.vmax = vmax
retourner

procedure ART_SET_HEIGHT(a, h)
  && barre : nouvelle hauteur
  locale r = a.rect_barre
  si r = nul
    retourner
  finsi
  r.valeur = h
  si r.horiz
    r.y1 = r.y0 + h
    a.pts = {{r.y0, r.x0}, {r.y1, r.x0}, {r.y1, r.x1}, {r.y0, r.x1}}
  sinon
    r.y1 = r.y0 + h
    a.pts = {{r.x0, r.y0}, {r.x1, r.y0}, {r.x1, r.y1}, {r.x0, r.y1}}
  finsi
  a.lim = MPL_LIMITES_PTS(a.pts)
retourner

procedure ART_SET_WIDTH(a, w)
  ART_SET_HEIGHT(a, w)
retourner

procedure ART_REMOVE(a)
  locale reste = {}
  pour chaque b dans a.ax.artistes
    si b <> a
      inserer(reste, b)
    finsi
  suivant
  a.ax.artistes = reste
retourner

fonction ART_GET_COLOR(a)
  si a.st <> nul
    retourner a.st.couleur
  finsi
retourner a.fc ou a.c ou a.couleur

fonction ART_GET_LABEL(a)
retourner a.label

fonction ART_GET_XDATA(a)
retourner a.x

fonction ART_GET_YDATA(a)
retourner a.y

&& ---------------------------------------------------------------- cartes : méthodes

fonction CARTE_COULEUR(cm, t)
retourner CARTE_APPELER(cm, t)
