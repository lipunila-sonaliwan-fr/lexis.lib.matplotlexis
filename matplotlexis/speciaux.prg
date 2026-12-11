&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : axes polaires et axes 3D (mplot3d : plot, scatter, plot_surface,
&& plot_wireframe, bar3d, text3D, view_init).

&& ---------------------------------------------------------------- polaire

procedure MPL_PREPARER_POLAIRE(ax)
  locale b = ax.box
  locale r1 = nul
  pour chaque a dans ax.artistes
    si a.visible <> faux et a.lim <> nul et a.lim.y1 <> nul
      si r1 = nul ou a.lim.y1 > r1
        r1 = a.lim.y1
      finsi
    finsi
  suivant
  r1 = r1 ou 1
  locale r0 = 0
  si ax.rlim <> nul
    r0 = ax.rlim[1] ou 0
    si ax.rlim[2] <> nul
      r1 = ax.rlim[2]
    finsi
  sinonsi ax.ylim <> nul
    r0 = ax.ylim[1] ou 0
    r1 = ax.ylim[2] ou r1
  sinon
    && marge haute, sur une valeur ronde si elle est proche
    locale t = MPL_GRADUATIONS_NETTES(0, r1, 5, vrai)
    locale haut = t[#t]
    si haut <= r1 * 1.12
      r1 = haut
    sinon
      r1 = r1 * 1.05
    finsi
  finsi
  ax.pol = {cx = b.x + b.w / 2, cy = b.y + b.h / 2, R = min(b.w, b.h) / 2, r0 = r0, r1 = r1}
retourner

fonction MPL_POLAIRE_PT(ax, theta, r)
  locale p = ax.pol
  si p = nul
    MPL_PREPARER_POLAIRE(ax)
    p = ax.pol
  finsi
  locale a = ax.theta0 * pi() / 180 + ax.theta_dir * theta
  locale rr = (r - p.r0) / (p.r1 - p.r0) * p.R
  si rr < 0
    rr = 0
  finsi
retourner {p.cx + rr * cos(a), p.cy - rr * sin(a)}

procedure MPL_DESSINER_POLAIRE(parts, ax)
  MPL_PREPARER_POLAIRE(ax)
  locale p = ax.pol
  locale fs = MPL_NUM(MPL.rc["font.size"])
  locale ts = MPL_TAILLE_POLICE(MPL.rc["xtick.labelsize"])
  locale fc = ax.facecolor ou MPL.rc["axes.facecolor"]
  inserer(parts, '<circle cx="' + MPL_N(p.cx) + '" cy="' + MPL_N(p.cy) + '" r="' + MPL_N(p.R) + '"' + MPL_REMPLI(fc) + '/>')
  locale gc = MPL.rc["grid.color"]
  locale glw = MPL_NUM(MPL.rc["grid.linewidth"])
  locale gls = MPL_LS(MPL.rc["grid.linestyle"])
  locale grille = ax.grille.x = nul ou ax.grille.x.visible
  && cercles des rayons
  locale rt = ax.rticks ou MPL_GRADUATIONS_NETTES(p.r0, p.r1, 4, faux)
  si grille et ax.axe_visible
    pour chaque r dans rt
      si r > p.r0 et r < p.r1 * 0.9999
        locale rr = (r - p.r0) / (p.r1 - p.r0) * p.R
        inserer(parts, '<circle cx="' + MPL_N(p.cx) + '" cy="' + MPL_N(p.cy) + '" r="' + MPL_N(rr) + '" fill="none"' + MPL_TRAIT(gc, glw, gls, nul, nul, "butt") + '/>')
      finsi
    suivant
  finsi
  && rayons des angles
  locale angles = {0, 45, 90, 135, 180, 225, 270, 315}
  locale noms = nul
  si ax.thetagrids <> nul
    angles = ax.thetagrids.angles
    noms = ax.thetagrids.labels
  finsi
  si grille et ax.axe_visible
    pour chaque a dans angles
      locale q = MPL_POLAIRE_PT(ax, a * pi() / 180, p.r1)
      inserer(parts, '<path d="M' + MPL_N(p.cx) + ' ' + MPL_N(p.cy) + 'L' + MPL_N(q[1]) + ' ' + MPL_N(q[2]) + '" fill="none"' + MPL_TRAIT(gc, glw, gls, nul, nul, "butt") + '/>')
    suivant
  finsi
  && artistes
  locale liste = {}
  locale k = 0
  pour chaque a dans ax.artistes
    k += 1
    si a.visible <> faux
      inserer(liste, {a = a, z = a.zo ou 2, k = k})
    finsi
  suivant
  trier(liste, @MPL_CMP_Z)
  pour chaque e dans liste
    si e.a.genre = "poly"
      MPL_DESSINER_POLY_POLAIRE(parts, ax, e.a)
    sinon
      MPL_DESSINER_ARTISTE(parts, ax, e.a)
    finsi
  suivant
  && bord et étiquettes
  si ax.axe_visible
    inserer(parts, '<circle cx="' + MPL_N(p.cx) + '" cy="' + MPL_N(p.cy) + '" r="' + MPL_N(p.R) + '" fill="none"' + MPL_TRAIT(MPL.rc["axes.edgecolor"], MPL_NUM(MPL.rc["axes.linewidth"]), "-") + '/>')
    pour i = 1 a #angles
      locale a = angles[i]
      locale ang = ax.theta0 * pi() / 180 + ax.theta_dir * a * pi() / 180
      locale x = p.cx + (p.R + 0.9 * ts) * cos(ang), y = p.cy - (p.R + 0.9 * ts) * sin(ang)
      locale lbl = sisinon(noms <> nul, noms[i], chaine(arrondi(a)) + "°")
      locale ha = sisinon(cos(ang) > 0.3, "left", sisinon(cos(ang) < -0.3, "right", "center"))
      MPL_SVG_TEXTE(parts, x, y, lbl, {taille = ts, ha = ha, va = "center", couleur = MPL.rc["xtick.color"]})
    suivant
    locale ra = (ax.theta0 + ax.theta_dir * ax.rlabel_pos) * pi() / 180
    pour chaque r dans rt
      si r > p.r0 et r <= p.r1 * 1.0001
        locale rr = (r - p.r0) / (p.r1 - p.r0) * p.R
        MPL_SVG_TEXTE(parts, p.cx + rr * cos(ra), p.cy - rr * sin(ra), MPL_MOINS(MPL_GENERAL(r)), {taille = ts, ha = "left", va = "bottom", ;
                      couleur = MPL.rc["ytick.color"]})
      finsi
    suivant
  finsi
  MPL_DESSINER_TITRES(parts, ax)
  si ax.legende <> nul
    MPL_DESSINER_LEGENDE(parts, ax.fig, ax, ax.legende)
  finsi
retourner

procedure MPL_DESSINER_POLY_POLAIRE(parts, ax, a)
  && côtés densifiés : les bords à rayon constant deviennent des arcs
  locale pts = {}
  locale n = #a.pts
  locale fin = sisinon(a.ferme, n, n - 1)
  pour i = 1 a n
    locale p = a.pts[i]
    inserer(pts, MPL_POLAIRE_PT(ax, p[1], p[2]))
    si i <= fin
      locale q = a.pts[mod(i, n) + 1]
      locale da = q[1] - p[1]
      si i = n
        && côté de fermeture : le plus court chemin angulaire (pas de tour complet)
        tantque da > pi()
          da = da - 2 * pi()
        fintantque
        tantque da < -pi()
          da = da + 2 * pi()
        fintantque
      finsi
      locale k = min(90, plancher(abs(da) / 0.04))
      pour j = 1 a k - 1
        locale t = j / k
        inserer(pts, MPL_POLAIRE_PT(ax, p[1] + da * t, p[2] + (q[2] - p[2]) * t))
      suivant
    finsi
  suivant
  locale ec = a.ec
  si ec = "face"
    ec = a.fc
  finsi
  locale lw = a.lw
  si lw = nul
    lw = sisinon(ec = nul, 0, 1)
  finsi
  si a.ferme
    inserer(parts, '<path d="' + MPL_D_POINTS(pts, vrai) + '"' + MPL_REMPLI(a.fc, a.alpha) + MPL_TRAIT(ec, lw, a.ls ou "-", a.alpha) + '/>')
  sinon
    inserer(parts, '<path d="' + MPL_D_POINTS(pts, faux) + '" fill="none"' + MPL_TRAIT(ec ou a.fc, lw, a.ls ou "-", a.alpha) + '/>')
  finsi
retourner

&& ---------------------------------------------------------------- 3D : artistes

fonction MPL_LIM3(x, y, z)
  locale l = {x0 = nul}
  pour i = 1 a min(#x, #y, #z)
    si non MPL_EST_NAN(x[i]) et non MPL_EST_NAN(y[i]) et non MPL_EST_NAN(z[i])
      si l.x0 = nul
        l = {x0 = x[i], x1 = x[i], y0 = y[i], y1 = y[i], z0 = z[i], z1 = z[i]}
      sinon
        l.x0 = min(l.x0, x[i])
        l.x1 = max(l.x1, x[i])
        l.y0 = min(l.y0, y[i])
        l.y1 = max(l.y1, y[i])
        l.z0 = min(l.z0, z[i])
        l.z1 = max(l.z1, z[i])
      finsi
    finsi
  suivant
retourner l

fonction AX_PLOT3D(ax, x, y, z, fmt, o)
  si MPL_EST_OPTIONS(fmt)
    o = fmt
    fmt = nul
  finsi
  si type(z) <> "table"
    z = NP_FULL(#x, z ou 0)
  finsi
  locale a = MPL_ARTISTE(ax, "ligne3d", 2, o)
  a.x = x
  a.y = y
  a.z = z
  a.st = MPL_STYLE_LIGNE(ax, o, fmt)
  a.lim3 = MPL_LIM3(x, y, z)
  a.lim = {x0 = nul}
retourner a

fonction AX_SCATTER3D(ax, x, y, z, o)
  si type(z) <> "table"
    z = NP_FULL(#x, z ou 0)
  finsi
  locale a = MPL_ARTISTE(ax, "nuage3d", 1, o)
  a.x = x
  a.y = y
  a.z = z
  a.s = OPT(o, "s") ou MPL_NUM(MPL.rc["lines.markersize"]) ^ 2
  a.marker = OPT(o, "marker") ou "o"
  a.ec = OPT(o, "edgecolors", "edgecolor", "ec")
  a.ombre = OPT(o, "depthshade") <> faux
  locale c = OPT(o, "c", "color")
  si c = nul
    a.c = MPL_COULEUR_SUIVANTE(ax)
  sinonsi type(c) = "table" et #c > 0 et type(c[1]) = "nombre" et #c = #x
    a.valeurs = c
    MPL_MAPPABLE(ax, a, c, o)
  sinon
    a.c = c
  finsi
  a.lim3 = MPL_LIM3(x, y, z)
  a.lim = {x0 = nul}
retourner a

fonction AX_PLOT_SURFACE(ax, X, Y, Z, o)
  && plot_surface(X, Y, Z, {cmap, color, edgecolor, linewidth, alpha, rstride, cstride, shade, vmin, vmax})
  locale a = MPL_ARTISTE(ax, "surface", 1, o)
  a.gx = X
  a.gy = Y
  a.gz = Z
  a.rs = OPT(o, "rstride") ou max(1, plafond(#Z / 50))
  a.cs = OPT(o, "cstride") ou max(1, plafond(#Z[1] / 50))
  a.ec = OPT(o, "edgecolor", "edgecolors", "ec")
  a.lw = OPT(o, "linewidth", "lw")
  a.ombre = OPT(o, "shade")
  si OPT(o, "cmap") <> nul ou OPT(o, "facecolors") <> nul
    MPL_MAPPABLE(ax, a, Z, o)
    a.fcs = OPT(o, "facecolors")
  sinon
    a.c = OPT(o, "color") ou MPL_COULEUR_SUIVANTE(ax)
    si a.ombre = nul
      a.ombre = vrai
    finsi
  finsi
  a.lim3 = MPL_LIM3(NP_FLATTEN(X), NP_FLATTEN(Y), NP_FLATTEN(Z))
  a.lim = {x0 = nul}
retourner a

fonction AX_PLOT_WIREFRAME(ax, X, Y, Z, o)
  locale a = MPL_ARTISTE(ax, "fil3d", 2, o)
  a.gx = X
  a.gy = Y
  a.gz = Z
  a.rs = OPT(o, "rstride") ou 1
  a.cs = OPT(o, "cstride") ou 1
  a.c = OPT(o, "color", "colors") ou MPL_COULEUR_SUIVANTE(ax)
  a.lw = OPT(o, "linewidth", "lw") ou 1
  a.lim3 = MPL_LIM3(NP_FLATTEN(X), NP_FLATTEN(Y), NP_FLATTEN(Z))
  a.lim = {x0 = nul}
retourner a

fonction AX_BAR3D(ax, x, y, z, dx, dy, dz, o)
  && pavés : bar3d(x, y, z, dx, dy, dz, {color, shade = vrai, alpha, edgecolor})
  x = MPL_LISTE(x)
  locale n = #x
  locale a = MPL_ARTISTE(ax, "pave3d", 1, o)
  a.paves = {}
  locale couleurs = OPT(o, "color")
  locale cdef = nul
  si couleurs = nul
    cdef = MPL_COULEUR_SUIVANTE(ax)
  finsi
  locale xs = {}, ys = {}, zs = {}
  pour i = 1 a n
    locale vx = x[i], vy = MPL_LISTE(y)[min(i, #MPL_LISTE(y))], vz = MPL_LISTE(z)[min(i, #MPL_LISTE(z))]
    locale lx = MPL_LISTE(dx)[min(i, #MPL_LISTE(dx))], ly = MPL_LISTE(dy)[min(i, #MPL_LISTE(dy))], lz = MPL_LISTE(dz)[min(i, #MPL_LISTE(dz))]
    locale c = cdef
    si couleurs <> nul
      c = sisinon(type(couleurs) = "table" et #couleurs > 0 et type(couleurs[1]) <> "nombre", couleurs[mod(i - 1, #couleurs) + 1], couleurs)
    finsi
    inserer(a.paves, {x = vx, y = vy, z = vz, dx = lx, dy = ly, dz = lz, c = c})
    inserer(xs, vx)
    inserer(xs, vx + lx)
    inserer(ys, vy)
    inserer(ys, vy + ly)
    inserer(zs, vz)
    inserer(zs, vz + lz)
  suivant
  a.ec = OPT(o, "edgecolor", "ec")
  a.ombre = OPT(o, "shade") <> faux
  a.lim3 = MPL_LIM3(xs, ys, zs)
  a.lim = {x0 = nul}
retourner a

fonction AX_TEXT3D(ax, x, y, z, s, o)
  locale a = MPL_ARTISTE(ax, "texte3d", 3, o)
  a.x = x
  a.y = y
  a.z = z
  a.texte = chaine(s)
  a.lim = {x0 = nul}
retourner a

fonction AX_CONTOUR3D(ax, X, Y, Z, niveaux, o)
  && lignes de niveau dans l'espace (à la hauteur de chaque niveau)
  si MPL_EST_OPTIONS(niveaux)
    o = niveaux
    niveaux = nul
  finsi
  locale niv = MPL_NIVEAUX(Z, niveaux ou OPT(o, "levels"), faux)
  locale a = MPL_ARTISTE(ax, "contour3d", 2, o)
  a.niveaux = {}
  pour chaque L dans niv
    inserer(a.niveaux, {v = L, segs = MPL_ISOLIGNES(X, Y, Z, L)})
  suivant
  MPL_MAPPABLE(ax, a, niv, o)
  a.lw = OPT(o, "linewidths", "linewidth") ou 1.5
  a.lim3 = MPL_LIM3(NP_FLATTEN(X), NP_FLATTEN(Y), NP_FLATTEN(Z))
  a.lim = {x0 = nul}
retourner a

&& ---------------------------------------------------------------- 3D : projection et rendu

procedure MPL_PREPARER_3D(ax)
  locale l = {x0 = nul}
  pour chaque a dans ax.artistes
    si a.lim3 <> nul et a.lim3.x0 <> nul et a.visible <> faux
      si l.x0 = nul
        l = copier(a.lim3)
      sinon
        l.x0 = min(l.x0, a.lim3.x0)
        l.x1 = max(l.x1, a.lim3.x1)
        l.y0 = min(l.y0, a.lim3.y0)
        l.y1 = max(l.y1, a.lim3.y1)
        l.z0 = min(l.z0, a.lim3.z0)
        l.z1 = max(l.z1, a.lim3.z1)
      finsi
    finsi
  suivant
  si l.x0 = nul
    l = {x0 = 0, x1 = 1, y0 = 0, y1 = 1, z0 = 0, z1 = 1}
  finsi
  && marges (matplotlib ajoute un peu d'espace) et limites explicites
  pour chaque k dans {"X", "Y", "Z"}
    locale a0 = l[k + "0"], a1 = l[k + "1"]
    si a0 = a1
      a0 = a0 - 0.5
      a1 = a1 + 0.5
    finsi
    locale m = (a1 - a0) * 0.02
    a0 = a0 - m
    a1 = a1 + m
    locale ex = sisinon(k = "X", ax.xlim, sisinon(k = "Y", ax.ylim, ax.zlim))
    si ex <> nul
      a0 = ex[1] ou a0
      a1 = ex[2] ou a1
    finsi
    l[k + "0"] = a0
    l[k + "1"] = a1
  suivant
  ax.l3 = l
  locale b = ax.box
  locale asp = ax.box_aspect3 ou {4, 4, 3}
  locale amax = max(asp[1], asp[2], asp[3])
  ax.asp3 = {asp[1] / amax, asp[2] / amax, asp[3] / amax}
  locale az = ax.azim * pi() / 180, el = ax.elev * pi() / 180
  ax.vue = {ux = -sin(az), uy = cos(az), uz = 0, ;
            vx = -cos(az) * sin(el), vy = -sin(az) * sin(el), vz = cos(el), ;
            wx = cos(az) * cos(el), wy = sin(az) * cos(el), wz = sin(el)}
  ax.c3 = {x = b.x + b.w / 2, y = b.y + b.h / 2, s = min(b.w, b.h) / 1.55}
retourner

fonction MPL_P3(ax, x, y, z)
  && {px, py, profondeur} d'un point de données
  locale l = ax.l3
  locale a = ax.asp3
  locale nx = ((x - l.x0) / (l.x1 - l.x0) - 0.5) * a[1]
  locale ny = ((y - l.y0) / (l.y1 - l.y0) - 0.5) * a[2]
  locale nz = ((z - l.z0) / (l.z1 - l.z0) - 0.5) * a[3]
retourner MPL_P3N(ax, nx, ny, nz)

fonction MPL_P3N(ax, nx, ny, nz)
  && point déjà normalisé (cube centré)
  locale v = ax.vue
  locale c = ax.c3
  locale sx = nx * v.ux + ny * v.uy + nz * v.uz
  locale sy = nx * v.vx + ny * v.vy + nz * v.vz
  locale d = nx * v.wx + ny * v.wy + nz * v.wz
retourner {c.x + c.s * sx, c.y - c.s * sy, d}

procedure MPL_DESSINER_3D(parts, ax)
  MPL_PREPARER_3D(ax)
  locale l = ax.l3, a = ax.asp3, v = ax.vue
  locale fs = MPL_NUM(MPL.rc["font.size"])
  locale ts = MPL_TAILLE_POLICE(MPL.rc["xtick.labelsize"])
  && demi-côtés normalisés
  locale hx = a[1] / 2, hy = a[2] / 2, hz = a[3] / 2
  && plans du fond : du côté opposé à l'observateur
  locale px_ = sisinon(v.wx > 0, -hx, hx)
  locale py_ = sisinon(v.wy > 0, -hy, hy)
  locale pz_ = sisinon(v.wz > 0, -hz, hz)
  locale panes = {{{px_, -hy, -hz}, {px_, hy, -hz}, {px_, hy, hz}, {px_, -hy, hz}}, ;
                  {{-hx, py_, -hz}, {hx, py_, -hz}, {hx, py_, hz}, {-hx, py_, hz}}, ;
                  {{-hx, -hy, pz_}, {hx, -hy, pz_}, {hx, hy, pz_}, {-hx, hy, pz_}}}
  locale coul_pane = {"#f2f2f2", "#e6e6e6", "#ececec"}
  si ax.axe_visible
    pour i = 1 a 3
      locale pts = {}
      pour chaque q dans panes[i]
        locale p = MPL_P3N(ax, q[1], q[2], q[3])
        inserer(pts, {p[1], p[2]})
      suivant
      inserer(parts, '<path d="' + MPL_D_POINTS(pts, vrai) + '" fill="' + coul_pane[i] + '" stroke="#d0d0d0" stroke-width="0.6"/>')
    suivant
  finsi
  && graduations des trois axes
  locale tk = {}
  tk.X = sisinon(ax.xticks <> nul, ax.xticks, MPL_GRADUATIONS_NETTES(l.x0, l.x1, 5, faux))
  tk.Y = sisinon(ax.yticks <> nul, ax.yticks, MPL_GRADUATIONS_NETTES(l.y0, l.y1, 5, faux))
  tk.Z = sisinon(ax.zticks <> nul, ax.zticks, MPL_GRADUATIONS_NETTES(l.z0, l.z1, 5, faux))
  locale grille = ax.grille.x = nul ou ax.grille.x.visible
  si ax.axe_visible et grille et MPL_VRAI(MPL.rc["axes3d.grid"])
    locale d = {}
    pour chaque t dans tk.X
      locale nx = ((t - l.x0) / (l.x1 - l.x0) - 0.5) * a[1]
      MPL_SEG3(ax, d, nx, py_, -hz, nx, py_, hz)
      MPL_SEG3(ax, d, nx, -hy, pz_, nx, hy, pz_)
    suivant
    pour chaque t dans tk.Y
      locale ny = ((t - l.y0) / (l.y1 - l.y0) - 0.5) * a[2]
      MPL_SEG3(ax, d, px_, ny, -hz, px_, ny, hz)
      MPL_SEG3(ax, d, -hx, ny, pz_, hx, ny, pz_)
    suivant
    pour chaque t dans tk.Z
      locale nz = ((t - l.z0) / (l.z1 - l.z0) - 0.5) * a[3]
      MPL_SEG3(ax, d, px_, -hy, nz, px_, hy, nz)
      MPL_SEG3(ax, d, -hx, py_, nz, hx, py_, nz)
    suivant
    inserer(parts, '<path d="' + joindre(d, "") + '" fill="none" stroke="#c8c8c8" stroke-width="0.6"/>')
  finsi
  && artistes : éléments triés par profondeur (peintre)
  locale elems = {}
  pour chaque art dans ax.artistes
    si art.visible <> faux
      MPL_ELEMENTS_3D(ax, art, elems)
    finsi
  suivant
  trier(elems, @MPL_CMP_PROF)
  pour chaque e dans elems
    inserer(parts, e.svg)
  suivant
  && axes, graduations et étiquettes
  si ax.axe_visible
    locale centre = MPL_P3N(ax, 0, 0, 0)
    && x : arête au bas, côté observateur en y ; y : arête au bas, côté observateur en x
    locale yx = -py_, xy = -px_
    locale zbas = pz_
    MPL_AXE_3D(parts, ax, "X", tk.X, {-hx, yx, zbas}, {hx, yx, zbas}, centre, ts, fs)
    MPL_AXE_3D(parts, ax, "Y", tk.Y, {xy, -hy, zbas}, {xy, hy, zbas}, centre, ts, fs)
    && z : arête verticale la plus à gauche à l'écran
    locale meilleur = nul, pxmin = nul
    pour chaque c dans {{-hx, -hy}, {hx, -hy}, {hx, hy}, {-hx, hy}}
      locale p = MPL_P3N(ax, c[1], c[2], 0)
      si (c[1] <> px_ ou c[2] <> py_) et (pxmin = nul ou p[1] < pxmin)
        pxmin = p[1]
        meilleur = c
      finsi
    suivant
    MPL_AXE_3D(parts, ax, "Z", tk.Z, {meilleur[1], meilleur[2], -hz}, {meilleur[1], meilleur[2], hz}, centre, ts, fs)
  finsi
  MPL_DESSINER_TITRES(parts, ax)
  si ax.legende <> nul
    MPL_DESSINER_LEGENDE(parts, ax.fig, ax, ax.legende)
  finsi
retourner

procedure MPL_SEG3(ax, d, x0, y0, z0, x1, y1, z1)
  locale p = MPL_P3N(ax, x0, y0, z0), q = MPL_P3N(ax, x1, y1, z1)
  inserer(d, "M" + MPL_N(p[1]) + " " + MPL_N(p[2]) + "L" + MPL_N(q[1]) + " " + MPL_N(q[2]))
retourner

procedure MPL_AXE_3D(parts, ax, A_, ticks, a0, a1, centre, ts, fs)
  locale l = ax.l3, asp = ax.asp3
  locale p0 = MPL_P3N(ax, a0[1], a0[2], a0[3]), p1 = MPL_P3N(ax, a1[1], a1[2], a1[3])
  inserer(parts, '<path d="M' + MPL_N(p0[1]) + ' ' + MPL_N(p0[2]) + 'L' + MPL_N(p1[1]) + ' ' + MPL_N(p1[2]) + '" fill="none"' + MPL_TRAIT("black", 0.8, "-") + '/>')
  && direction vers l'extérieur : du centre vers le milieu de l'arête
  locale mx = (p0[1] + p1[1]) / 2, my = (p0[2] + p1[2]) / 2
  locale ox = mx - centre[1], oy = my - centre[2]
  locale ol = racine(ox * ox + oy * oy)
  si ol = 0
    ol = 1
  finsi
  ox = ox / ol
  oy = oy / ol
  locale k = sisinon(A_ = "X", 1, sisinon(A_ = "Y", 2, 3))
  locale v0 = sisinon(A_ = "X", l.x0, sisinon(A_ = "Y", l.y0, l.z0))
  locale v1 = sisinon(A_ = "X", l.x1, sisinon(A_ = "Y", l.y1, l.z1))
  locale labels = MPL_FORMATER_TICKS(ticks, nul, "linear", ax, A_).labels
  locale d = {}
  pour i = 1 a #ticks
    locale t = ticks[i]
    si t >= v0 - 1e-9 et t <= v1 + 1e-9
      locale f = ((t - v0) / (v1 - v0) - 0.5) * asp[k]
      locale q = {a0[1], a0[2], a0[3]}
      q[k] = f
      locale p = MPL_P3N(ax, q[1], q[2], q[3])
      inserer(d, "M" + MPL_N(p[1]) + " " + MPL_N(p[2]) + "L" + MPL_N(p[1] + ox * 4) + " " + MPL_N(p[2] + oy * 4))
      MPL_SVG_TEXTE(parts, p[1] + ox * 1.4 * ts, p[2] + oy * 1.4 * ts, labels[i], {taille = ts, ha = "center", va = "center", couleur = MPL.rc["xtick.color"]})
    finsi
  suivant
  inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT("black", 0.8, "-") + '/>')
  locale lab = sisinon(A_ = "X", ax.xlabel, sisinon(A_ = "Y", ax.ylabel, ax.zlabel))
  si lab <> nul et lab.texte <> nul
    locale ls = MPL_TAILLE_POLICE(OPT(lab.o, "fontsize") ou MPL.rc["axes.labelsize"])
    locale rot = 0
    si A_ = "Z"
      rot = 90
    sinon
      rot = -atan(p1[2] - p0[2], p1[1] - p0[1]) * 180 / pi()
      si rot > 90
        rot = rot - 180
      finsi
      si rot < -90
        rot = rot + 180
      finsi
    finsi
    MPL_SVG_TEXTE(parts, mx + ox * 3.4 * ts, my + oy * 3.4 * ts, lab.texte, {taille = ls, ha = "center", va = "center", rot = rot, ;
                  couleur = MPL.rc["axes.labelcolor"]})
  finsi
retourner

fonction MPL_CMP_PROF(a, b)
  si a.d <> b.d
    retourner a.d < b.d
  finsi
retourner a.k < b.k

procedure MPL_ELEMENTS_3D(ax, art, elems)
  locale g = art.genre
  faire cas
  cas g = "ligne3d"
    locale st = art.st
    locale n = min(#art.x, #art.y, #art.z)
    locale prec = nul
    pour i = 1 a n
      locale p = MPL_P3(ax, art.x[i], art.y[i], art.z[i])
      si prec <> nul et st.ls <> "none"
        inserer(elems, {d = (p[3] + prec[3]) / 2 + 0.001, k = #elems, svg = '<path d="M' + MPL_N(prec[1]) + ' ' + MPL_N(prec[2]) + 'L' + MPL_N(p[1]) + ' ' + MPL_N(p[2]) + ;
                        '" fill="none"' + MPL_TRAIT(st.couleur, st.lw, st.ls, art.alpha, nul, "round") + '/>'})
      finsi
      si st.marker <> nul
        inserer(elems, {d = p[3] + 0.002, k = #elems, svg = MPL_MARQUEUR(st.marker, p[1], p[2], st.ms, MPL_REMPLI(st.mfc ou st.couleur, art.alpha), ;
                                                                          MPL_TRAIT(st.mec ou st.couleur, st.mew, "-", art.alpha))})
      finsi
      prec = p
    suivant
  cas g = "nuage3d"
    locale n = min(#art.x, #art.y, #art.z)
    locale dmin = nul, dmax = nul
    locale proj = {}
    pour i = 1 a n
      locale p = MPL_P3(ax, art.x[i], art.y[i], art.z[i])
      inserer(proj, p)
      dmin = sisinon(dmin = nul, p[3], min(dmin, p[3]))
      dmax = sisinon(dmax = nul, p[3], max(dmax, p[3]))
    suivant
    pour i = 1 a n
      locale p = proj[i]
      locale c = art.c
      si art.valeurs <> nul
        c = MPL_CARTE_HEX(art.cmap, MPL_NORME(art.norm, art.valeurs[i]))
      sinonsi type(c) = "table" et #c > 0 et type(c[1]) <> "nombre"
        c = c[mod(i - 1, #c) + 1]
      finsi
      locale al = art.alpha ou 1
      si art.ombre et dmax > dmin
        al = al * (0.3 + 0.7 * (p[3] - dmin) / (dmax - dmin))
      finsi
      locale s = sisinon(type(art.s) = "table", art.s[mod(i - 1, #art.s) + 1], art.s)
      inserer(elems, {d = p[3], k = #elems, svg = MPL_MARQUEUR(art.marker, p[1], p[2], racine(s), MPL_REMPLI(c, al), ;
                                                               MPL_TRAIT(art.ec ou c, sisinon(art.ec = nul, 0, 0.5), "-", al))})
    suivant
  cas g = "surface"
    locale X = art.gx, Y = art.gy, Z = art.gz
    locale nr = #Z, nc = #Z[1]
    locale lumiere = {-0.5, -0.5, 1}
    locale nl = racine(1.5)
    locale base = nul
    si art.c <> nul
      base = MPL_RGB(art.c)
    finsi
    locale i = 1
    tantque i < nr
      locale i2 = min(nr, i + art.rs)
      locale j = 1
      tantque j < nc
        locale j2 = min(nc, j + art.cs)
        locale coins = {{i, j}, {i, j2}, {i2, j2}, {i2, j}}
        locale pts = {}
        locale dsum = 0
        locale zsum = 0
        locale ok = vrai
        pour chaque c dans coins
          locale zv = Z[c[1]][c[2]]
          si MPL_EST_NAN(zv)
            ok = faux
          sinon
            locale p = MPL_P3(ax, X[c[1]][c[2]], Y[c[1]][c[2]], zv)
            inserer(pts, {p[1], p[2]})
            dsum += p[3]
            zsum += zv
          finsi
        suivant
        si ok
          locale coul = ""
          si art.cmap <> nul
            coul = MPL_CARTE_HEX(art.cmap, MPL_NORME(art.norm, zsum / 4))
          sinon
            && ombrage selon la normale
            locale ax_ = X[i][j2] - X[i][j], ay_ = Y[i][j2] - Y[i][j], az_ = Z[i][j2] - Z[i][j]
            locale bx_ = X[i2][j] - X[i][j], by_ = Y[i2][j] - Y[i][j], bz_ = Z[i2][j] - Z[i][j]
            && normalisation par l'étendue des axes (normale dans le cube affiché)
            locale l3 = ax.l3
            ax_ = ax_ / (l3.x1 - l3.x0)
            bx_ = bx_ / (l3.x1 - l3.x0)
            ay_ = ay_ / (l3.y1 - l3.y0)
            by_ = by_ / (l3.y1 - l3.y0)
            az_ = az_ / (l3.z1 - l3.z0) * 0.75
            bz_ = bz_ / (l3.z1 - l3.z0) * 0.75
            locale nx = ay_ * bz_ - az_ * by_, ny = az_ * bx_ - ax_ * bz_, nz = ax_ * by_ - ay_ * bx_
            locale nn = racine(nx * nx + ny * ny + nz * nz)
            locale f = 1
            si nn > 0 et art.ombre
              f = 0.55 + 0.45 * abs(nx * lumiere[1] + ny * lumiere[2] + nz * lumiere[3]) / (nn * nl)
            finsi
            coul = MPL_HEX({r = base.r * f, g = base.g * f, b = base.b * f})
          finsi
          locale trait = ' stroke="' + coul + '" stroke-width="0.3" stroke-linejoin="round"'
          si art.ec <> nul
            trait = MPL_TRAIT(art.ec, art.lw ou 0.5, "-", art.alpha)
          finsi
          inserer(elems, {d = dsum / 4, k = #elems, svg = '<path d="' + MPL_D_POINTS(pts, vrai) + '"' + MPL_REMPLI(coul, art.alpha) + ;
                                                       sisinon(art.alpha <> nul et art.ec = nul, '', trait) + '/>'})
        finsi
        j = j2
      fintantque
      i = i2
    fintantque
  cas g = "fil3d"
    locale X = art.gx, Y = art.gy, Z = art.gz
    locale nr = #Z, nc = #Z[1]
    pour i = 1 a nr pas art.rs
      pour j = 1 a nc - 1
        locale p = MPL_P3(ax, X[i][j], Y[i][j], Z[i][j]), q = MPL_P3(ax, X[i][j + 1], Y[i][j + 1], Z[i][j + 1])
        inserer(elems, {d = (p[3] + q[3]) / 2, k = #elems, svg = '<path d="M' + MPL_N(p[1]) + ' ' + MPL_N(p[2]) + 'L' + MPL_N(q[1]) + ' ' + MPL_N(q[2]) + ;
                        '" fill="none"' + MPL_TRAIT(art.c, art.lw, "-", art.alpha) + '/>'})
      suivant
    suivant
    pour j = 1 a nc pas art.cs
      pour i = 1 a nr - 1
        locale p = MPL_P3(ax, X[i][j], Y[i][j], Z[i][j]), q = MPL_P3(ax, X[i + 1][j], Y[i + 1][j], Z[i + 1][j])
        inserer(elems, {d = (p[3] + q[3]) / 2, k = #elems, svg = '<path d="M' + MPL_N(p[1]) + ' ' + MPL_N(p[2]) + 'L' + MPL_N(q[1]) + ' ' + MPL_N(q[2]) + ;
                        '" fill="none"' + MPL_TRAIT(art.c, art.lw, "-", art.alpha) + '/>'})
      suivant
    suivant
  cas g = "pave3d"
    pour chaque pv dans art.paves
      locale base = MPL_RGB(pv.c)
      locale x0 = pv.x, x1 = pv.x + pv.dx, y0 = pv.y, y1 = pv.y + pv.dy, z0 = pv.z, z1 = pv.z + pv.dz
      locale faces = {{{x0, y0, z0}, {x1, y0, z0}, {x1, y1, z0}, {x0, y1, z0}, {0, 0, -1}}, ;
                      {{x0, y0, z1}, {x1, y0, z1}, {x1, y1, z1}, {x0, y1, z1}, {0, 0, 1}}, ;
                      {{x0, y0, z0}, {x1, y0, z0}, {x1, y0, z1}, {x0, y0, z1}, {0, -1, 0}}, ;
                      {{x0, y1, z0}, {x1, y1, z0}, {x1, y1, z1}, {x0, y1, z1}, {0, 1, 0}}, ;
                      {{x0, y0, z0}, {x0, y1, z0}, {x0, y1, z1}, {x0, y0, z1}, {-1, 0, 0}}, ;
                      {{x1, y0, z0}, {x1, y1, z0}, {x1, y1, z1}, {x1, y0, z1}, {1, 0, 0}}}
      pour chaque f dans faces
        locale nrm = f[5]
        && face visible seulement si tournée vers l'observateur (pavé opaque)
        locale vis = nrm[1] * ax.vue.wx + nrm[2] * ax.vue.wy + nrm[3] * ax.vue.wz
        si vis > -1e-9 ou art.alpha <> nul
          locale pts = {}
          locale ds = 0
          pour q = 1 a 4
            locale p = MPL_P3(ax, f[q][1], f[q][2], f[q][3])
            inserer(pts, {p[1], p[2]})
            ds += p[3]
          suivant
          locale k = 1
          si art.ombre
            k = 0.6 + 0.4 * max(0, nrm[1] * -0.5 + nrm[2] * -0.5 + nrm[3] * 1) / racine(1.5) + 0.1
            k = min(1, k)
          finsi
          locale coul = MPL_HEX({r = base.r * k, g = base.g * k, b = base.b * k})
          inserer(elems, {d = ds / 4, k = #elems, svg = '<path d="' + MPL_D_POINTS(pts, vrai) + '"' + MPL_REMPLI(coul, art.alpha) + ;
                                                       MPL_TRAIT(art.ec ou coul, sisinon(art.ec = nul, 0.3, 0.6), "-", art.alpha) + '/>'})
        finsi
      suivant
    suivant
  cas g = "texte3d"
    locale p = MPL_P3(ax, art.x, art.y, art.z)
    locale ps = {}
    MPL_SVG_TEXTE(ps, p[1], p[2], art.texte, MPL_OPTS_TEXTE(art.o, nul))
    inserer(elems, {d = p[3] + 1, k = #elems, svg = joindre(ps, "")})
  cas g = "contour3d"
    pour chaque n dans art.niveaux
      locale coul = MPL_CARTE_HEX(art.cmap, MPL_NORME(art.norm, n.v))
      pour chaque s dans n.segs
        locale p = MPL_P3(ax, s[1], s[2], n.v), q = MPL_P3(ax, s[3], s[4], n.v)
        inserer(elems, {d = (p[3] + q[3]) / 2, k = #elems, svg = '<path d="M' + MPL_N(p[1]) + ' ' + MPL_N(p[2]) + 'L' + MPL_N(q[1]) + ' ' + MPL_N(q[2]) + ;
                        '" fill="none"' + MPL_TRAIT(coul, art.lw, "-", art.alpha, nul, "round") + '/>'})
      suivant
    suivant
  fincas
retourner

procedure AX_SET_BOX_ASPECT3(ax, a)
  ax.box_aspect3 = a
retourner
