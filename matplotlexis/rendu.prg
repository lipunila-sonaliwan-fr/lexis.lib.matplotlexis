&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : rendu SVG d'une figure (mise en page, axes, artistes, graduations, légendes).
&&
&& Les dimensions sont en points (1/72 de pouce) : une figure de 6.4 x 4.8 pouces mesure
&& 460.8 x 345.6 points ; le PNG est rendu à figsize x dpi pixels.

fonction MPL_SVG_FIGURE(fig, rendu, so)
  MPL.mode_rendu = rendu
  locale W = fig.l * 72, H = fig.h * 72
  fig.wpt = W
  fig.hpt = H
  MPL_MISE_EN_PAGE(fig)
  locale parts = {}
  locale fond = OPT(so, "facecolor") ou fig.facecolor
  si OPT(so, "transparent") = vrai
    fond = "none"
  finsi
  si non OPT(so, "sans_fond") = vrai
    locale fc = MPL_COUL(fond)
    si fc <> nul
      locale fx = 0, fy = 0, fw = W, fh = H
      locale vbf = OPT(so, "viewbox")
      si vbf <> nul
        && recadrage serré : le fond couvre aussi la marge autour de la figure
        fx = min(0, vbf[1])
        fy = min(0, vbf[2])
        fw = max(W, vbf[1] + vbf[3]) - fx
        fh = max(H, vbf[2] + vbf[4]) - fy
      finsi
      inserer(parts, '<rect x="' + MPL_N(fx) + '" y="' + MPL_N(fy) + '" width="' + MPL_N(fw) + '" height="' + MPL_N(fh) + '"' + MPL_REMPLI(fond) + ;
                     sisinon(fig.edgecolor <> nul et fig.linewidth > 0, MPL_TRAIT(fig.edgecolor, fig.linewidth, "-"), "") + '/>')
    finsi
  finsi
  pour chaque ax dans fig.axes
    MPL_DESSINER_AXE(parts, ax, OPT(so, "transparent") = vrai)
  suivant
  MPL_DESSINER_FIGURE_TEXTES(parts, fig)
  locale vb = OPT(so, "viewbox")
  locale entete = ""
  si vb <> nul
    entete = '<svg xmlns="http://www.w3.org/2000/svg" version="1.1" width="' + MPL_N(vb[3]) + sisinon(rendu, '', 'pt') + '" height="' + ;
             MPL_N(vb[4]) + sisinon(rendu, '', 'pt') + '" viewBox="' + MPL_N(vb[1]) + ' ' + MPL_N(vb[2]) + ' ' + MPL_N(vb[3]) + ' ' + MPL_N(vb[4]) + '">'
  sinon
    entete = '<svg xmlns="http://www.w3.org/2000/svg" version="1.1" width="' + MPL_N(W) + sisinon(rendu, '', 'pt') + '" height="' + ;
             MPL_N(H) + sisinon(rendu, '', 'pt') + '" viewBox="0 0 ' + MPL_N(W) + ' ' + MPL_N(H) + '">'
  finsi
  MPL.mode_rendu = faux
retourner entete + car(10) + joindre(parts, car(10)) + car(10) + '</svg>'

&& ---------------------------------------------------------------- mise en page

procedure MPL_MISE_EN_PAGE(fig)
  locale FW = fig.wpt, FH = fig.hpt
  locale fs = MPL_NUM(MPL.rc["font.size"])
  locale principaux = {}
  pour chaque ax dans fig.axes
    si ax.cbar_de = nul et ax.hote = nul
      inserer(principaux, ax)
    finsi
  suivant
  && marges par défaut de matplotlib (fractions)
  locale aj = fig.ajuste ou {}
  locale M_GAUCHE = (aj.left ou 0.125) * FW, M_DROITE = (1 - (aj.right ou 0.9)) * FW
  locale M_BAS = (aj.bottom ou 0.11) * FH, M_HAUT = (1 - (aj.top ou 0.88)) * FH
  locale nc0 = 1, nr0 = 1
  pour chaque ax dans principaux
    si ax.spec <> nul
      nc0 = max(nc0, ax.spec.nc)
      nr0 = max(nr0, ax.spec.nr)
    finsi
  suivant
  locale wsf = aj.wspace ou 0.2, hsf = aj.hspace ou 0.2
  locale ws = wsf * (FW - M_GAUCHE - M_DROITE) / max(1, nc0 + wsf * (nc0 - 1))
  locale hs = hsf * (FH - M_HAUT - M_BAS) / max(1, nr0 + hsf * (nr0 - 1))
  MPL_PLACER(fig, principaux, M_GAUCHE, M_DROITE, M_HAUT, M_BAS, ws, hs)
  si fig.layout <> "none"
    locale pad = sisinon(fig.pad_tight <> nul, fig.pad_tight * fs, 0.6 * fs)
    pour iteration = 1 a 2
      locale mg = 0, md = 0, mh = 0, mb = 0, ig = 0, id_ = 0, ih = 0, ib = 0
      pour chaque ax dans principaux
        locale d = MPL_DECO(ax)
        ax.deco = d
        si ax.spec <> nul
          locale s = ax.spec
          si s.c0 = 0
            mg = max(mg, d.g)
          sinon
            ig = max(ig, d.g)
          finsi
          si s.c1 = s.nc - 1
            md = max(md, d.d)
          sinon
            id_ = max(id_, d.d)
          finsi
          si s.r0 = 0
            mh = max(mh, d.h)
          sinon
            ih = max(ih, d.h)
          finsi
          si s.r1 = s.nr - 1
            mb = max(mb, d.b)
          sinon
            ib = max(ib, d.b)
          finsi
        finsi
      suivant
      M_GAUCHE = mg + pad
      M_DROITE = md + pad
      M_HAUT = mh + pad
      M_BAS = mb + pad
      ws = id_ + ig + pad
      hs = ib + ih + pad
      && textes de la figure
      si fig.suptitre <> nul
        locale st = MPL_TAILLE_TEXTE(fig.suptitre.texte, MPL_TAILLE_POLICE(OPT(fig.suptitre.o, "fontsize", "size") ou MPL.rc["figure.titlesize"]))
        M_HAUT = M_HAUT + st.h + 0.3 * fs
      finsi
      si fig.supx <> nul
        M_BAS = M_BAS + MPL_TAILLE_TEXTE(fig.supx.texte, MPL_TAILLE_POLICE(MPL.rc["figure.labelsize"])).h + 0.3 * fs
      finsi
      si fig.supy <> nul
        M_GAUCHE = M_GAUCHE + MPL_TAILLE_TEXTE(fig.supy.texte, MPL_TAILLE_POLICE(MPL.rc["figure.labelsize"])).h + 0.3 * fs
      finsi
      && légende de figure à l'extérieur (droite)
      pour chaque lg dans fig.legendes
        locale loc = OPT(lg.o, "loc") ou ""
        si contient(loc, "outside")
          locale t = MPL_TAILLE_LEGENDE(fig, nul, lg)
          si contient(loc, "right")
            M_DROITE = M_DROITE + t.l + pad
          sinonsi contient(loc, "left")
            M_GAUCHE = M_GAUCHE + t.l + pad
          sinonsi contient(loc, "upper") ou contient(loc, "top")
            M_HAUT = M_HAUT + t.h + pad
          sinonsi contient(loc, "lower")
            M_BAS = M_BAS + t.h + pad
          finsi
        finsi
      suivant
      si fig.espaces <> nul
        si fig.espaces.w <> nul
          ws = max(ws, fig.espaces.w * (FW - M_GAUCHE - M_DROITE) / max(1, nc0))
        finsi
        si fig.espaces.h <> nul
          hs = max(hs, fig.espaces.h * (FH - M_HAUT - M_BAS) / max(1, nr0))
        finsi
      finsi
      MPL_PLACER(fig, principaux, M_GAUCHE, M_DROITE, M_HAUT, M_BAS, ws, hs)
    suivant
  finsi
  fig.marges = {L = M_GAUCHE, R = M_DROITE, T = M_HAUT, B = M_BAS}
  && rapport d'aspect, puis axes jumeaux et barres de couleurs
  pour chaque ax dans principaux
    MPL_LIMITES_AXE(ax)
    MPL_ASPECT(ax)
  suivant
  pour chaque ax dans fig.axes
    si ax.hote <> nul
      ax.box = copier(ax.hote.box)
      MPL_LIMITES_AXE(ax)
    finsi
  suivant
  pour chaque ax dans principaux
    locale decal = 0
    si ax.jumeau <> nul et ax.jumeau.jumeau_genre = "x"
      decal = MPL_DECO(ax.jumeau).d
    finsi
    pour chaque cb dans ax.cbars
      locale b = ax.box
      locale epais = 0
      si cb.orientation = "horizontal"
        locale l = b.w * cb.shrink
        epais = max(6, l / cb.aspect_cb)
        locale bas_ = MPL_DECO(ax).b
        locale p = sisinon(cb.pad_cb <> nul, cb.pad_cb * FH, 0.6 * fs)
        cb.box = {x = b.x + (b.w - l) / 2, y = b.y + b.h + bas_ + p + decal, w = l, h = epais}
        decal = decal + bas_ + p + epais + MPL_DECO(cb).b
      sinon
        locale h = b.h * cb.shrink
        epais = max(6, h / cb.aspect_cb)
        locale p = sisinon(cb.pad_cb <> nul, cb.pad_cb * FW, 0.8 * fs)
        cb.box = {x = b.x + b.w + p + decal + MPL_DECO_DROITE_SEULE(ax), y = b.y + (b.h - h) / 2, w = epais, h = h}
        decal = decal + p + epais + MPL_DECO(cb).d
      finsi
      MPL_LIMITES_AXE(cb)
    suivant
  suivant
retourner

fonction MPL_DECO_DROITE_SEULE(ax)
  && étiquettes à droite de l'axe lui-même (pas celles des barres de couleurs)
  locale sauve = ax.cbars
  ax.cbars = {}
  locale d = MPL_DECO(ax).d
  ax.cbars = sauve
retourner d

procedure MPL_PLACER(fig, liste_axes, M_GAUCHE, M_DROITE, M_HAUT, M_BAS, ws, hs)
  locale FW = fig.wpt, FH = fig.hpt
  pour chaque ax dans liste_axes
    si ax.rect <> nul
      locale r = ax.rect
      ax.box = {x = r[1] * FW, y = FH - (r[2] + r[4]) * FH, w = r[3] * FW, h = r[4] * FH}
    sinonsi ax.spec <> nul
      locale s = ax.spec
      locale lt = max(10, FW - M_GAUCHE - M_DROITE - (s.nc - 1) * ws)
      locale ht = max(10, FH - M_HAUT - M_BAS - (s.nr - 1) * hs)
      locale wr = s.wr ou NP_ONES(s.nc)
      locale hr = s.hr ou NP_ONES(s.nr)
      locale sw = NP_SUM(wr), sh = NP_SUM(hr)
      locale x = M_GAUCHE
      pour j = 1 a s.c0
        x = x + lt * wr[j] / sw + ws
      suivant
      locale w = 0
      pour j = s.c0 + 1 a s.c1 + 1
        w = w + lt * wr[j] / sw
      suivant
      w = w + (s.c1 - s.c0) * ws
      locale y = M_HAUT
      pour i = 1 a s.r0
        y = y + ht * hr[i] / sh + hs
      suivant
      locale h = 0
      pour i = s.r0 + 1 a s.r1 + 1
        h = h + ht * hr[i] / sh
      suivant
      h = h + (s.r1 - s.r0) * hs
      ax.box = {x = x, y = y, w = max(4, w), h = max(4, h)}
    sinon
      ax.box = {x = M_GAUCHE, y = M_HAUT, w = FW - M_GAUCHE - M_DROITE, h = FH - M_HAUT - M_BAS}
    finsi
  suivant
retourner

procedure MPL_ASPECT(ax)
  locale b = ax.box
  si ax.box_aspect <> nul
    locale h = b.w * ax.box_aspect
    si h > b.h
      locale w = b.h / ax.box_aspect
      b.x = b.x + (b.w - w) / 2
      b.w = w
    sinon
      b.y = b.y + (b.h - h) / 2
      b.h = h
    finsi
  finsi
  si ax.projection = "polar" ou ax.projection = "3d"
    && cadre carré
    locale c = min(b.w, b.h)
    b.x = b.x + (b.w - c) / 2
    b.y = b.y + (b.h - c) / 2
    b.w = c
    b.h = c
    retourner
  finsi
  locale a = ax.aspect
  si a = nul ou a = "auto"
    retourner
  finsi
  locale r = sisinon(a = "equal", 1, MPL_NUM(a))
  locale dx = abs(ax.sx1 - ax.sx0), dy = abs(ax.sy1 - ax.sy0)
  si dx = 0 ou dy = 0
    retourner
  finsi
  si ax.adjustable = "datalim"
    && on élargit les limites
    si b.h / dy > r * b.w / dx
      locale ndy = b.h * dx / (r * b.w)
      locale c = (ax.sy0 + ax.sy1) / 2
      locale sg = sisinon(ax.sy1 >= ax.sy0, 1, -1)
      ax.sy0 = c - sg * ndy / 2
      ax.sy1 = c + sg * ndy / 2
      ax.vy = {MPL_S_INV(ax.yscale, ax.sy0), MPL_S_INV(ax.yscale, ax.sy1)}
    sinon
      locale ndx = r * b.w * dy / b.h
      locale c = (ax.sx0 + ax.sx1) / 2
      locale sg = sisinon(ax.sx1 >= ax.sx0, 1, -1)
      ax.sx0 = c - sg * ndx / 2
      ax.sx1 = c + sg * ndx / 2
      ax.vx = {MPL_S_INV(ax.xscale, ax.sx0), MPL_S_INV(ax.xscale, ax.sx1)}
    finsi
    retourner
  finsi
  si b.h / dy > r * b.w / dx
    locale h = r * b.w * dy / dx
    b.y = b.y + (b.h - h) / 2
    b.h = h
  sinon
    locale w = b.h * dx / (r * dy)
    b.x = b.x + (b.w - w) / 2
    b.w = w
  finsi
retourner

fonction MPL_DECO(ax)
  && place prise autour du cadre (points) : {g, d, h, b}
  locale fs = MPL_NUM(MPL.rc["font.size"])
  locale d = {g = 0, d = 0, h = 0, b = 0}
  MPL_LIMITES_AXE(ax)
  && titre
  pour chaque cote_, t dans ax.titres
    si t <> nul et t.texte <> nul et t.texte <> ""
      locale ts = MPL_TAILLE_POLICE(OPT(t.o, "fontsize", "size") ou MPL.rc["axes.titlesize"])
      d.h = max(d.h, MPL_NUM(MPL.rc["axes.titlepad"]) + MPL_TAILLE_TEXTE(t.texte, ts).h)
    finsi
  suivant
  si ax.projection = "polar"
    locale m = 2.4 * fs
    si ax.thetagrids <> nul et ax.thetagrids.labels <> nul
      && étiquettes angulaires longues (radar)
      pour chaque nom dans ax.thetagrids.labels
        m = max(m, MPL_TAILLE_TEXTE(chaine(nom), MPL_TAILLE_POLICE(MPL.rc["xtick.labelsize"])).l + 0.8 * fs)
      suivant
    finsi
    d.g = d.g + m
    d.d = d.d + m
    d.b = d.b + m
    d.h = d.h + m
    retourner MPL_DECO_SUPP(ax, d)
  finsi
  si ax.projection = "3d"
    locale m = 1.2 * fs
    d.g = d.g + m
    d.d = d.d + m
    d.b = d.b + m
    d.h = d.h + 0.5 * m
    retourner MPL_DECO_SUPP(ax, d)
  finsi
  si non ax.axe_visible
    retourner MPL_DECO_SUPP(ax, d)
  finsi
  && graduations et étiquettes
  pour chaque A_ dans {"X", "Y"}
    locale tk = MPL_TICKS(ax, A_)
    ax["TK_" + A_] = tk
    locale t = ax.tick[A_]
    locale lg = MPL_LONG_TICK(ax, A_)
    locale ts = MPL_TAILLE_POLICE(t.labelsize ou MPL.rc[sisinon(A_ = "X", "xtick.labelsize", "ytick.labelsize")])
    locale pad = MPL_NUM(t.pad ou MPL.rc[sisinon(A_ = "X", "xtick.major.pad", "ytick.major.pad")])
    locale sans = sisinon(A_ = "X", ax.sans_ticks_x, ax.sans_ticks_y) = vrai
    locale cache = ax.masque_lbl[A_]
    locale ext = 0
    si non sans et non cache
      locale rot = MPL_NUM(t.rotation ou 0)
      pour chaque l dans tk.labels
        locale tt = MPL_TAILLE_TEXTE(l, ts)
        locale e = 0
        si A_ = "X"
          e = abs(tt.h * cos(rot * pi() / 180)) + abs(tt.l * sin(rot * pi() / 180))
        sinon
          e = abs(tt.l * cos(rot * pi() / 180)) + abs(tt.h * sin(rot * pi() / 180))
        finsi
        ext = max(ext, e)
      suivant
      ext = ext + pad
      && étiquettes x qui dépassent du cadre à gauche ou à droite (première et dernière graduations)
      si A_ = "X" et rot = 0 et ax.sx1 <> nul et ax.sx1 <> ax.sx0 et #tk.labels = #tk.maj
        pour k = 1 a #tk.maj
          locale fr = (MPL_S(ax.xscale, tk.maj[k]) - ax.sx0) / (ax.sx1 - ax.sx0)
          si fr >= -0.001 et fr <= 1.001
            locale demi = MPL_TAILLE_TEXTE(tk.labels[k], ts).l / 2
            d.d = max(d.d, fr * ax.box.w + demi - ax.box.w)
            d.g = max(d.g, demi - fr * ax.box.w)
          finsi
        suivant
      finsi
    finsi
    si non sans
      ext = ext + lg
    finsi
    && étiquette d'axe
    locale lab = sisinon(A_ = "X", ax.xlabel, ax.ylabel)
    si lab <> nul et lab.texte <> nul et lab.texte <> "" et non (A_ = "X" et ax.xlabel_masque = vrai) et non (A_ = "Y" et ax.ylabel_masque = vrai)
      locale ls = MPL_TAILLE_POLICE(OPT(lab.o, "fontsize", "size") ou MPL.rc["axes.labelsize"])
      ext = ext + MPL_NUM(OPT(lab.o, "labelpad") ou MPL.rc["axes.labelpad"]) + MPL_TAILLE_TEXTE(lab.texte, ls).h
    finsi
    si A_ = "X"
      si ax.cote.x = "top"
        d.h = d.h + ext
      sinon
        d.b = max(d.b, ext)
      finsi
      si tk.offset <> ""
        d.b = d.b + 0.0
      finsi
    sinon
      si ax.cote.y = "right"
        d.d = max(d.d, ext)
      sinon
        d.g = max(d.g, ext)
      finsi
      si tk.offset <> ""
        d.h = max(d.h, 1.3 * ts)
      finsi
    finsi
  suivant
retourner MPL_DECO_SUPP(ax, d)

fonction MPL_DECO_SUPP(ax, d)
  && axes jumeaux, barres de couleurs, légende hors du cadre
  si ax.jumeau <> nul
    si ax.jumeau.box = nul
      ax.jumeau.box = copier(ax.box)
    finsi
    locale dj = MPL_DECO(ax.jumeau)
    si ax.jumeau.jumeau_genre = "x"
      d.d = d.d + dj.d
    sinon
      d.h = d.h + dj.h
    finsi
  finsi
  locale fs = MPL_NUM(MPL.rc["font.size"])
  && tableaux (ax.table) au-dessus ou au-dessous du cadre
  pour chaque t dans ax.tables
    locale ft = MPL_TAILLE_POLICE(OPT(t.o, "fontsize")) * 0.9
    locale ntot = #t.cellules + sisinon(t.col_lbl <> nul, 1, 0)
    locale lgl = 0
    si t.lignes_lbl <> nul
      pour chaque l dans t.lignes_lbl
        lgl = max(lgl, MPL_TAILLE_TEXTE(l, ft).l + ft)
      suivant
    finsi
    d.g = max(d.g, lgl)
    si t.loc = "top"
      d.h = d.h + ntot * ft * 1.6 + 2.5 * ft
    sinonsi t.loc <> "center"
      d.b = max(d.b, ntot * ft * 1.6 + 2.5 * ft)
    finsi
  suivant
  pour chaque cb dans ax.cbars
    si cb.box = nul
      && première passe : boîte provisoire de la barre de couleurs
      si cb.orientation = "horizontal"
        cb.box = {x = ax.box.x, y = ax.box.y, w = ax.box.w * cb.shrink, h = max(6, ax.box.w * cb.shrink / cb.aspect_cb)}
      sinon
        cb.box = {x = ax.box.x, y = ax.box.y, w = max(6, ax.box.h * cb.shrink / cb.aspect_cb), h = ax.box.h * cb.shrink}
      finsi
    finsi
    locale dc = MPL_DECO(cb)
    si cb.orientation = "horizontal"
      locale epais = max(6, ax.box.w * cb.shrink / cb.aspect_cb)
      d.b = d.b + 0.6 * fs + epais + dc.b
    sinon
      locale epais = max(6, ax.box.h * cb.shrink / cb.aspect_cb)
      d.d = d.d + 0.8 * fs + epais + dc.d
    finsi
  suivant
  && légende placée hors du cadre (bbox_to_anchor)
  si ax.legende <> nul
    locale bb = OPT(ax.legende.o, "bbox_to_anchor")
    si bb <> nul
      locale t = MPL_TAILLE_LEGENDE(ax.fig, ax, ax.legende)
      locale loc = OPT(ax.legende.o, "loc") ou "best"
      si bb[1] >= 1
        d.d = max(d.d, (bb[1] - 1) * ax.box.w + sisinon(contient(loc, "left") ou loc = 2 ou loc = 3 ou loc = 6, t.l, t.l / 2))
      finsi
      si bb[1] <= 0
        d.g = max(d.g, -bb[1] * ax.box.w + t.l)
      finsi
      si bb[2] < 0
        d.b = max(d.b, -bb[2] * ax.box.h + sisinon(contient(loc, "upper"), t.h, t.h / 2))
      finsi
      si bb[2] > 1
        d.h = max(d.h, (bb[2] - 1) * ax.box.h + t.h)
      finsi
    finsi
  finsi
retourner d

fonction MPL_LONG_TICK(ax, A_)
  && longueur des graduations à l'extérieur du cadre
  locale t = ax.tick[A_]
  locale lg = MPL_NUM(t.length ou MPL.rc[sisinon(A_ = "X", "xtick.major.size", "ytick.major.size")])
  locale dir = t.direction ou MPL.rc[sisinon(A_ = "X", "xtick.direction", "ytick.direction")]
  si dir = "in"
    retourner 0
  finsi
  si dir = "inout"
    retourner lg / 2
  finsi
retourner lg

&& ---------------------------------------------------------------- dessin d'un axe

procedure MPL_DESSINER_AXE(parts, ax, transparent)
  si ax.projection = "polar"
    MPL_DESSINER_POLAIRE(parts, ax)
    retourner
  finsi
  si ax.projection = "3d"
    MPL_DESSINER_3D(parts, ax)
    retourner
  finsi
  locale b = ax.box
  si ax.vx = nul
    MPL_LIMITES_AXE(ax)
  finsi
  locale tx = MPL_TICKS(ax, "X"), ty = MPL_TICKS(ax, "Y")
  && fond
  locale fc = ax.facecolor ou MPL.rc["axes.facecolor"]
  si ax.fond_transparent <> vrai et non transparent et ax.axe_visible et MPL_COUL(fc) <> nul
    inserer(parts, '<rect x="' + MPL_N(b.x) + '" y="' + MPL_N(b.y) + '" width="' + MPL_N(b.w) + '" height="' + MPL_N(b.h) + '"' + MPL_REMPLI(fc) + '/>')
  sinonsi ax.fond_transparent <> vrai et non ax.axe_visible et ax.facecolor <> nul et MPL_COUL(fc) <> nul
    inserer(parts, '<rect x="' + MPL_N(b.x) + '" y="' + MPL_N(b.y) + '" width="' + MPL_N(b.w) + '" height="' + MPL_N(b.h) + '"' + MPL_REMPLI(fc) + '/>')
  finsi
  && grille (sous les courbes selon axes.axisbelow)
  locale dessous = MPL.rc["axes.axisbelow"]
  locale z_grille = sisinon(dessous = vrai ou dessous = "True", 0.5, sisinon(dessous = "line", 1.5, 2.5))
  && artistes triés par zorder
  locale liste = {}
  locale k = 0
  pour chaque a dans ax.artistes
    k += 1
    si a.visible <> faux
      inserer(liste, {a = a, z = a.zo ou 2, k = k})
    finsi
  suivant
  inserer(liste, {a = nul, z = z_grille, k = 0})
  trier(liste, @MPL_CMP_Z)
  pour chaque e dans liste
    si e.a = nul
      si ax.axe_visible
        MPL_DESSINER_GRILLE(parts, ax, tx, ty)
      finsi
    sinon
      MPL_DESSINER_ARTISTE(parts, ax, e.a)
    finsi
  suivant
  && cadre, graduations, étiquettes
  si ax.axe_visible
    MPL_DESSINER_SPINES(parts, ax)
    MPL_DESSINER_TICKS(parts, ax, "X", tx)
    MPL_DESSINER_TICKS(parts, ax, "Y", ty)
    MPL_DESSINER_LABELS(parts, ax, tx, ty)
  finsi
  MPL_DESSINER_TITRES(parts, ax)
  && textes au-dessus du cadre
  pour chaque a dans ax.artistes
    si a.visible <> faux et (a.genre = "texte" ou a.genre = "annotation") et a.dessine_apres = vrai
      MPL_DESSINER_ARTISTE(parts, ax, a)
    finsi
  suivant
  si ax.legende <> nul
    MPL_DESSINER_LEGENDE(parts, ax.fig, ax, ax.legende)
  finsi
  pour chaque t dans ax.tables
    MPL_DESSINER_TABLEAU(parts, ax, t)
  suivant
retourner

fonction MPL_CMP_Z(a, b)
  si a.z <> b.z
    retourner a.z < b.z
  finsi
retourner a.k < b.k

procedure MPL_DESSINER_GRILLE(parts, ax, tx, ty)
  locale b = ax.box
  pour chaque A_ dans {"X", "Y"}
    pour chaque quel dans {"MIN", ""}
      locale g = ax.grille[A_ + quel]
      locale defaut = quel = "" et MPL_VRAI(MPL.rc["axes.grid"]) et (MPL.rc["axes.grid.axis"] = "both" ou majuscule(MPL.rc["axes.grid.axis"]) = A_)
      locale visible = sisinon(g <> nul, g <> nul et g.visible, defaut)
      si visible et non (ax.cbar_de <> nul)
        locale o = sisinon(g <> nul, g.o, nul)
        locale col = OPT(o, "color", "c") ou MPL.rc["grid.color"]
        locale lw = OPT(o, "linewidth", "lw") ou MPL_NUM(MPL.rc["grid.linewidth"]) * sisinon(quel = "MIN", 0.6, 1)
        locale ls = MPL_LS(OPT(o, "linestyle", "ls") ou MPL.rc["grid.linestyle"])
        locale al = OPT(o, "alpha") ou MPL_NUM(MPL.rc["grid.alpha"])
        locale vals = sisinon(A_ = "X", sisinon(quel = "", tx.maj, tx.mineurs), sisinon(quel = "", ty.maj, ty.mineurs))
        locale d = {}
        pour chaque v dans vals
          si A_ = "X"
            locale px = MPL_TX(ax, v)
            si px <> nul
              inserer(d, "M" + MPL_N(px) + " " + MPL_N(b.y) + "V" + MPL_N(b.y + b.h))
            finsi
          sinon
            locale py = MPL_TY(ax, v)
            si py <> nul
              inserer(d, "M" + MPL_N(b.x) + " " + MPL_N(py) + "H" + MPL_N(b.x + b.w))
            finsi
          finsi
        suivant
        si #d > 0
          inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(col, lw, ls, sisinon(al < 1, al, nul), nul, "butt") + '/>')
        finsi
      finsi
    suivant
  suivant
retourner

procedure MPL_DESSINER_SPINES(parts, ax)
  locale b = ax.box
  pour chaque nom dans {"left", "right", "bottom", "top"}
    locale sp = ax.spines[majuscule(nom)]
    si sp.visible
      locale c = sp.couleur ou MPL.rc["axes.edgecolor"]
      locale lw = sp.epaisseur ou MPL_NUM(MPL.rc["axes.linewidth"])
      locale pos = MPL_POSITION_SPINE(ax, nom)
      locale x0 = 0, y0 = 0, x1 = 0, y1 = 0
      si nom = "left" ou nom = "right"
        x0 = pos
        x1 = pos
        y0 = b.y
        y1 = b.y + b.h
        si sp.limites <> nul
          y0 = MPL_TY(ax, sp.limites[2])
          y1 = MPL_TY(ax, sp.limites[1])
        finsi
      sinon
        y0 = pos
        y1 = pos
        x0 = b.x
        x1 = b.x + b.w
        si sp.limites <> nul
          x0 = MPL_TX(ax, sp.limites[1])
          x1 = MPL_TX(ax, sp.limites[2])
        finsi
      finsi
      si lw > 0
        inserer(parts, '<path d="M' + MPL_N(x0) + ' ' + MPL_N(y0) + 'L' + MPL_N(x1) + ' ' + MPL_N(y1) + '" fill="none"' + ;
                       MPL_TRAIT(c, lw, sp.ls ou "-", nul, nul, "projecting") + '/>')
      finsi
    finsi
  suivant
retourner

fonction MPL_POSITION_SPINE(ax, nom)
  && coordonnée du bord : x pour left/right, y pour top/bottom
  locale b = ax.box
  locale sp = ax.spines[majuscule(nom)]
  locale base = 0
  locale dehors = 0
  faire cas
  cas nom = "left"
    base = b.x
    dehors = -1
  cas nom = "right"
    base = b.x + b.w
    dehors = 1
  cas nom = "top"
    base = b.y
    dehors = -1
  autrement
    base = b.y + b.h
    dehors = 1
  fincas
  locale p = sp.position
  si p = nul
    retourner base
  finsi
  faire cas
  cas p[1] = "outward"
    retourner base + dehors * p[2]
  cas p[1] = "data"
    si nom = "left" ou nom = "right"
      retourner MPL_TX(ax, p[2]) ou base
    finsi
    retourner MPL_TY(ax, p[2]) ou base
  cas p[1] = "axes"
    si nom = "left" ou nom = "right"
      retourner MPL_TXA(ax, p[2])
    finsi
    retourner MPL_TYA(ax, p[2])
  fincas
retourner base

procedure MPL_DESSINER_TICKS(parts, ax, A_, tk)
  locale b = ax.box
  locale t = ax.tick[A_]
  locale sans = sisinon(A_ = "X", ax.sans_ticks_x, ax.sans_ticks_y) = vrai
  si sans
    retourner
  finsi
  locale cle = sisinon(A_ = "X", "xtick", "ytick")
  locale lg = MPL_NUM(t.length ou MPL.rc[cle + ".major.size"])
  locale lgm = MPL_NUM(t.minor_length ou MPL.rc[cle + ".minor.size"])
  locale w = MPL_NUM(t.width ou MPL.rc[cle + ".major.width"])
  locale wm = MPL_NUM(t.minor_width ou MPL.rc[cle + ".minor.width"])
  locale c = t.color ou MPL.rc[cle + ".color"]
  locale dir = t.direction ou MPL.rc[cle + ".direction"]
  && côtés graduées
  locale cotes = {}
  si A_ = "X"
    locale bas = sisinon(t.bottom <> nul, t.bottom, sisinon(ax.cote.x = "top", faux, MPL_VRAI(MPL.rc["xtick.bottom"])))
    locale haut = sisinon(t.top <> nul, t.top, sisinon(ax.cote.x = "top", vrai, MPL_VRAI(MPL.rc["xtick.top"])))
    si bas
      inserer(cotes, "bottom")
    finsi
    si haut
      inserer(cotes, "top")
    finsi
  sinon
    locale g = sisinon(t.left <> nul, t.left, sisinon(ax.cote.y = "right", faux, MPL_VRAI(MPL.rc["ytick.left"])))
    locale d = sisinon(t.right <> nul, t.right, sisinon(ax.cote.y = "right", vrai, MPL_VRAI(MPL.rc["ytick.right"])))
    si g
      inserer(cotes, "left")
    finsi
    si d
      inserer(cotes, "right")
    finsi
  finsi
  locale chemins = {}
  locale chemins_m = {}
  pour chaque cote_ dans cotes
    locale pos = MPL_POSITION_SPINE(ax, cote_)
    locale sgn = sisinon(cote_ = "bottom" ou cote_ = "right", 1, -1)
    pour chaque liste_ dans {{tk.maj, lg, chemins}, {tk.mineurs, lgm, chemins_m}}
      locale l = liste_[2]
      locale a0 = 0, a1 = 0
      si dir = "in"
        a0 = -sgn * l
        a1 = 0
      sinonsi dir = "inout"
        a0 = -sgn * l / 2
        a1 = sgn * l / 2
      sinon
        a0 = 0
        a1 = sgn * l
      finsi
      pour chaque v dans liste_[1]
        si A_ = "X"
          locale px = MPL_TX(ax, v)
          si px <> nul et px >= b.x - 0.5 et px <= b.x + b.w + 0.5
            inserer(liste_[3], "M" + MPL_N(px) + " " + MPL_N(pos + a0) + "V" + MPL_N(pos + a1))
          finsi
        sinon
          locale py = MPL_TY(ax, v)
          si py <> nul et py >= b.y - 0.5 et py <= b.y + b.h + 0.5
            inserer(liste_[3], "M" + MPL_N(pos + a0) + " " + MPL_N(py) + "H" + MPL_N(pos + a1))
          finsi
        finsi
      suivant
    suivant
  suivant
  si #chemins > 0 et lg > 0
    inserer(parts, '<path d="' + joindre(chemins, "") + '" fill="none"' + MPL_TRAIT(c, w, "-", nul, nul, "butt") + '/>')
  finsi
  si #chemins_m > 0 et lgm > 0
    inserer(parts, '<path d="' + joindre(chemins_m, "") + '" fill="none"' + MPL_TRAIT(c, wm, "-", nul, nul, "butt") + '/>')
  finsi
retourner

procedure MPL_DESSINER_LABELS(parts, ax, tx, ty)
  locale b = ax.box
  locale fs = MPL_NUM(MPL.rc["font.size"])
  && étiquettes des graduations
  pour chaque A_ dans {"X", "Y"}
    locale tk = sisinon(A_ = "X", tx, ty)
    locale t = ax.tick[A_]
    locale cle = sisinon(A_ = "X", "xtick", "ytick")
    locale ts = MPL_TAILLE_POLICE(t.labelsize ou MPL.rc[cle + ".labelsize"])
    locale lc = t.labelcolor ou MPL.rc[cle + ".labelcolor"]
    si lc = nul ou lc = "inherit"
      lc = t.color ou MPL.rc[cle + ".color"]
    finsi
    locale pad = MPL_NUM(t.pad ou MPL.rc[cle + ".major.pad"])
    locale lg = MPL_LONG_TICK(ax, A_)
    locale sans = sisinon(A_ = "X", ax.sans_ticks_x, ax.sans_ticks_y) = vrai
    locale cache = ax.masque_lbl[A_]
    locale ext = 0
    si non sans et non cache
      locale rot = MPL_NUM(t.rotation ou 0)
      locale cote_ = sisinon(A_ = "X", ax.cote.x, ax.cote.y)
      si A_ = "X" et t.labeltop = vrai
        cote_ = "top"
      finsi
      si A_ = "Y" et t.labelright = vrai
        cote_ = "right"
      finsi
      locale masquer = (A_ = "X" et t.labelbottom = faux et cote_ = "bottom") ou (A_ = "Y" et t.labelleft = faux et cote_ = "left")
      locale pos = MPL_POSITION_SPINE(ax, sisinon(A_ = "X", sisinon(cote_ = "top", "top", "bottom"), sisinon(cote_ = "right", "right", "left")))
      pour i = 1 a #tk.maj
        locale v = tk.maj[i]
        locale lbl = tk.labels[i]
        si lbl <> nul et lbl <> "" et non masquer
          si A_ = "X"
            locale px = MPL_TX(ax, v)
            si px <> nul
              locale ha = t.ha ou sisinon(rot = 0, "center", sisinon(rot > 0, "right", "left"))
              locale va = sisinon(cote_ = "top", "bottom", "top")
              locale y = sisinon(cote_ = "top", pos - lg - pad, pos + lg + pad)
              locale bb = MPL_SVG_TEXTE(parts, px, y, lbl, {taille = ts, couleur = lc, ha = ha, va = va, rot = rot, gras = t.gras = "bold", mode_rot = "default"})
              si bb <> nul
                ext = max(ext, sisinon(cote_ = "top", y - bb.y0, bb.y1 - y))
              finsi
            finsi
          sinon
            locale py = MPL_TY(ax, v)
            si py <> nul
              locale x = sisinon(cote_ = "right", pos + lg + pad, pos - lg - pad)
              locale bb = MPL_SVG_TEXTE(parts, x, py, lbl, {taille = ts, couleur = lc, ha = sisinon(cote_ = "right", "left", "right"), ;
                                                            va = "center", rot = rot, mode_rot = "default"})
              si bb <> nul
                ext = max(ext, sisinon(cote_ = "right", bb.x1 - x, x - bb.x0))
              finsi
            finsi
          finsi
        finsi
      suivant
      && facteur d'échelle (notation scientifique)
      si tk.offset <> ""
        si A_ = "X"
          MPL_SVG_TEXTE(parts, b.x + b.w, pos + lg + pad + ext + 0.2 * ts, tk.offset, {taille = ts, couleur = lc, ha = "right", va = "top"})
        sinon
          MPL_SVG_TEXTE(parts, sisinon(cote_ = "right", b.x + b.w, b.x), b.y - 0.3 * ts, tk.offset, {taille = ts, couleur = lc, ;
                                                                                               ha = sisinon(cote_ = "right", "right", "left"), va = "bottom"})
        finsi
      finsi
      ext = ext + pad
    finsi
    si non sans
      ext = ext + lg
    finsi
    && étiquette de l'axe
    locale lab = sisinon(A_ = "X", ax.xlabel, ax.ylabel)
    si lab <> nul et lab.texte <> nul et lab.texte <> "" et non (A_ = "X" et ax.xlabel_masque = vrai) et non (A_ = "Y" et ax.ylabel_masque = vrai)
      locale ls = MPL_TAILLE_POLICE(OPT(lab.o, "fontsize", "size") ou MPL.rc["axes.labelsize"])
      locale lp = MPL_NUM(OPT(lab.o, "labelpad") ou MPL.rc["axes.labelpad"])
      locale coul = OPT(lab.o, "color", "c") ou MPL.rc["axes.labelcolor"]
      locale gras = OPT(lab.o, "fontweight", "weight") = "bold" ou MPL.rc["axes.labelweight"] = "bold"
      locale locx = OPT(lab.o, "loc")
      si A_ = "X"
        locale cote_ = ax[majuscule("labelpos_x")] ou ax.cote.x
        locale x = b.x + b.w / 2
        locale ha = "center"
        si locx = "left"
          x = b.x
          ha = "left"
        sinonsi locx = "right"
          x = b.x + b.w
          ha = "right"
        finsi
        si cote_ = "top"
          MPL_SVG_TEXTE(parts, x, b.y - ext - lp, lab.texte, {taille = ls, couleur = coul, ha = ha, va = "bottom", gras = gras})
        sinon
          MPL_SVG_TEXTE(parts, x, MPL_POSITION_SPINE(ax, "bottom") + ext + lp, lab.texte, {taille = ls, couleur = coul, ha = ha, va = "top", gras = gras})
        finsi
      sinon
        locale cote_ = ax[majuscule("labelpos_y")] ou ax.cote.y
        locale y = b.y + b.h / 2
        locale ha = "center"
        si locx = "top"
          y = b.y
          ha = "right"
        sinonsi locx = "bottom"
          y = b.y + b.h
          ha = "left"
        finsi
        si cote_ = "right"
          MPL_SVG_TEXTE(parts, MPL_POSITION_SPINE(ax, "right") + ext + lp, y, lab.texte, {taille = ls, couleur = coul, ha = ha, va = "top", rot = 90, gras = gras})
        sinon
          MPL_SVG_TEXTE(parts, MPL_POSITION_SPINE(ax, "left") - ext - lp, y, lab.texte, {taille = ls, couleur = coul, ha = ha, va = "bottom", rot = 90, gras = gras})
        finsi
      finsi
    finsi
  suivant
retourner

procedure MPL_DESSINER_TITRES(parts, ax)
  locale b = ax.box
  locale haut = b.y
  && graduations en haut (matshow, twiny)
  si ax.axe_visible et (ax.cote.x = "top" ou ax.tick.x.labeltop = vrai) et ax.projection = "rect"
    haut = haut - MPL_DECO_HAUT_TICKS(ax)
  finsi
  si ax.projection = "polar"
    haut = haut - 2.0 * MPL_NUM(MPL.rc["font.size"])
  finsi
  pour chaque cote_, t dans ax.titres
    si t <> nul et t.texte <> nul et t.texte <> ""
      locale ts = MPL_TAILLE_POLICE(OPT(t.o, "fontsize", "size") ou MPL.rc["axes.titlesize"])
      locale pad = MPL_NUM(OPT(t.o, "pad") ou MPL.rc["axes.titlepad"])
      locale x = b.x + b.w / 2
      locale ha = "center"
      si cote_ = "left"
        x = b.x
        ha = "left"
      sinonsi cote_ = "right"
        x = b.x + b.w
        ha = "right"
      finsi
      locale coul = OPT(t.o, "color", "c") ou sisinon(MPL.rc["axes.titlecolor"] = "auto", MPL.rc["text.color"], MPL.rc["axes.titlecolor"])
      locale gras = (OPT(t.o, "fontweight", "weight") ou MPL.rc["axes.titleweight"]) = "bold"
      locale y = haut - pad
      si OPT(t.o, "y") <> nul
        y = MPL_TYA(ax, OPT(t.o, "y"))
      finsi
      MPL_SVG_TEXTE(parts, x, y, t.texte, {taille = ts, couleur = coul, ha = ha, va = "bottom", gras = gras})
    finsi
  suivant
retourner

fonction MPL_DECO_HAUT_TICKS(ax)
  locale t = ax.tick.x
  locale ts = MPL_TAILLE_POLICE(t.labelsize ou MPL.rc["xtick.labelsize"])
  locale e = MPL_LONG_TICK(ax, "X") + MPL_NUM(MPL.rc["xtick.major.pad"])
  si non ax.masque_lbl.x
    e = e + 1.2 * ts
  finsi
  si ax.xlabel <> nul et ax.cote.x = "top"
    e = e + 1.2 * MPL_TAILLE_POLICE(MPL.rc["axes.labelsize"]) + MPL_NUM(MPL.rc["axes.labelpad"])
  finsi
retourner e

&& ---------------------------------------------------------------- artistes

fonction MPL_PT(ax, x, y)
  && point d'un artiste en coordonnées de la figure
  si ax.projection = "polar"
    retourner MPL_POLAIRE_PT(ax, x, y)
  finsi
  locale px = MPL_TX(ax, x), py = MPL_TY(ax, y)
  si px = nul ou py = nul
    retourner nul
  finsi
retourner {px, py}

fonction MPL_BOITE_COUPE(ax)
  si ax.projection = "polar"
    && découpage au carré englobant le disque (léger débord accepté)
    retourner {x = ax.box.x - 1, y = ax.box.y - 1, w = ax.box.w + 2, h = ax.box.h + 2}
  finsi
retourner ax.box

procedure MPL_DESSINER_ARTISTE(parts, ax, a)
  locale g = a.genre
  faire cas
  cas g = "ligne"
    MPL_DESSINER_LIGNE(parts, ax, a)
  cas g = "nuage"
    MPL_DESSINER_NUAGE(parts, ax, a)
  cas g = "poly"
    MPL_DESSINER_POLY(parts, ax, a)
  cas g = "segments"
    MPL_DESSINER_SEGMENTS(parts, ax, a)
  cas g = "axligne"
    MPL_DESSINER_AXLIGNE(parts, ax, a)
  cas g = "axbande"
    MPL_DESSINER_AXBANDE(parts, ax, a)
  cas g = "droite"
    MPL_DESSINER_DROITE(parts, ax, a)
  cas g = "texte"
    si a.dessine_apres <> vrai
      MPL_DESSINER_TEXTE(parts, ax, a)
    finsi
  cas g = "annotation"
    MPL_DESSINER_ANNOTATION(parts, ax, a)
  cas g = "image"
    MPL_DESSINER_IMAGE(parts, ax, a)
  cas g = "cellules"
    MPL_DESSINER_CELLULES(parts, ax, a)
  cas g = "contour"
    MPL_DESSINER_CONTOUR(parts, ax, a)
  cas g = "contourf"
    MPL_DESSINER_CONTOURF(parts, ax, a)
  cas g = "clabel"
    MPL_DESSINER_CLABEL(parts, ax, a)
  cas g = "fleches"
    MPL_DESSINER_FLECHES(parts, ax, a)
  cas g = "quiverkey"
    MPL_DESSINER_QUIVERKEY(parts, ax, a)
  cas g = "courant"
    MPL_DESSINER_COURANT(parts, ax, a)
  cas g = "degrade"
    MPL_DESSINER_DEGRADE(parts, ax, a)
  fincas
retourner

fonction MPL_POINTS_LIGNE(ax, a)
  && points de la courbe (avec marches et densification en polaire) ; nul = coupure
  locale x = a.x, y = a.y
  locale ds = a.st.ds
  locale xs = {}, ys = {}
  locale n = min(#x, #y)
  si ds = "steps-pre" ou ds = "steps"
    pour i = 1 a n
      si i > 1
        inserer(xs, x[i - 1])
        inserer(ys, y[i])
      finsi
      inserer(xs, x[i])
      inserer(ys, y[i])
    suivant
  sinonsi ds = "steps-post"
    pour i = 1 a n
      si i > 1
        inserer(xs, x[i])
        inserer(ys, y[i - 1])
      finsi
      inserer(xs, x[i])
      inserer(ys, y[i])
    suivant
  sinonsi ds = "steps-mid"
    pour i = 1 a n
      si i > 1
        locale m = (x[i - 1] + x[i]) / 2
        inserer(xs, m)
        inserer(ys, y[i - 1])
        inserer(xs, m)
        inserer(ys, y[i])
      finsi
      inserer(xs, x[i])
      inserer(ys, y[i])
    suivant
  sinon
    xs = x
    ys = y
  finsi
  locale pts = {}
  locale polaire = ax.projection = "polar"
  pour i = 1 a min(#xs, #ys)
    si MPL_EST_NAN(xs[i]) ou MPL_EST_NAN(ys[i])
      inserer(pts, {"nan"})
    sinon
      si polaire et i > 1 et non MPL_EST_NAN(xs[i - 1]) et non MPL_EST_NAN(ys[i - 1])
        && arcs : segments intermédiaires quand l'angle change beaucoup
        locale da = xs[i] - xs[i - 1]
        locale k = min(60, plancher(abs(da) / 0.05))
        pour j = 1 a k - 1
          locale t = j / k
          inserer(pts, MPL_PT(ax, xs[i - 1] + da * t, ys[i - 1] + (ys[i] - ys[i - 1]) * t) ou {"nan"})
        suivant
      finsi
      locale p = MPL_PT(ax, xs[i], ys[i])
      inserer(pts, p ou {"nan"})
    finsi
  suivant
retourner pts

fonction MPL_SANS_NAN(pts)
  && points « nan » remplacés par nul (coupures) pour le découpage
  locale r = {}
  locale n = #pts
  pour i = 1 a n
    si pts[i][1] = "nan"
      r[i] = nul
    sinon
      r[i] = pts[i]
    finsi
  suivant
retourner r

procedure MPL_DESSINER_LIGNE(parts, ax, a)
  locale st = a.st
  locale pts = MPL_POINTS_LIGNE(ax, a)
  locale b = MPL_BOITE_COUPE(ax)
  si st.ls <> "none" et #pts >= 2
    && découpage : morceaux sans coupure
    locale morceaux = {}
    locale cur = {}
    pour chaque p dans pts
      si p[1] = "nan"
        si #cur > 0
          inserer(morceaux, cur)
        finsi
        cur = {}
      sinon
        inserer(cur, p)
      finsi
    suivant
    si #cur > 0
      inserer(morceaux, cur)
    finsi
    locale d = {}
    pour chaque m dans morceaux
      pour chaque pl dans MPL_COUPER_POLYLIGNE(m, b)
        si #pl >= 2
          inserer(d, MPL_D_POINTS(pl, faux))
        finsi
      suivant
    suivant
    si #d > 0
      inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(st.couleur, st.lw, st.ls, a.alpha, st.dashes, st.solid_capstyle) + '/>')
    finsi
  finsi
  && marqueurs
  si st.marker <> nul
    locale mfc = st.mfc ou st.couleur
    locale mec = st.mec ou st.couleur
    si st.fillstyle = "none"
      mfc = "none"
    finsi
    locale rempli = MPL_MARQUEUR_REMPLI(st.marker)
    locale af = sisinon(rempli, MPL_REMPLI(mfc, a.alpha), ' fill="none"')
    locale as_ = MPL_TRAIT(sisinon(rempli, mec, st.mec ou st.couleur), st.mew * sisinon(rempli, 1, 1), "-", a.alpha, nul, "butt")
    locale idx = MPL_MARKEVERY(st.markevery, min(#a.x, #a.y))
    pour chaque i dans idx
      si non MPL_EST_NAN(a.x[i]) et non MPL_EST_NAN(a.y[i])
        locale p = MPL_PT(ax, a.x[i], a.y[i])
        si p <> nul et MPL_DANS_BOITE(p[1], p[2], b, 0.01)
          inserer(parts, MPL_MARQUEUR(st.marker, p[1], p[2], st.ms, af, as_))
        finsi
      finsi
    suivant
  finsi
  && barres d'erreur rattachées : déjà dessinées comme artiste à part
retourner

fonction MPL_MARKEVERY(me, n)
  locale r = {}
  si me = nul
    pour i = 1 a n
      inserer(r, i)
    suivant
    retourner r
  finsi
  si type(me) = "table"
    pour chaque v dans me
      inserer(r, v + 1)
    suivant
    retourner r
  finsi
  pour i = 1 a n pas max(1, entier(me))
    inserer(r, i)
  suivant
retourner r

procedure MPL_DESSINER_NUAGE(parts, ax, a)
  locale b = MPL_BOITE_COUPE(ax)
  locale n = min(#a.x, #a.y)
  locale m = a.marker
  locale rempli = MPL_MARQUEUR_REMPLI(m)
  locale ec0 = a.ec
  si ec0 = nul
    ec0 = MPL.rc["scatter.edgecolors"]
  finsi
  pour i = 1 a n
    si non MPL_EST_NAN(a.x[i]) et non MPL_EST_NAN(a.y[i])
      locale p = MPL_PT(ax, a.x[i], a.y[i])
      si p <> nul et MPL_DANS_BOITE(p[1], p[2], b, 0.01)
        locale s = sisinon(type(a.s) = "table", a.s[mod(i - 1, #a.s) + 1], a.s)
        locale taille = racine(max(0, s))
        locale c = nul
        si a.valeurs <> nul
          c = MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, a.valeurs[i]))
        sinonsi type(a.c) = "table" et #a.c > 0 et type(a.c[1]) <> "nombre"
          c = a.c[mod(i - 1, #a.c) + 1]
        sinon
          c = a.c
        finsi
        locale ec = sisinon(type(ec0) = "table", ec0[mod(i - 1, #ec0) + 1], ec0)
        si ec = "face"
          ec = c
        finsi
        locale lw = sisinon(type(a.lw) = "table", a.lw[mod(i - 1, #a.lw) + 1], a.lw)
        si lw = nul
          lw = sisinon(ec0 = "face", 0, 1)
        finsi
        si non rempli
          inserer(parts, MPL_MARQUEUR(m, p[1], p[2], taille, ' fill="none"', MPL_TRAIT(c, lw ou 1.5, "-", a.alpha, nul, "butt")))
        sinon
          inserer(parts, MPL_MARQUEUR(m, p[1], p[2], taille, MPL_REMPLI(c, a.alpha), MPL_TRAIT(ec, lw, "-", a.alpha, nul, "butt")))
        finsi
      finsi
    finsi
  suivant
retourner

procedure MPL_DESSINER_POLY(parts, ax, a)
  locale pts = {}
  pour chaque p dans a.pts
    locale q = MPL_PT(ax, p[1], p[2])
    si q <> nul
      inserer(pts, q)
    finsi
  suivant
  si #pts < 2
    retourner
  finsi
  locale b = MPL_BOITE_COUPE(ax)
  locale ec = a.ec
  si ec = nul et MPL_VRAI(MPL.rc["patch.force_edgecolor"])
    ec = MPL.rc["patch.edgecolor"]
  finsi
  si ec = "face"
    ec = a.fc
  finsi
  locale lw = a.lw
  si lw = nul
    lw = sisinon(ec = nul, 0, MPL_NUM(MPL.rc["patch.linewidth"]))
  finsi
  si a.ferme
    locale c = MPL_COUPER_POLYGONE(pts, b)
    si #c >= 3
      inserer(parts, '<path d="' + MPL_D_POINTS(c, vrai) + '"' + MPL_REMPLI(a.fc, a.alpha) + MPL_TRAIT(ec, lw, a.ls ou "-", a.alpha, nul, "butt") + '/>')
      si a.hatch <> nul
        MPL_HACHURES(parts, c, a.hatch, ec ou "black", 1)
      finsi
    finsi
  sinon
    locale d = {}
    pour chaque pl dans MPL_COUPER_POLYLIGNE(pts, b)
      inserer(d, MPL_D_POINTS(pl, faux))
    suivant
    si #d > 0
      inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(ec ou a.fc, lw, a.ls ou "-", a.alpha, nul, "butt") + '/>')
    finsi
  finsi
retourner

procedure MPL_DESSINER_SEGMENTS(parts, ax, a)
  locale b = MPL_BOITE_COUPE(ax)
  locale d = {}
  pour chaque s dans a.segs
    locale p = MPL_PT(ax, s[1], s[2]), q = MPL_PT(ax, s[3], s[4])
    si p <> nul et q <> nul
      locale c = MPL_COUPER_SEGMENT(p[1], p[2], q[1], q[2], b)
      si c <> nul
        inserer(d, "M" + MPL_N(c[1]) + " " + MPL_N(c[2]) + "L" + MPL_N(c[3]) + " " + MPL_N(c[4]))
      finsi
    finsi
  suivant
  locale couleur = a.couleur
  si type(couleur) = "table" et #couleur > 0 et type(couleur[1]) <> "nombre"
    && une couleur par segment
    pour i = 1 a #a.segs
      locale s = a.segs[i]
      locale p = MPL_PT(ax, s[1], s[2]), q = MPL_PT(ax, s[3], s[4])
      si p <> nul et q <> nul
        locale c = MPL_COUPER_SEGMENT(p[1], p[2], q[1], q[2], b)
        si c <> nul
          inserer(parts, '<path d="M' + MPL_N(c[1]) + " " + MPL_N(c[2]) + "L" + MPL_N(c[3]) + " " + MPL_N(c[4]) + '" fill="none"' + ;
                         MPL_TRAIT(couleur[mod(i - 1, #couleur) + 1], a.lw, a.ls ou "-", a.alpha, nul, "butt") + '/>')
        finsi
      finsi
    suivant
  sinonsi #d > 0
    inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(couleur, a.lw, a.ls ou "-", a.alpha, nul, "butt") + '/>')
  finsi
  && chapeaux des barres d'erreur
  si a.caps <> nul et a.capsize > 0
    locale dc = {}
    pour chaque c dans a.caps
      locale p = MPL_PT(ax, c[1], c[2])
      si p <> nul et MPL_DANS_BOITE(p[1], p[2], b, 0.5)
        si c[3] = "h"
          inserer(dc, "M" + MPL_N(p[1] - a.capsize) + " " + MPL_N(p[2]) + "H" + MPL_N(p[1] + a.capsize))
        sinon
          inserer(dc, "M" + MPL_N(p[1]) + " " + MPL_N(p[2] - a.capsize) + "V" + MPL_N(p[2] + a.capsize))
        finsi
      finsi
    suivant
    si #dc > 0
      inserer(parts, '<path d="' + joindre(dc, "") + '" fill="none"' + MPL_TRAIT(couleur, a.capthick ou a.lw, "-", a.alpha, nul, "butt") + '/>')
    finsi
  finsi
retourner

procedure MPL_DESSINER_AXLIGNE(parts, ax, a)
  locale st = a.st
  locale p0 = nul, p1 = nul
  si a.sens = "h"
    locale y = MPL_TY(ax, a.v)
    si y = nul ou y < ax.box.y - 0.01 ou y > ax.box.y + ax.box.h + 0.01
      retourner
    finsi
    p0 = {MPL_TXA(ax, a.a0), y}
    p1 = {MPL_TXA(ax, a.a1), y}
  sinon
    locale x = MPL_TX(ax, a.v)
    si x = nul ou x < ax.box.x - 0.01 ou x > ax.box.x + ax.box.w + 0.01
      retourner
    finsi
    p0 = {x, MPL_TYA(ax, a.a0)}
    p1 = {x, MPL_TYA(ax, a.a1)}
  finsi
  inserer(parts, '<path d="M' + MPL_N(p0[1]) + ' ' + MPL_N(p0[2]) + 'L' + MPL_N(p1[1]) + ' ' + MPL_N(p1[2]) + '" fill="none"' + ;
                 MPL_TRAIT(st.couleur, st.lw, st.ls, a.alpha, st.dashes, "butt") + '/>')
retourner

procedure MPL_DESSINER_AXBANDE(parts, ax, a)
  locale pts = {}
  si a.sens = "h"
    locale y0 = MPL_TY(ax, a.v0), y1 = MPL_TY(ax, a.v1)
    si y0 = nul ou y1 = nul
      retourner
    finsi
    locale x0 = MPL_TXA(ax, a.a0), x1 = MPL_TXA(ax, a.a1)
    pts = {{x0, y0}, {x1, y0}, {x1, y1}, {x0, y1}}
  sinon
    locale x0 = MPL_TX(ax, a.v0), x1 = MPL_TX(ax, a.v1)
    si x0 = nul ou x1 = nul
      retourner
    finsi
    locale y0 = MPL_TYA(ax, a.a0), y1 = MPL_TYA(ax, a.a1)
    pts = {{x0, y0}, {x1, y0}, {x1, y1}, {x0, y1}}
  finsi
  locale c = MPL_COUPER_POLYGONE(pts, ax.box)
  si #c >= 3
    inserer(parts, '<path d="' + MPL_D_POINTS(c, vrai) + '"' + MPL_REMPLI(a.fc, a.alpha) + MPL_TRAIT(a.ec, OPT(a.o, "linewidth", "lw") ou sisinon(a.ec <> nul, 1, 0), "-", a.alpha) + '/>')
    si OPT(a.o, "hatch") <> nul
      MPL_HACHURES(parts, c, OPT(a.o, "hatch"), a.ec ou "black", 1)
    finsi
  finsi
retourner

procedure MPL_DESSINER_DROITE(parts, ax, a)
  locale st = a.st
  locale p = MPL_PT(ax, a.p1[1], a.p1[2])
  locale q = nul
  si a.p2 <> nul
    q = MPL_PT(ax, a.p2[1], a.p2[2])
  sinon
    q = MPL_PT(ax, a.p1[1] + 1, a.p1[2] + (a.pente ou 0))
  finsi
  si p = nul ou q = nul
    retourner
  finsi
  locale dx = q[1] - p[1], dy = q[2] - p[2]
  locale l = racine(dx * dx + dy * dy)
  si l = 0
    retourner
  finsi
  locale grand = 10 * (ax.box.w + ax.box.h)
  locale c = MPL_COUPER_SEGMENT(p[1] - dx / l * grand, p[2] - dy / l * grand, p[1] + dx / l * grand, p[2] + dy / l * grand, ax.box)
  si c <> nul
    inserer(parts, '<path d="M' + MPL_N(c[1]) + ' ' + MPL_N(c[2]) + 'L' + MPL_N(c[3]) + ' ' + MPL_N(c[4]) + '" fill="none"' + ;
                   MPL_TRAIT(st.couleur, st.lw, st.ls, a.alpha, st.dashes, "butt") + '/>')
  finsi
retourner

fonction MPL_OPTS_TEXTE(o, a)
  && options de texte communes : taille, couleur, alignements, rotation, graisse
  locale t = {}
  t.taille = MPL_TAILLE_POLICE(OPT(o, "fontsize", "size"))
  t.couleur = OPT(o, "color", "c") ou MPL.rc["text.color"]
  t.ha = OPT(o, "ha", "horizontalalignment") ou sisinon(a <> nul, a.ha, nul) ou "left"
  t.va = OPT(o, "va", "verticalalignment") ou sisinon(a <> nul, a.va, nul) ou "baseline"
  t.rot = OPT(o, "rotation") ou 0
  t.mode_rot = OPT(o, "rotation_mode") ou "default"
  t.gras = OPT(o, "fontweight", "weight") = "bold"
  t.ital = OPT(o, "fontstyle", "style") = "italic"
  t.alpha = OPT(o, "alpha")
  locale fam = OPT(o, "family", "fontfamily")
  si fam <> nul
    fam = minuscule(fam)
    t.famille = sisinon(contient(fam, "mono"), "mono", sisinon(contient(fam, "serif") et non contient(fam, "sans"), "serif", "sans"))
  finsi
retourner t

procedure MPL_DESSINER_TEXTE(parts, ax, a)
  locale o = a.o
  locale t = MPL_OPTS_TEXTE(o, a)
  locale x = 0, y = 0
  si a.etiquette_barre <> nul
    && étiquette de barre (bar_label)
    locale e = a.etiquette_barre
    locale r = e.r
    t.taille = MPL_TAILLE_POLICE(OPT(o, "fontsize"))
    si r.horiz
      locale yc = (r.x0 + r.x1) / 2
      si e.genre = "center"
        locale p = MPL_PT(ax, (r.y0 + r.y1) / 2, yc)
        x = p[1]
        y = p[2]
        t.ha = "center"
        t.va = "center"
      sinon
        locale p = MPL_PT(ax, r.y1, yc)
        locale sg = sisinon(r.y1 >= r.y0, 1, -1)
        x = p[1] + sg * (e.pad + 2)
        y = p[2]
        t.ha = sisinon(sg > 0, "left", "right")
        t.va = "center"
      finsi
    sinon
      locale xc = (r.x0 + r.x1) / 2
      si e.genre = "center"
        locale p = MPL_PT(ax, xc, (r.y0 + r.y1) / 2)
        x = p[1]
        y = p[2]
        t.ha = "center"
        t.va = "center"
      sinon
        locale p = MPL_PT(ax, xc, r.y1)
        locale sg = sisinon(r.y1 >= r.y0, 1, -1)
        x = p[1]
        y = p[2] - sg * (e.pad + 1)
        t.ha = "center"
        t.va = sisinon(sg > 0, "bottom", "top")
      finsi
    finsi
  sinon
    locale p = MPL_POINT(ax, a.x, a.y, a.coords)
    si p = nul ou p[1] = nul ou p[2] = nul
      retourner
    finsi
    x = p[1]
    y = p[2]
  finsi
  locale bb = OPT(o, "bbox")
  si bb <> nul
    && boîte derrière le texte
    locale p0 = {}
    locale bt = MPL_SVG_TEXTE(p0, x, y, a.texte, t)
    si bt <> nul
      locale pad = (OPT(bb, "pad") ou 0.3) * t.taille
      locale style = OPT(bb, "boxstyle") ou "square"
      pour chaque morceau dans decouper(style, ",")
        si commencepar(rogner(morceau), "pad=")
          pad = (nombre(souschaine(rogner(morceau), 5)) ou 0.3) * t.taille
        finsi
      suivant
      locale rx = sisinon(commencepar(style, "round"), pad, 0)
      inserer(parts, '<rect x="' + MPL_N(bt.x0 - pad) + '" y="' + MPL_N(bt.y0 - pad) + '" width="' + MPL_N(bt.x1 - bt.x0 + 2 * pad) + ;
                     '" height="' + MPL_N(bt.y1 - bt.y0 + 2 * pad) + '" rx="' + MPL_N(rx) + '"' + ;
                     MPL_REMPLI(OPT(bb, "facecolor", "fc") ou "white", OPT(bb, "alpha")) + ;
                     MPL_TRAIT(OPT(bb, "edgecolor", "ec") ou "black", OPT(bb, "linewidth", "lw") ou 1, "-", OPT(bb, "alpha")) + '/>')
    finsi
  finsi
  MPL_SVG_TEXTE(parts, x, y, a.texte, t)
retourner

procedure MPL_DESSINER_ANNOTATION(parts, ax, a)
  locale o = a.o
  locale cible = MPL_COORDS_ANNOT(ax, a.xy, a.xycoords, nul)
  locale pt = MPL_COORDS_ANNOT(ax, a.xytext, a.textcoords, cible)
  si cible = nul ou pt = nul
    retourner
  finsi
  locale t = MPL_OPTS_TEXTE(o, nul)
  si OPT(o, "ha", "horizontalalignment") = nul et a.fleche <> nul
    t.ha = "center"
  finsi
  si OPT(o, "va", "verticalalignment") = nul et a.fleche <> nul
    t.va = "center"
  finsi
  locale p0 = {}
  locale bt = MPL_SVG_TEXTE(p0, pt[1], pt[2], a.texte, t)
  && flèche
  si a.fleche <> nul et bt <> nul
    locale ap = a.fleche
    locale style = OPT(ap, "arrowstyle") ou "-|>"
    locale coul = OPT(ap, "color", "facecolor", "fc", "edgecolor") ou "black"
    locale lw = OPT(ap, "linewidth", "lw") ou 1
    locale reduction = OPT(ap, "shrink")
    && départ : bord de la boîte du texte, dans la direction de la cible
    locale cx = (bt.x0 + bt.x1) / 2, cy = (bt.y0 + bt.y1) / 2
    locale dx = cible[1] - cx, dy = cible[2] - cy
    locale tmin = 1
    si dx <> 0
      tmin = min(tmin, abs(((bt.x1 - bt.x0) / 2 + 2) / dx))
    finsi
    si dy <> 0
      tmin = min(tmin, abs(((bt.y1 - bt.y0) / 2 + 2) / dy))
    finsi
    locale sx = cx + dx * tmin, sy = cy + dy * tmin
    locale ex = cible[1], ey = cible[2]
    locale long = racine((ex - sx) ^ 2 + (ey - sy) ^ 2)
    si reduction <> nul et long > 0
      locale r = reduction * long
      ex = ex - (ex - sx) / long * r
      ey = ey - (ey - sy) / long * r
    finsi
    locale shb = OPT(ap, "shrinkB")
    si shb = nul et reduction = nul
      shb = 2
    finsi
    si shb <> nul et long > 0
      ex = ex - (ex - sx) / long * shb
      ey = ey - (ey - sy) / long * shb
    finsi
    locale rad = 0
    locale cs = OPT(ap, "connectionstyle")
    si cs <> nul et contient(cs, "rad=")
      rad = nombre(souschaine(cs, position("rad=", cs) + 4)) ou 0
    finsi
    locale chemin = ""
    locale tx = ex - sx, ty = ey - sy
    && direction d'arrivée (pour la pointe)
    locale ax_ = tx, ay_ = ty
    si rad <> 0
      locale mx = (sx + ex) / 2 - rad * ty, my = (sy + ey) / 2 + rad * tx
      chemin = "M" + MPL_N(sx) + " " + MPL_N(sy) + "Q" + MPL_N(mx) + " " + MPL_N(my) + " " + MPL_N(ex) + " " + MPL_N(ey)
      ax_ = ex - mx
      ay_ = ey - my
    sinon
      chemin = "M" + MPL_N(sx) + " " + MPL_N(sy) + "L" + MPL_N(ex) + " " + MPL_N(ey)
    finsi
    locale la = racine(ax_ * ax_ + ay_ * ay_)
    si la > 0 et (style = "fancy" ou style = "simple" ou style = "wedge")
      && flèche pleine
      locale ux = ax_ / la, uy = ay_ / la
      locale tete = 8 * max(1, lw * 0.7), larg = 5 * max(1, lw * 0.7)
      inserer(parts, '<path d="' + chemin + '" fill="none"' + MPL_TRAIT(coul, lw * 2, "-", OPT(ap, "alpha"), nul, "butt") + '/>')
      inserer(parts, '<polygon points="' + MPL_N(ex) + ',' + MPL_N(ey) + ' ' + MPL_N(ex - ux * tete - uy * larg) + ',' + MPL_N(ey - uy * tete + ux * larg) + ' ' + ;
                     MPL_N(ex - ux * tete + uy * larg) + ',' + MPL_N(ey - uy * tete - ux * larg) + '"' + MPL_REMPLI(coul, OPT(ap, "alpha")) + '/>')
    sinon
      inserer(parts, '<path d="' + chemin + '" fill="none"' + MPL_TRAIT(coul, lw, OPT(ap, "linestyle", "ls") ou "-", OPT(ap, "alpha"), nul, "butt") + '/>')
      si la > 0 et style <> "-"
        locale ux = ax_ / la, uy = ay_ / la
        locale tete = OPT(ap, "headlength") ou 7 * max(1, lw * 0.6)
        locale larg = OPT(ap, "headwidth") ou 3.5 * max(1, lw * 0.6)
        locale bouts = {}
        si contient(style, ">")
          inserer(bouts, {ex, ey, ux, uy})
        finsi
        si commencepar(style, "<")
          && pointe au départ
          locale bx = (sx - (ex - sx) * 0), by = sy
          locale lb = racine(tx * tx + ty * ty)
          inserer(bouts, {sx, sy, -tx / lb, -ty / lb})
        finsi
        pour chaque bo dans bouts
          locale px = bo[1], py = bo[2], vx = bo[3], vy = bo[4]
          si contient(style, "|>")
            inserer(parts, '<polygon points="' + MPL_N(px) + ',' + MPL_N(py) + ' ' + MPL_N(px - vx * tete - vy * larg) + ',' + MPL_N(py - vy * tete + vx * larg) + ' ' + ;
                           MPL_N(px - vx * tete + vy * larg) + ',' + MPL_N(py - vy * tete - vx * larg) + '"' + MPL_REMPLI(coul, OPT(ap, "alpha")) + ;
                           MPL_TRAIT(coul, lw, "-", OPT(ap, "alpha")) + '/>')
          sinon
            inserer(parts, '<path d="M' + MPL_N(px - vx * tete - vy * larg) + ' ' + MPL_N(py - vy * tete + vx * larg) + 'L' + MPL_N(px) + ' ' + MPL_N(py) + ;
                           'L' + MPL_N(px - vx * tete + vy * larg) + ' ' + MPL_N(py - vy * tete - vx * larg) + '" fill="none"' + MPL_TRAIT(coul, lw, "-", OPT(ap, "alpha")) + '/>')
          finsi
        suivant
      finsi
    finsi
  finsi
  && boîte puis texte
  locale bb = OPT(o, "bbox")
  si bb <> nul et bt <> nul
    locale pad = 0.3 * t.taille
    locale style = OPT(bb, "boxstyle") ou "square"
    inserer(parts, '<rect x="' + MPL_N(bt.x0 - pad) + '" y="' + MPL_N(bt.y0 - pad) + '" width="' + MPL_N(bt.x1 - bt.x0 + 2 * pad) + ;
                   '" height="' + MPL_N(bt.y1 - bt.y0 + 2 * pad) + '" rx="' + MPL_N(sisinon(commencepar(style, "round"), pad, 0)) + '"' + ;
                   MPL_REMPLI(OPT(bb, "facecolor", "fc") ou "white", OPT(bb, "alpha")) + MPL_TRAIT(OPT(bb, "edgecolor", "ec") ou "black", OPT(bb, "linewidth", "lw") ou 1, "-") + '/>')
  finsi
  pour chaque s dans p0
    inserer(parts, s)
  suivant
retourner

fonction MPL_COORDS_ANNOT(ax, xy, coords, ref)
  si xy = nul
    retourner nul
  finsi
  si coords = "offset points" et ref <> nul
    retourner {ref[1] + xy[1], ref[2] - xy[2]}
  finsi
  si coords = "offset pixels" et ref <> nul
    retourner {ref[1] + xy[1] * 0.72, ref[2] - xy[2] * 0.72}
  finsi
  si coords = "offset fontsize" et ref <> nul
    locale fs = MPL_NUM(MPL.rc["font.size"])
    retourner {ref[1] + xy[1] * fs, ref[2] - xy[2] * fs}
  finsi
  si coords = "axes" ou coords = "axes fraction"
    retourner {MPL_TXA(ax, xy[1]), MPL_TYA(ax, xy[2])}
  finsi
  si coords = "figure" ou coords = "figure fraction"
    retourner {xy[1] * ax.fig.wpt, ax.fig.hpt - xy[2] * ax.fig.hpt}
  finsi
retourner MPL_PT(ax, xy[1], xy[2])

procedure MPL_DESSINER_IMAGE(parts, ax, a)
  locale e = a.ext
  locale nr = a.nr, nc = a.nc
  locale dx = (e[2] - e[1]) / nc
  && lignes : de haut en bas pour origin = "upper" (ligne 1 en y = e[4] côté « haut » de l'extent)
  locale b = ax.box
  pour i = 1 a nr
    locale yv0 = 0, yv1 = 0
    si a.origine = "lower"
      yv0 = e[3] + (i - 1) * (e[4] - e[3]) / nr
      yv1 = e[3] + i * (e[4] - e[3]) / nr
    sinon
      yv0 = e[4] + (i - 1) * (e[3] - e[4]) / nr
      yv1 = e[4] + i * (e[3] - e[4]) / nr
    finsi
    locale py0 = MPL_TY(ax, yv0), py1 = MPL_TY(ax, yv1)
    si py0 <> nul et py1 <> nul
      && suites de cases de même couleur fusionnées
      locale j = 1
      tantque j <= nc
        locale c = MPL_COULEUR_CASE(a, a.z[i][j])
        locale k = j
        tantque k + 1 <= nc et MPL_COULEUR_CASE(a, a.z[i][k + 1]) = c
          k += 1
        fintantque
        si c <> nul
          locale px0 = MPL_TX(ax, e[1] + (j - 1) * dx), px1 = MPL_TX(ax, e[1] + k * dx)
          && léger recouvrement vers la case / la ligne suivante (pas de joint clair à l'anticrénelage)
          locale ry = py1, rx = px1
          si a.alpha = nul
            ry = py1 + sisinon(py1 > py0, 0.4, -0.4)
            rx = px1 + sisinon(px1 > px0, 0.4, -0.4)
          finsi
          locale pts = MPL_COUPER_POLYGONE({{px0, py0}, {rx, py0}, {rx, ry}, {px0, ry}}, b)
          si #pts >= 3
            inserer(parts, '<path d="' + MPL_D_POINTS(pts, vrai) + '" fill="' + c + '"' + sisinon(a.alpha <> nul, ' fill-opacity="' + MPL_N(a.alpha) + '"', "") + '/>')
          finsi
        finsi
        j = k + 1
      fintantque
    finsi
  suivant
retourner

fonction MPL_COULEUR_CASE(a, v)
  si a.rgb
    si v = nul
      retourner nul
    finsi
    retourner MPL_HEX({r = MPL_OCTET(v[1] * sisinon(v[1] <= 1, 255, 1)), g = MPL_OCTET(v[2] * sisinon(v[2] <= 1, 255, 1)), b = MPL_OCTET(v[3] * sisinon(v[3] <= 1, 255, 1))})
  finsi
  si MPL_EST_NAN(v)
    retourner nul
  finsi
retourner MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, v))

procedure MPL_DESSINER_CELLULES(parts, ax, a)
  && cases colorées regroupées par couleur
  locale b = MPL_BOITE_COUPE(ax)
  locale groupes = {}
  locale ordre = {}
  pour i = 1 a #a.polys
    locale v = a.valeurs[i]
    si non MPL_EST_NAN(v)
      locale c = MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, v))
      locale pts = {}
      pour chaque p dans a.polys[i]
        locale q = MPL_PT(ax, p[1], p[2])
        si q <> nul
          inserer(pts, q)
        finsi
      suivant
      locale cp = MPL_COUPER_POLYGONE(pts, b)
      si #cp >= 3
        si groupes[c] = nul
          groupes[c] = {}
          inserer(ordre, c)
        finsi
        inserer(groupes[c], MPL_D_POINTS(cp, vrai))
      finsi
    finsi
  suivant
  locale ec = a.ec
  pour chaque c dans ordre
    locale trait = ""
    si ec = "face"
      trait = ' stroke="' + c + '" stroke-width="' + MPL_N(a.lw ou 0.3) + '" stroke-linejoin="round"'
    sinonsi ec <> nul et ec <> "none"
      trait = MPL_TRAIT(ec, a.lw ou 0.5, "-", a.alpha)
    finsi
    inserer(parts, '<path d="' + joindre(groupes[c], "") + '" fill="' + c + '"' + sisinon(a.alpha <> nul, ' fill-opacity="' + MPL_N(a.alpha) + '"', "") + trait + '/>')
  suivant
retourner

fonction MPL_COULEUR_NIVEAU(a, i, v)
  && couleur de la ligne de niveau i (valeur v)
  locale cs = a.couleurs
  si cs <> nul
    si type(cs) = "table" et #cs > 0 et type(cs[1]) <> "nombre"
      retourner cs[mod(i - 1, #cs) + 1]
    finsi
    retourner cs
  finsi
retourner MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, v))

procedure MPL_DESSINER_CONTOUR(parts, ax, a)
  locale b = MPL_BOITE_COUPE(ax)
  pour i = 1 a #a.niveaux
    locale n = a.niveaux[i]
    locale d = {}
    pour chaque s dans n.segs
      locale p = MPL_PT(ax, s[1], s[2]), q = MPL_PT(ax, s[3], s[4])
      si p <> nul et q <> nul
        locale c = MPL_COUPER_SEGMENT(p[1], p[2], q[1], q[2], b)
        si c <> nul
          inserer(d, "M" + MPL_N(c[1]) + " " + MPL_N(c[2]) + "L" + MPL_N(c[3]) + " " + MPL_N(c[4]))
        finsi
      finsi
    suivant
    si #d > 0
      locale coul = MPL_COULEUR_NIVEAU(a, i, n.v)
      locale ls = "-"
      si a.ls <> nul
        ls = MPL_LS(sisinon(type(a.ls) = "table", a.ls[mod(i - 1, #a.ls) + 1], a.ls))
      sinonsi n.v < 0 et a.couleurs <> nul et type(a.couleurs) = "chaine"
        ls = MPL_LS(MPL.rc["contour.negative_linestyle"])
      finsi
      locale lw = sisinon(type(a.lw) = "table", a.lw[mod(i - 1, #a.lw) + 1], a.lw)
      inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(coul, lw, ls, a.alpha, nul, "round") + '/>')
    finsi
  suivant
retourner

procedure MPL_DESSINER_CONTOURF(parts, ax, a)
  locale b = MPL_BOITE_COUPE(ax)
  pour i = 1 a #a.bandes
    locale bd = a.bandes[i]
    locale d = {}
    pour chaque poly dans bd.polys
      locale pts = {}
      pour chaque p dans poly
        locale q = MPL_PT(ax, p[1], p[2])
        si q <> nul
          inserer(pts, q)
        finsi
      suivant
      locale cp = MPL_COUPER_POLYGONE(pts, b)
      si #cp >= 3
        inserer(d, MPL_D_POINTS(cp, vrai))
      finsi
    suivant
    si #d > 0
      locale coul = MPL_COULEUR_NIVEAU(a, i, (bd.v0 + bd.v1) / 2)
      si a.couleurs = nul
        && couleur au milieu de la bande, normalisée sur les niveaux extrêmes
        locale t = (i - 0.5) / #a.bandes
        si a.norm.genre = "lin" et (a.norm.vmin <> a.levels[1] ou a.norm.vmax <> a.levels[#a.levels])
          t = MPL_NORME(a.norm, (bd.v0 + bd.v1) / 2)
        sinonsi a.norm.genre <> "lin"
          t = MPL_NORME(a.norm, (bd.v0 + bd.v1) / 2)
        finsi
        coul = MPL_CARTE_HEX(a.cmap, t)
      finsi
      locale cc = MPL_COUL(coul, a.alpha)
      inserer(parts, '<path d="' + joindre(d, "") + '"' + MPL_REMPLI(coul, a.alpha) + sisinon(a.alpha = nul, ' stroke="' + cc.hex + '" stroke-width="0.4" stroke-linejoin="round"', '') + '/>')
      si a.hachures <> nul
        locale h = a.hachures[mod(i - 1, #a.hachures) + 1]
        si h <> nul et h <> ""
          pour chaque poly dans bd.polys
            locale pts = {}
            pour chaque p dans poly
              inserer(pts, MPL_PT(ax, p[1], p[2]))
            suivant
            MPL_HACHURES(parts, MPL_COUPER_POLYGONE(pts, b), h, "black", 0.8)
          suivant
        finsi
      finsi
    finsi
  suivant
retourner

procedure MPL_DESSINER_CLABEL(parts, ax, a)
  locale cs = a.cs
  locale fs = MPL_TAILLE_POLICE(OPT(a.o, "fontsize"))
  locale inline = OPT(a.o, "inline") <> faux
  locale places = {}
  pour i = 1 a #cs.niveaux
    locale n = cs.niveaux[i]
    si #n.segs > 0 et (a.choix = nul ou contient(a.choix, n.v))
      && segment éloigné des étiquettes déjà placées, assez proche du centre du niveau, dans le cadre
      locale cx = 0, cy = 0, k = 0
      locale cands = {}
      pour chaque s dans n.segs
        locale p = MPL_PT(ax, (s[1] + s[3]) / 2, (s[2] + s[4]) / 2)
        si p <> nul et MPL_DANS_BOITE(p[1], p[2], ax.box, -2 * fs)
          inserer(cands, {s = s, p = p})
          cx += p[1]
          cy += p[2]
          k += 1
        finsi
      suivant
      locale meilleur = nul, sm = nul
      si k > 0
        cx = cx / k
        cy = cy / k
        locale pasc = max(1, plancher(k / 400))
        pour ic = 1 a k pas pasc
          locale c = cands[ic]
          locale dmin = 10 * fs
          pour chaque q dans places
            dmin = min(dmin, racine((c.p[1] - q[1]) ^ 2 + (c.p[2] - q[2]) ^ 2))
          suivant
          locale score = dmin - 0.15 * racine((c.p[1] - cx) ^ 2 + (c.p[2] - cy) ^ 2)
          si sm = nul ou score > sm
            sm = score
            meilleur = c.s
          finsi
        suivant
      finsi
      si meilleur <> nul
        locale p = MPL_PT(ax, (meilleur[1] + meilleur[3]) / 2, (meilleur[2] + meilleur[4]) / 2)
        inserer(places, p)
        locale q1 = MPL_PT(ax, meilleur[1], meilleur[2]), q2 = MPL_PT(ax, meilleur[3], meilleur[4])
        locale ang = atan(-(q2[2] - q1[2]), q2[1] - q1[1]) * 180 / pi()
        si ang > 90
          ang = ang - 180
        finsi
        si ang < -90
          ang = ang + 180
        finsi
        locale txt = sisinon(type(a.fmt) = "table", chaine(a.fmt[n.v] ou MPL_GENERAL(n.v)), FORMATER(n.v, a.fmt))
        locale coul = OPT(a.o, "colors") ou MPL_COULEUR_NIVEAU(cs, i, n.v)
        si inline
          locale tt = MPL_TAILLE_TEXTE(txt, fs)
          locale r = ang * pi() / 180
          locale fondc = ax.facecolor ou MPL.rc["axes.facecolor"]
          && fond sous l'étiquette (interruption de la ligne)
          locale hw = tt.l / 2 + 2, hh = fs * 0.6
          locale c_ = cos(-r), s_ = sin(-r)
          locale coins = {}
          pour chaque cc dans {{-hw, -hh}, {hw, -hh}, {hw, hh}, {-hw, hh}}
            inserer(coins, {p[1] + cc[1] * c_ - cc[2] * s_, p[2] + cc[1] * s_ + cc[2] * c_})
          suivant
          inserer(parts, '<path d="' + MPL_D_POINTS(coins, vrai) + '"' + MPL_REMPLI(fondc) + '/>')
        finsi
        MPL_SVG_TEXTE(parts, p[1], p[2], txt, {taille = fs, couleur = coul, ha = "center", va = "center", rot = ang})
      finsi
    finsi
  suivant
retourner

procedure MPL_DESSINER_FLECHES(parts, ax, a)
  locale n = #a.u
  si n = 0
    retourner
  finsi
  locale b = ax.box
  && échelle : longueur moyenne -> 1/(1.8 x max(10, √n)) de la largeur des axes (comme matplotlib)
  locale moy = 0
  pour i = 1 a n
    moy += racine(a.u[i] ^ 2 + a.v[i] ^ 2)
  suivant
  moy = moy / n
  si moy = 0
    moy = 1
  finsi
  locale sn = max(10, racine(n))
  locale echelle = a.echelle
  locale k = 0
  si echelle = nul
    k = b.w / (1.8 * moy * sn)
  sinon
    k = b.w / echelle
  finsi
  locale larg = (a.largeur ou 0.005) * b.w
  pour i = 1 a n
    locale p = MPL_PT(ax, a.x[i], a.y[i])
    si p <> nul et MPL_DANS_BOITE(p[1], p[2], b, 1)
      locale ux = a.u[i], uy = a.v[i]
      locale dx = 0, dy = 0
      si a.angles = "xy"
        locale q = MPL_PT(ax, a.x[i] + ux, a.y[i] + uy)
        dx = (q[1] - p[1])
        dy = (q[2] - p[2])
        si echelle <> nul
          dx = dx / echelle
          dy = dy / echelle
        finsi
      sinon
        dx = ux * k
        dy = -uy * k
      finsi
      locale l = racine(dx * dx + dy * dy)
      si l > 0.01
        locale ex = dx / l, ey = dy / l
        locale nx = -ey, ny = ex
        locale x0 = p[1], y0 = p[2]
        si a.pivot = "mid" ou a.pivot = "middle"
          x0 = x0 - dx / 2
          y0 = y0 - dy / 2
        sinonsi a.pivot = "tip"
          x0 = x0 - dx
          y0 = y0 - dy
        finsi
        locale hl = 5 * larg, hw = 3 * larg, hal = 4.5 * larg
        si l < hl
          && petite flèche : réduite proportionnellement
          locale f = l / hl
          hl = l
          hw = hw * f
          hal = hal * f
        finsi
        locale w2 = larg / 2
        locale bx = x0 + ex * (l - hal), by = y0 + ey * (l - hal)
        locale pts = {{x0 + nx * w2, y0 + ny * w2}, {bx + nx * w2, by + ny * w2}, {x0 + ex * (l - hl) + nx * hw, y0 + ey * (l - hl) + ny * hw}, ;
                      {x0 + ex * l, y0 + ey * l}, {x0 + ex * (l - hl) - nx * hw, y0 + ey * (l - hl) - ny * hw}, {bx - nx * w2, by - ny * w2}, ;
                      {x0 - nx * w2, y0 - ny * w2}}
        locale c = a.couleur
        si a.valeurs <> nul
          c = MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, a.valeurs[i]))
        sinonsi type(c) = "table" et #c > 0 et type(c[1]) <> "nombre"
          c = c[mod(i - 1, #c) + 1]
        finsi
        inserer(parts, '<polygon points="' + MPL_POINTS_ATTR(pts) + '"' + MPL_REMPLI(c, a.alpha) + '/>')
      finsi
    finsi
  suivant
  a.k_echelle = k
retourner

procedure MPL_DESSINER_QUIVERKEY(parts, ax, a)
  locale q = a.q
  locale k = q.k_echelle ou 1
  locale b = ax.box
  locale x = MPL_TXA(ax, a.x), y = MPL_TYA(ax, a.y)
  locale l = a.u * k
  locale larg = (q.largeur ou 0.005) * b.w
  locale hl = 5 * larg, hw = 3 * larg, hal = 4.5 * larg
  locale x0 = x - l / 2
  locale pts = {{x0, y - larg / 2}, {x0 + l - hal, y - larg / 2}, {x0 + l - hl, y - hw}, {x0 + l, y}, {x0 + l - hl, y + hw}, {x0 + l - hal, y + larg / 2}, {x0, y + larg / 2}}
  inserer(parts, '<polygon points="' + MPL_POINTS_ATTR(pts) + '"' + MPL_REMPLI(q.couleur) + '/>')
  MPL_SVG_TEXTE(parts, x, y + hw + 2, a.texte, {taille = MPL_TAILLE_POLICE(OPT(a.o, "fontsize")), ha = "center", va = "top"})
retourner

procedure MPL_DESSINER_COURANT(parts, ax, a)
  locale b = ax.box
  pour chaque l dans a.lignes
    locale pts = {}
    pour i = 1 a #l.x
      inserer(pts, MPL_PT(ax, l.x[i], l.y[i]))
    suivant
    locale c = a.couleur
    si a.par_valeur
      && couleur selon la valeur : segment par segment
      pour i = 1 a #pts - 1
        locale s = MPL_COUPER_SEGMENT(pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2], b)
        si s <> nul
          inserer(parts, '<path d="M' + MPL_N(s[1]) + ' ' + MPL_N(s[2]) + 'L' + MPL_N(s[3]) + ' ' + MPL_N(s[4]) + '" fill="none"' + ;
                         MPL_TRAIT(MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, l.v[i])), a.lw, "-", a.alpha, nul, "round") + '/>')
        finsi
      suivant
    sinon
      locale d = {}
      pour chaque pl dans MPL_COUPER_POLYLIGNE(pts, b)
        inserer(d, MPL_D_POINTS(pl, faux))
      suivant
      si #d > 0
        inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(c, a.lw, "-", a.alpha, nul, "round") + '/>')
      finsi
    finsi
    && flèche au milieu, dans le sens d'intégration
    locale m = max(2, min(#pts - 1, l.n_av + plancher((#pts - l.n_av) / 2)))
    si m >= 2 et m <= #pts
      locale p = pts[m], q = pts[m - 1]
      locale dx = p[1] - q[1], dy = p[2] - q[2]
      locale ll = racine(dx * dx + dy * dy)
      si ll > 0 et MPL_DANS_BOITE(p[1], p[2], b, 0)
        locale ux = dx / ll, uy = dy / ll
        locale t = 7 * a.taille_fleche, w = 3 * a.taille_fleche
        locale cf = c
        si a.par_valeur
          cf = MPL_CARTE_HEX(a.cmap, MPL_NORME(a.norm, l.v[m]))
        finsi
        inserer(parts, '<polygon points="' + MPL_N(p[1] + ux * t / 2) + ',' + MPL_N(p[2] + uy * t / 2) + ' ' + ;
                       MPL_N(p[1] - ux * t / 2 - uy * w) + ',' + MPL_N(p[2] - uy * t / 2 + ux * w) + ' ' + ;
                       MPL_N(p[1] - ux * t / 2 + uy * w) + ',' + MPL_N(p[2] - uy * t / 2 - ux * w) + '"' + MPL_REMPLI(cf, a.alpha) + '/>')
      finsi
    finsi
  suivant
retourner

procedure MPL_DESSINER_DEGRADE(parts, ax, a)
  && contenu d'une barre de couleurs
  locale m = a.m
  locale b = ax.box
  locale horiz = ax.orientation = "horizontal"
  locale nm = m.norm
  si m.levels <> nul et m.genre = "contourf"
    && bandes des niveaux
    locale lv = m.levels
    pour i = 1 a #lv - 1
      locale coul = MPL_COULEUR_NIVEAU(m, i, (lv[i] + lv[i + 1]) / 2)
      si m.couleurs = nul
        coul = MPL_CARTE_HEX(m.cmap, sisinon(nm.genre = "lin" et nm.vmin = lv[1] et nm.vmax = lv[#lv], (i - 0.5) / (#lv - 1), MPL_NORME(nm, (lv[i] + lv[i + 1]) / 2)))
      finsi
      locale p0 = 0, p1 = 0
      si horiz
        p0 = MPL_TX(ax, lv[i])
        p1 = MPL_TX(ax, lv[i + 1])
        inserer(parts, '<rect x="' + MPL_N(min(p0, p1)) + '" y="' + MPL_N(b.y) + '" width="' + MPL_N(abs(p1 - p0)) + '" height="' + MPL_N(b.h) + '"' + ;
                       MPL_REMPLI(coul) + ' stroke="' + MPL_COUL(coul).hex + '" stroke-width="0.3"/>')
      sinon
        p0 = MPL_TY(ax, lv[i])
        p1 = MPL_TY(ax, lv[i + 1])
        inserer(parts, '<rect x="' + MPL_N(b.x) + '" y="' + MPL_N(min(p0, p1)) + '" width="' + MPL_N(b.w) + '" height="' + MPL_N(abs(p1 - p0)) + '"' + ;
                       MPL_REMPLI(coul) + ' stroke="' + MPL_COUL(coul).hex + '" stroke-width="0.3"/>')
      finsi
    suivant
    retourner
  finsi
  locale n = 128
  si m.cmap.genre = "qualitative"
    n = #m.cmap.pts
  finsi
  si m.cmap.n <> nul
    n = m.cmap.n
  finsi
  si nm.genre = "bornes"
    n = #nm.bornes - 1
  finsi
  pour i = 0 a n - 1
    locale t0 = i / n, t1 = (i + 1) / n
    locale coul = MPL_CARTE_HEX(m.cmap, (i + 0.5) / n)
    && positions en valeurs : inverse de la normalisation
    locale v0 = MPL_NORME_INVERSE(nm, t0), v1 = MPL_NORME_INVERSE(nm, t1)
    si nm.genre = "bornes"
      v0 = nm.bornes[i + 1]
      v1 = nm.bornes[i + 2]
    finsi
    si horiz
      locale p0 = MPL_TX(ax, v0), p1 = MPL_TX(ax, v1)
      si p0 <> nul et p1 <> nul
        inserer(parts, '<rect x="' + MPL_N(min(p0, p1)) + '" y="' + MPL_N(b.y) + '" width="' + MPL_N(abs(p1 - p0) + 1) + '" height="' + MPL_N(b.h) + '" fill="' + coul + '"/>')
      finsi
    sinon
      locale p0 = MPL_TY(ax, v0), p1 = MPL_TY(ax, v1)
      si p0 <> nul et p1 <> nul
        inserer(parts, '<rect x="' + MPL_N(b.x) + '" y="' + MPL_N(min(p0, p1) - 0.5) + '" width="' + MPL_N(b.w) + '" height="' + MPL_N(abs(p1 - p0) + 1) + '" fill="' + coul + '"/>')
      finsi
    finsi
  suivant
retourner

&& ---------------------------------------------------------------- légende

fonction MPL_ENTREES_LEGENDE(fig, ax, lg)
  && {{handle, label}} selon les artistes (ax nul : tous les axes de la figure)
  locale entrees = {}
  locale liste_axes = sisinon(ax = nul, fig.axes, {ax})
  si ax <> nul et ax.jumeau <> nul et lg.handles = nul et lg.labels = nul
    && legend() de l'hôte ne montre que ses courbes (comme matplotlib)
  finsi
  si lg.handles <> nul
    pour i = 1 a #lg.handles
      locale h = lg.handles[i]
      locale l = sisinon(lg.labels <> nul, lg.labels[i], MPL_LABEL(MPL_ARTISTE_DE(h)))
      inserer(entrees, {h = MPL_ARTISTE_DE(h), l = l})
    suivant
    retourner entrees
  finsi
  si lg.labels <> nul
    && legend({"a", "b"}) : étiquettes données dans l'ordre des courbes
    locale i = 0
    pour chaque a dans liste_axes[1].artistes
      si (a.genre = "ligne" ou a.genre = "poly" ou a.genre = "nuage" ou a.genre = "segments") et a.compte_legende <> faux
        i += 1
        si i <= #lg.labels
          inserer(entrees, {h = a, l = lg.labels[i]})
        finsi
      finsi
    suivant
    retourner entrees
  finsi
  pour chaque x dans liste_axes
    pour chaque a dans x.artistes
      locale l = MPL_LABEL(a)
      si l <> nul
        inserer(entrees, {h = a, l = l})
      finsi
    suivant
  suivant
retourner entrees

fonction MPL_ARTISTE_DE(h)
  && conteneur (barres, errorbar, stem…) -> artiste représentatif
  si h = nul
    retourner nul
  finsi
  si h.patches <> nul et #h.patches > 0
    locale p = h.patches[1]
    si p.label = nul
      p.label = h.label
    finsi
    retourner p
  finsi
  si h.ligne <> nul
    retourner h.ligne
  finsi
  si h.markerline <> nul
    retourner h.markerline
  finsi
  si type(h) = "table" et #h > 0 et h.genre = nul
    retourner h[1]
  finsi
retourner h

fonction MPL_TAILLE_LEGENDE(fig, ax, lg)
  locale o = lg.o
  locale fs = MPL_TAILLE_POLICE(OPT(o, "fontsize", "prop") ou MPL.rc["legend.fontsize"])
  locale entrees = MPL_ENTREES_LEGENDE(fig, ax, lg)
  locale ncol = OPT(o, "ncol", "ncols") ou 1
  locale hl = MPL_NUM(OPT(o, "handlelength") ou MPL.rc["legend.handlelength"]) * fs
  locale htp = MPL_NUM(MPL.rc["legend.handletextpad"]) * fs
  locale bp = MPL_NUM(OPT(o, "borderpad") ou MPL.rc["legend.borderpad"]) * fs
  locale ls = MPL_NUM(OPT(o, "labelspacing") ou MPL.rc["legend.labelspacing"]) * fs
  locale cs = MPL_NUM(OPT(o, "columnspacing") ou MPL.rc["legend.columnspacing"]) * fs
  locale nl = plafond(#entrees / ncol)
  locale largeurs = {}
  pour c = 1 a ncol
    inserer(largeurs, 0)
  suivant
  pour i = 1 a #entrees
    locale c = plancher((i - 1) / nl) + 1
    largeurs[c] = max(largeurs[c], MPL_TAILLE_TEXTE(entrees[i].l, fs).l)
  suivant
  locale l = 2 * bp
  pour c = 1 a ncol
    l = l + hl + htp + largeurs[c]
    si c < ncol
      l = l + cs
    finsi
  suivant
  locale hligne = fs * 1.05
  locale h = 2 * bp + nl * hligne + max(0, nl - 1) * ls
  locale titre = OPT(o, "title")
  locale tt = nul
  si titre <> nul
    tt = MPL_TAILLE_TEXTE(titre, MPL_TAILLE_POLICE(OPT(o, "title_fontsize") ou MPL.rc["legend.title_fontsize"] ou fs))
    h = h + tt.h + ls * 0.5
    l = max(l, tt.l + 2 * bp)
  finsi
retourner {l = l, h = h, entrees = entrees, fs = fs, ncol = ncol, nl = nl, hl = hl, htp = htp, bp = bp, ls = ls, cs = cs, ;
           largeurs = largeurs, hligne = hligne, tt = tt}

fonction MPL_LOC_CODE(loc)
  si type(loc) = "nombre"
    locale noms = {"best", "upper right", "upper left", "lower left", "lower right", "right", "center left", "center right", "lower center", "upper center", "center"}
    retourner noms[loc + 1]
  finsi
retourner minuscule(loc ou "best")

procedure MPL_DESSINER_LEGENDE(parts, fig, ax, lg)
  locale o = lg.o
  locale t = MPL_TAILLE_LEGENDE(fig, ax, lg)
  si #t.entrees = 0
    retourner
  finsi
  locale fs = t.fs
  locale loc = MPL_LOC_CODE(OPT(o, "loc") ou MPL.rc["legend.loc"])
  locale pad = MPL_NUM(OPT(o, "borderaxespad") ou MPL.rc["legend.borderaxespad"]) * fs
  && cadre de référence : les axes, ou la figure
  locale cadre = nul
  si ax <> nul
    cadre = ax.box
  sinon
    cadre = {x = 0, y = 0, w = fig.wpt, h = fig.hpt}
    si contient(loc, "outside")
      locale m = fig.marges
      loc = remplacertexte(loc, "outside ", "")
      && hors des axes : dans la marge
      si contient(loc, "right") et non contient(loc, "upper") et non contient(loc, "lower")
        cadre = {x = fig.wpt - m.R, y = m.T, w = m.R, h = fig.hpt - m.T - m.B}
        loc = "center left"
      sinonsi contient(loc, "upper") ou contient(loc, "top")
        cadre = {x = m.L, y = 0, w = fig.wpt - m.L - m.R, h = m.T}
        loc = "center"
      sinonsi contient(loc, "lower")
        cadre = {x = m.L, y = fig.hpt - m.B, w = fig.wpt - m.L - m.R, h = m.B}
        loc = "center"
      finsi
    finsi
  finsi
  locale bb = OPT(o, "bbox_to_anchor")
  locale x = 0, y = 0
  si bb <> nul
    && ancre : coin de la légende indiqué par loc placé au point (en fraction du cadre)
    locale ax0 = cadre.x + bb[1] * cadre.w, ay0 = cadre.y + cadre.h - bb[2] * cadre.h
    si #bb >= 4
      && boîte : la légende est placée dans la boîte
      cadre = {x = ax0, y = ay0 - bb[4] * cadre.h, w = bb[3] * cadre.w, h = bb[4] * cadre.h}
      locale pos = MPL_POSITION_LEGENDE(cadre, t, sisinon(loc = "best", "upper right", loc), 0)
      x = pos[1]
      y = pos[2]
    sinon
      si loc = "best"
        loc = "upper right"
      finsi
      x = ax0
      y = ay0
      si contient(loc, "right")
        x = ax0 - t.l
      sinonsi contient(loc, "center") et non contient(loc, "left")
        x = ax0 - t.l / 2
      finsi
      si contient(loc, "lower")
        y = ay0 - t.h
      sinonsi contient(loc, "center") et non contient(loc, "upper") ou loc = "right"
        y = ay0 - t.h / 2
      finsi
    finsi
  sinon
    si loc = "best"
      loc = MPL_MEILLEURE_PLACE(ax, cadre, t, pad)
    finsi
    locale pos = MPL_POSITION_LEGENDE(cadre, t, loc, pad)
    x = pos[1]
    y = pos[2]
  finsi
  && cadre
  locale fond = OPT(o, "facecolor") ou MPL.rc["legend.facecolor"]
  si fond = "inherit"
    fond = sisinon(ax <> nul, ax.facecolor ou MPL.rc["axes.facecolor"], fig.facecolor)
  finsi
  locale bord = OPT(o, "edgecolor") ou MPL.rc["legend.edgecolor"]
  si bord = "inherit"
    bord = MPL.rc["axes.edgecolor"]
  finsi
  locale cadre_on = OPT(o, "frameon")
  si cadre_on = nul
    cadre_on = MPL_VRAI(MPL.rc["legend.frameon"])
  finsi
  locale alpha = OPT(o, "framealpha") ou MPL_NUM(MPL.rc["legend.framealpha"])
  locale rx = sisinon(OPT(o, "fancybox") = faux ou non MPL_VRAI(MPL.rc["legend.fancybox"]), 0, 0.2 * fs)
  si cadre_on
    si OPT(o, "shadow") = vrai
      inserer(parts, '<rect x="' + MPL_N(x + 2) + '" y="' + MPL_N(y + 2) + '" width="' + MPL_N(t.l) + '" height="' + MPL_N(t.h) + '" rx="' + MPL_N(rx) + '" fill="#000000" fill-opacity="0.3"/>')
    finsi
    inserer(parts, '<rect x="' + MPL_N(x) + '" y="' + MPL_N(y) + '" width="' + MPL_N(t.l) + '" height="' + MPL_N(t.h) + '" rx="' + MPL_N(rx) + '"' + ;
                   MPL_REMPLI(fond, alpha) + MPL_TRAIT(bord, 0.8, "-", alpha) + '/>')
  finsi
  locale yy = y + t.bp
  si t.tt <> nul
    MPL_SVG_TEXTE(parts, x + t.l / 2, yy, OPT(o, "title"), {taille = MPL_TAILLE_POLICE(OPT(o, "title_fontsize") ou fs), ha = "center", va = "top", ;
                                                         couleur = MPL.rc["text.color"]})
    yy = yy + t.tt.h + t.ls * 0.5
  finsi
  locale couleur_texte = OPT(o, "labelcolor") ou MPL.rc["text.color"]
  locale xc = x + t.bp
  pour c = 1 a t.ncol
    pour r = 1 a t.nl
      locale i = (c - 1) * t.nl + r
      si i <= #t.entrees
        locale e = t.entrees[i]
        locale cy = yy + (r - 1) * (t.hligne + t.ls) + t.hligne / 2
        MPL_POIGNEE(parts, e.h, xc, cy, t.hl, fs)
        locale ct = couleur_texte
        si ct = "linecolor"
          ct = ART_GET_COLOR(e.h)
        finsi
        MPL_SVG_TEXTE(parts, xc + t.hl + t.htp, cy, e.l, {taille = fs, ha = "left", va = "center", couleur = ct})
      finsi
    suivant
    xc = xc + t.hl + t.htp + t.largeurs[c] + t.cs
  suivant
retourner

fonction MPL_POSITION_LEGENDE(cadre, t, loc, pad)
  locale x = cadre.x + cadre.w - pad - t.l
  locale y = cadre.y + pad
  si contient(loc, "left")
    x = cadre.x + pad
  sinonsi loc = "center" ou loc = "upper center" ou loc = "lower center"
    x = cadre.x + (cadre.w - t.l) / 2
  finsi
  si contient(loc, "lower")
    y = cadre.y + cadre.h - pad - t.h
  sinonsi loc = "center" ou loc = "center left" ou loc = "center right" ou loc = "right"
    y = cadre.y + (cadre.h - t.h) / 2
  finsi
retourner {x, y}

fonction MPL_MEILLEURE_PLACE(ax, cadre, t, pad)
  && place qui recouvre le moins de points (comme loc = "best")
  si ax = nul
    retourner "upper right"
  finsi
  locale pts = {}
  pour chaque a dans ax.artistes
    si a.visible <> faux
      si a.genre = "ligne"
        locale n = min(#a.x, #a.y)
        locale pas_ = max(1, plancher(n / 300))
        pour i = 1 a n pas pas_
          si non MPL_EST_NAN(a.x[i]) et non MPL_EST_NAN(a.y[i])
            inserer(pts, MPL_PT(ax, a.x[i], a.y[i]))
          finsi
        suivant
      sinonsi a.genre = "nuage"
        locale n = min(#a.x, #a.y)
        pour i = 1 a n pas max(1, plancher(n / 300))
          inserer(pts, MPL_PT(ax, a.x[i], a.y[i]))
        suivant
      sinonsi a.genre = "poly"
        pour chaque p dans a.pts
          inserer(pts, MPL_PT(ax, p[1], p[2]))
        suivant
        si #a.pts = 4
          && barres : centre aussi
          inserer(pts, MPL_PT(ax, (a.pts[1][1] + a.pts[3][1]) / 2, (a.pts[1][2] + a.pts[3][2]) / 2))
        finsi
      finsi
    finsi
  suivant
  locale meilleur = "upper right", score = nul
  pour chaque loc dans {"upper right", "upper left", "lower left", "lower right", "center right", "center left", "lower center", "upper center", "center"}
    locale p = MPL_POSITION_LEGENDE(cadre, t, loc, pad)
    locale n = 0
    pour chaque q dans pts
      si q <> nul et q[1] >= p[1] et q[1] <= p[1] + t.l et q[2] >= p[2] et q[2] <= p[2] + t.h
        n += 1
      finsi
    suivant
    si score = nul ou n < score
      score = n
      meilleur = loc
    finsi
  suivant
retourner meilleur

procedure MPL_POIGNEE(parts, a, x, cy, hl, fs)
  && symbole de la légende
  si a = nul
    retourner
  finsi
  locale g = a.genre
  si g = "ligne3d"
    g = "ligne"
  sinonsi g = "nuage3d"
    g = "nuage"
  finsi
  si g = "ligne" ou a.handle = "ligne" ou g = "axligne" ou g = "droite"
    locale st = a.st
    si st = nul
      st = {couleur = a.ec ou a.couleur ou a.fc, lw = a.lw ou 1.5, ls = a.ls ou "-", marker = nul}
    finsi
    si st.ls <> "none"
      inserer(parts, '<path d="M' + MPL_N(x) + ' ' + MPL_N(cy) + 'H' + MPL_N(x + hl) + '" fill="none"' + MPL_TRAIT(st.couleur, st.lw, st.ls, a.alpha, st.dashes, "butt") + '/>')
    finsi
    si a.handle = "erreur" et a.erreurs <> nul
      locale e = a.erreurs
      inserer(parts, '<path d="M' + MPL_N(x + hl / 2) + ' ' + MPL_N(cy - fs * 0.45) + 'V' + MPL_N(cy + fs * 0.45) + '" fill="none"' + MPL_TRAIT(e.couleur, e.lw, "-", e.alpha) + '/>')
    finsi
    si st.marker <> nul
      locale rempli = MPL_MARQUEUR_REMPLI(st.marker)
      locale mfc = st.mfc ou st.couleur
      si st.fillstyle = "none"
        mfc = "none"
      finsi
      inserer(parts, MPL_MARQUEUR(st.marker, x + hl / 2, cy, st.ms, sisinon(rempli, MPL_REMPLI(mfc, a.alpha), ' fill="none"'), ;
                                  MPL_TRAIT(st.mec ou st.couleur, st.mew, "-", a.alpha, nul, "butt")))
    finsi
    retourner
  finsi
  si g = "segments" et a.handle = "erreur"
    inserer(parts, '<path d="M' + MPL_N(x + hl / 2) + ' ' + MPL_N(cy - fs * 0.45) + 'V' + MPL_N(cy + fs * 0.45) + '" fill="none"' + MPL_TRAIT(a.couleur, a.lw, "-", a.alpha) + '/>')
    retourner
  finsi
  si g = "segments"
    locale c = a.couleur
    si type(c) = "table"
      c = c[1]
    finsi
    inserer(parts, '<path d="M' + MPL_N(x) + ' ' + MPL_N(cy) + 'H' + MPL_N(x + hl) + '" fill="none"' + MPL_TRAIT(c, a.lw, a.ls ou "-", a.alpha) + '/>')
    retourner
  finsi
  si g = "nuage"
    locale c = a.c
    si a.valeurs <> nul
      c = MPL_CARTE_HEX(a.cmap, 0.5)
    sinonsi type(c) = "table" et #c > 0 et type(c[1]) <> "nombre"
      c = c[1]
    finsi
    locale s = sisinon(type(a.s) = "table", NP_MEAN(a.s), a.s)
    locale ec = a.ec
    si ec = nul ou ec = "face"
      ec = c
    finsi
    si MPL_MARQUEUR_REMPLI(a.marker)
      inserer(parts, MPL_MARQUEUR(a.marker, x + hl / 2, cy, min(fs * 1.2, racine(s)), MPL_REMPLI(c, a.alpha), MPL_TRAIT(ec, sisinon(type(a.lw) = "nombre", a.lw, 0), "-", a.alpha)))
    sinon
      inserer(parts, MPL_MARQUEUR(a.marker, x + hl / 2, cy, min(fs * 1.2, racine(s)), ' fill="none"', MPL_TRAIT(c, 1.5, "-", a.alpha)))
    finsi
    retourner
  finsi
  si g = "contourf" ou g = "cellules"
    retourner
  finsi
  && pièce rectangulaire (barres, aires, secteurs…)
  locale fc = a.fc ou a.couleur
  locale ec = a.ec
  si ec = "face"
    ec = fc
  finsi
  inserer(parts, '<rect x="' + MPL_N(x) + '" y="' + MPL_N(cy - 0.35 * fs) + '" width="' + MPL_N(hl) + '" height="' + MPL_N(0.7 * fs) + '"' + ;
                 MPL_REMPLI(fc, a.alpha) + MPL_TRAIT(ec, sisinon(ec = nul, 0, a.lw ou 1), a.ls ou "-", a.alpha) + '/>')
  si a.hatch <> nul
    MPL_HACHURES(parts, {{x, cy - 0.35 * fs}, {x + hl, cy - 0.35 * fs}, {x + hl, cy + 0.35 * fs}, {x, cy + 0.35 * fs}}, a.hatch, ec ou "black", 1)
  finsi
retourner

&& ---------------------------------------------------------------- tableau (ax.table)

procedure MPL_DESSINER_TABLEAU(parts, ax, t)
  locale b = ax.box
  locale fs = MPL_TAILLE_POLICE(OPT(t.o, "fontsize")) * 0.9
  locale cel = t.cellules
  locale nl = #cel
  locale nc = sisinon(nl > 0, #cel[1], #(t.col_lbl ou {}))
  locale avec_col = t.col_lbl <> nul
  locale avec_lig = t.lignes_lbl <> nul
  locale hl = fs * 1.6
  locale lgl = 0
  si avec_lig
    pour chaque l dans t.lignes_lbl
      lgl = max(lgl, MPL_TAILLE_TEXTE(l, fs).l + fs)
    suivant
  finsi
  locale lc = b.w / max(1, nc)
  locale ntot = nl + sisinon(avec_col, 1, 0)
  locale y0 = b.y + b.h + 2.5 * fs
  si t.loc = "top"
    y0 = b.y - ntot * hl - 2.5 * fs
  sinonsi t.loc = "center"
    y0 = b.y + (b.h - ntot * hl) / 2
  finsi
  locale x0 = b.x
  locale y = y0
  si avec_col
    pour j = 1 a nc
      locale cc = sisinon(t.coul_cols <> nul, t.coul_cols[j], "white")
      inserer(parts, '<rect x="' + MPL_N(x0 + (j - 1) * lc) + '" y="' + MPL_N(y) + '" width="' + MPL_N(lc) + '" height="' + MPL_N(hl) + '"' + MPL_REMPLI(cc) + MPL_TRAIT("black", 0.8, "-") + '/>')
      MPL_SVG_TEXTE(parts, x0 + (j - 0.5) * lc, y + hl / 2, t.col_lbl[j], {taille = fs, ha = "center", va = "center"})
    suivant
    y = y + hl
  finsi
  pour i = 1 a nl
    si avec_lig
      locale cr = sisinon(t.coul_lignes <> nul, t.coul_lignes[i], "white")
      inserer(parts, '<rect x="' + MPL_N(x0 - lgl) + '" y="' + MPL_N(y) + '" width="' + MPL_N(lgl) + '" height="' + MPL_N(hl) + '"' + MPL_REMPLI(cr) + MPL_TRAIT("black", 0.8, "-") + '/>')
      MPL_SVG_TEXTE(parts, x0 - lgl / 2, y + hl / 2, t.lignes_lbl[i], {taille = fs, ha = "center", va = "center"})
    finsi
    pour j = 1 a nc
      locale cc = "white"
      si t.couleurs <> nul
        cc = t.couleurs[i][j]
      finsi
      inserer(parts, '<rect x="' + MPL_N(x0 + (j - 1) * lc) + '" y="' + MPL_N(y) + '" width="' + MPL_N(lc) + '" height="' + MPL_N(hl) + '"' + MPL_REMPLI(cc) + MPL_TRAIT("black", 0.8, "-") + '/>')
      MPL_SVG_TEXTE(parts, x0 + j * lc - fs * 0.4, y + hl / 2, chaine(cel[i][j]), {taille = fs, ha = "right", va = "center"})
    suivant
    y = y + hl
  suivant
retourner

&& ---------------------------------------------------------------- textes de la figure

procedure MPL_DESSINER_FIGURE_TEXTES(parts, fig)
  locale W = fig.wpt, H = fig.hpt
  locale fs = MPL_NUM(MPL.rc["font.size"])
  si fig.suptitre <> nul
    locale o = fig.suptitre.o
    locale ts = MPL_TAILLE_POLICE(OPT(o, "fontsize", "size") ou MPL.rc["figure.titlesize"])
    locale y = (1 - (OPT(o, "y") ou 0.98)) * H
    locale x = (OPT(o, "x") ou 0.5) * W
    MPL_SVG_TEXTE(parts, x, y, fig.suptitre.texte, {taille = ts, ha = OPT(o, "ha") ou "center", va = "top", ;
                  gras = (OPT(o, "fontweight", "weight") ou MPL.rc["figure.titleweight"]) = "bold", couleur = OPT(o, "color") ou MPL.rc["text.color"]})
  finsi
  si fig.supx <> nul
    MPL_SVG_TEXTE(parts, W / 2, H - 0.02 * H, fig.supx.texte, {taille = MPL_TAILLE_POLICE(OPT(fig.supx.o, "fontsize") ou MPL.rc["figure.labelsize"]), ;
                  ha = "center", va = "bottom", couleur = MPL.rc["text.color"]})
  finsi
  si fig.supy <> nul
    MPL_SVG_TEXTE(parts, 0.02 * W, H / 2, fig.supy.texte, {taille = MPL_TAILLE_POLICE(OPT(fig.supy.o, "fontsize") ou MPL.rc["figure.labelsize"]), ;
                  ha = "center", va = "top", rot = 90, couleur = MPL.rc["text.color"]})
  finsi
  pour chaque a dans fig.artistes
    si a.genre = "texte"
      locale t = MPL_OPTS_TEXTE(a.o, nul)
      MPL_SVG_TEXTE(parts, a.x * W, H - a.y * H, a.texte, t)
    finsi
  suivant
  pour chaque lg dans fig.legendes
    MPL_DESSINER_LEGENDE(parts, fig, nul, lg)
  suivant
retourner
