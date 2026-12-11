&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : images et champs 2D (imshow, matshow, pcolormesh, contour, contourf, clabel,
&& quiver, streamplot) et barres de couleurs (colorbar).

&& ---------------------------------------------------------------- images

fonction AX_IMSHOW(ax, z, o)
  && imshow(matrice, {cmap, vmin, vmax, norm, origin = "upper"|"lower", extent = {x0, x1, y0, y1}, aspect, alpha, interpolation})
  && la matrice contient des nombres (carte de couleurs) ou des couleurs {r, g, b} entre 0 et 1
  locale nr = #z, nc = #z[1]
  locale origine = OPT(o, "origin") ou MPL.rc["image.origin"]
  locale ext = OPT(o, "extent")
  si ext = nul
    si origine = "lower"
      ext = {-0.5, nc - 0.5, -0.5, nr - 0.5}
    sinon
      ext = {-0.5, nc - 0.5, nr - 0.5, -0.5}
    finsi
  finsi
  locale a = MPL_ARTISTE(ax, "image", 0, o)
  a.z = z
  a.nr = nr
  a.nc = nc
  a.ext = ext
  a.origine = origine
  locale rgb = type(z[1][1]) = "table"
  a.rgb = rgb
  si non rgb
    MPL_MAPPABLE(ax, a, z, o)
  finsi
  a.lim = {x0 = min(ext[1], ext[2]), x1 = max(ext[1], ext[2]), y0 = min(ext[3], ext[4]), y1 = max(ext[3], ext[4])}
  inserer(a.sticky.x, ext[1])
  inserer(a.sticky.x, ext[2])
  inserer(a.sticky.y, ext[3])
  inserer(a.sticky.y, ext[4])
  si OPT(o, "extent") = nul et origine <> "lower"
    ax.y_inverse_auto = vrai
  finsi
  ax.aspect = OPT(o, "aspect") ou MPL.rc["image.aspect"]
  a.interpolation = OPT(o, "interpolation")
retourner a

fonction AX_MATSHOW(ax, z, o)
  locale a = AX_IMSHOW(ax, z, o)
  ax.cote.x = "top"
  ax.loc.x = MULTIPLELOCATOR(1)
  ax.loc.y = MULTIPLELOCATOR(1)
retourner a

&& ---------------------------------------------------------------- pcolormesh

fonction MPL_BORDS(v, n)
  && bornes de cases à partir de centres (n valeurs) ou bornes telles quelles (n + 1)
  si #v = n + 1
    retourner v
  finsi
  locale r = {}
  si n = 1
    retourner {v[1] - 0.5, v[1] + 0.5}
  finsi
  inserer(r, v[1] - (v[2] - v[1]) / 2)
  pour i = 1 a n - 1
    inserer(r, (v[i] + v[i + 1]) / 2)
  suivant
  inserer(r, v[n] + (v[n] - v[n - 1]) / 2)
retourner r

fonction AX_PCOLORMESH(ax, a1, a2, a3, o)
  && pcolormesh(C) ou pcolormesh(x, y, C) (x, y : bornes, centres ou grilles 2D), {cmap, vmin, vmax, norm, edgecolors, linewidth, shading}
  locale x = nul, y = nul, c = nul
  si MPL_EST_OPTIONS(a2) ou a2 = nul
    o = a2
    c = a1
  sinon
    x = a1
    y = a2
    c = a3
  finsi
  locale nr = #c, nc = #c[1]
  locale polys = {}, vals = {}
  locale lim = {x0 = nul}
  si x = nul ou type(x[1]) <> "table"
    locale xb = MPL_BORDS(x ou MPL_SEQUENCE(nc + 1), nc)
    locale yb = MPL_BORDS(y ou MPL_SEQUENCE(nr + 1), nr)
    pour i = 1 a nr
      pour j = 1 a nc
        inserer(polys, {{xb[j], yb[i]}, {xb[j + 1], yb[i]}, {xb[j + 1], yb[i + 1]}, {xb[j], yb[i + 1]}})
        inserer(vals, c[i][j])
      suivant
    suivant
    MPL_ETENDRE(lim, xb[1], yb[1])
    MPL_ETENDRE(lim, xb[#xb], yb[#yb])
  sinon
    && grilles 2D : cases quadrilatères (X, Y de taille nr+1 x nc+1, ou nr x nc : la dernière ligne et colonne sont ignorées)
    locale gr = min(#x - 1, nr), gc = min(#x[1] - 1, nc)
    pour i = 1 a gr
      pour j = 1 a gc
        inserer(polys, {{x[i][j], y[i][j]}, {x[i][j + 1], y[i][j + 1]}, {x[i + 1][j + 1], y[i + 1][j + 1]}, {x[i + 1][j], y[i + 1][j]}})
        inserer(vals, c[i][j])
      suivant
    suivant
    pour i = 1 a #x
      pour j = 1 a #x[1]
        MPL_ETENDRE(lim, x[i][j], y[i][j])
      suivant
    suivant
  finsi
  locale a = MPL_ARTISTE(ax, "cellules", 0, o)
  a.polys = polys
  a.valeurs = vals
  a.ec = OPT(o, "edgecolors", "edgecolor", "ec") ou "face"
  a.lw = OPT(o, "linewidth", "linewidths", "lw") ou sisinon(OPT(o, "edgecolors", "edgecolor", "ec") <> nul, 0.5, 0.25)
  MPL_MAPPABLE(ax, a, vals, o)
  a.lim = lim
  inserer(a.sticky.x, lim.x0)
  inserer(a.sticky.x, lim.x1)
  inserer(a.sticky.y, lim.y0)
  inserer(a.sticky.y, lim.y1)
retourner a

fonction AX_PCOLOR(ax, a1, a2, a3, o)
retourner AX_PCOLORMESH(ax, a1, a2, a3, o)

&& ---------------------------------------------------------------- contours

fonction MPL_GRILLE_XYZ(a1, a2, a3, a4, a5)
  && (Z), (Z, niveaux), (X, Y, Z), (X, Y, Z, niveaux) + options -> {X, Y, Z, niveaux, o} (X, Y en grilles 2D)
  locale args = {}
  locale o = nul
  pour chaque v dans {a1, a2, a3, a4, a5}
    si v <> nul
      si MPL_EST_OPTIONS(v)
        o = v
      sinon
        inserer(args, v)
      finsi
    finsi
  suivant
  locale X = nul, Y = nul, Z = nul, niv = nul
  si #args >= 3
    X = args[1]
    Y = args[2]
    Z = args[3]
    niv = args[4]
  sinon
    Z = args[1]
    niv = args[2]
  finsi
  niv = niv ou OPT(o, "levels")
  locale nr = #Z, nc = #Z[1]
  si X = nul
    X = MPL_SEQUENCE(nc)
    Y = MPL_SEQUENCE(nr)
  finsi
  si type(X[1]) <> "table"
    locale g = NP_MESHGRID(X, Y)
    X = g.x
    Y = g.y
  finsi
retourner {X = X, Y = Y, Z = Z, niveaux = niv, o = o}

fonction MPL_NIVEAUX(Z, niv, rempli)
  locale finies = {}
  pour chaque v dans NP_FLATTEN(Z)
    si non MPL_EST_NAN(v)
      inserer(finies, v)
    finsi
  suivant
  locale zmin = NP_MIN(finies), zmax = NP_MAX(finies)
  si type(niv) = "table"
    retourner niv
  finsi
  locale n = niv ou 7
  locale t = MPL_GRADUATIONS_NETTES(zmin, zmax, n + 1, vrai)
  si rempli
    && les bandes couvrent toutes les valeurs
    si t[1] > zmin
      inserer(t, t[1] - (t[2] - t[1]), 1)
    finsi
    si t[#t] < zmax
      inserer(t, t[#t] + (t[#t] - t[#t - 1]))
    finsi
    retourner t
  finsi
  && lignes : seulement les niveaux intérieurs
  locale r = {}
  pour chaque v dans t
    si v > zmin et v < zmax
      inserer(r, v)
    finsi
  suivant
retourner r

fonction AX_CONTOUR(ax, a1, a2, a3, a4, a5)
  && contour(Z | X, Y, Z [, niveaux], {colors, cmap, linewidths, linestyles, levels, alpha})
  locale g = MPL_GRILLE_XYZ(a1, a2, a3, a4, a5)
  locale o = g.o
  locale niv = MPL_NIVEAUX(g.Z, g.niveaux, faux)
  locale a = MPL_ARTISTE(ax, "contour", 2, o)
  a.niveaux = {}
  pour chaque L dans niv
    inserer(a.niveaux, {v = L, segs = MPL_ISOLIGNES(g.X, g.Y, g.Z, L)})
  suivant
  a.couleurs = OPT(o, "colors")
  a.lw = OPT(o, "linewidths", "linewidth") ou MPL_NUM(MPL.rc["lines.linewidth"])
  a.ls = OPT(o, "linestyles", "linestyle")
  a.lim = MPL_LIMITES_GRILLE(g.X, g.Y)
  a.levels = niv
  locale o2 = copier(o ou {})
  si OPT(o, "vmin") = nul et #niv > 0
    o2.VMIN = niv[1]
    o2.VMAX = niv[#niv]
  finsi
  MPL_MAPPABLE(ax, a, niv, o2)
  si a.couleurs = nul et OPT(o, "cmap") = nul et OPT(o, "colors") = nul
    && matplotlib : carte par défaut pour les lignes de niveau
    a.cmap = GET_CMAP(MPL.rc["image.cmap"])
  finsi
  si #niv = 1 et a.couleurs = nul
    a.couleurs = MPL_COULEUR_SUIVANTE(ax)
  finsi
  a.lignes = vrai
retourner a

fonction AX_CONTOURF(ax, a1, a2, a3, a4, a5)
  && contourf(Z | X, Y, Z [, niveaux], {cmap, colors, alpha, levels, extend, hatches})
  locale g = MPL_GRILLE_XYZ(a1, a2, a3, a4, a5)
  locale o = g.o
  locale niv = MPL_NIVEAUX(g.Z, g.niveaux, vrai)
  locale a = MPL_ARTISTE(ax, "contourf", 0, o)
  a.bandes = {}
  locale X = g.X, Y = g.Y, Z = g.Z
  pour k = 1 a #niv - 1
    inserer(a.bandes, {v0 = niv[k], v1 = niv[k + 1], polys = {}})
  suivant
  locale nr = #Z, nc = #Z[1]
  locale nb = #a.bandes
  pour i = 1 a nr - 1
    pour j = 1 a nc - 1
      locale p = {{X[i][j], Y[i][j], Z[i][j]}, {X[i][j + 1], Y[i][j + 1], Z[i][j + 1]}, ;
                  {X[i + 1][j + 1], Y[i + 1][j + 1], Z[i + 1][j + 1]}, {X[i + 1][j], Y[i + 1][j], Z[i + 1][j]}}
      locale nan_ = faux
      pour chaque q dans p
        si MPL_EST_NAN(q[3])
          nan_ = vrai
        finsi
      suivant
      si non nan_
        locale zmn = min(p[1][3], p[2][3], p[3][3], p[4][3])
        locale zmx = max(p[1][3], p[2][3], p[3][3], p[4][3])
        pour k = 1 a nb
          locale b = a.bandes[k]
          locale lo = b.v0, hi = b.v1
          si k = nb
            hi = hi + 1e-12 * max(1, abs(hi))
          finsi
          si zmx >= lo et zmn < hi
            si zmn >= lo et zmx < hi
              inserer(b.polys, {{p[1][1], p[1][2]}, {p[2][1], p[2][2]}, {p[3][1], p[3][2]}, {p[4][1], p[4][2]}})
            sinon
              pour chaque tri dans {{p[1], p[2], p[3]}, {p[1], p[3], p[4]}}
                locale pc = MPL_COUPER_Z(MPL_COUPER_Z(tri, lo, vrai), hi, faux)
                si #pc >= 3
                  locale pl = {}
                  pour chaque q dans pc
                    inserer(pl, {q[1], q[2]})
                  suivant
                  inserer(b.polys, pl)
                finsi
              suivant
            finsi
          finsi
        suivant
      finsi
    suivant
  suivant
  a.couleurs = OPT(o, "colors")
  a.lim = MPL_LIMITES_GRILLE(X, Y)
  inserer(a.sticky.x, a.lim.x0)
  inserer(a.sticky.x, a.lim.x1)
  inserer(a.sticky.y, a.lim.y0)
  inserer(a.sticky.y, a.lim.y1)
  a.levels = niv
  locale o2 = copier(o ou {})
  si OPT(o, "vmin") = nul
    o2.VMIN = niv[1]
    o2.VMAX = niv[#niv]
  finsi
  MPL_MAPPABLE(ax, a, niv, o2)
  a.hachures = OPT(o, "hatches")
retourner a

fonction MPL_COUPER_Z(poly, seuil, garder_dessus)
  && Sutherland-Hodgman sur la valeur z : garde z >= seuil (ou z < seuil)
  locale r = {}
  locale n = #poly
  pour i = 1 a n
    locale a = poly[i]
    locale b = poly[mod(i, n) + 1]
    locale ina = sisinon(garder_dessus, a[3] >= seuil, a[3] < seuil)
    locale inb = sisinon(garder_dessus, b[3] >= seuil, b[3] < seuil)
    si ina
      inserer(r, a)
    finsi
    si ina <> inb
      locale t = (seuil - a[3]) / (b[3] - a[3])
      inserer(r, {a[1] + t * (b[1] - a[1]), a[2] + t * (b[2] - a[2]), seuil})
    finsi
  suivant
retourner r

fonction MPL_ISOLIGNES(X, Y, Z, L)
  && segments de l'isoligne z = L (triangles de chaque case)
  locale segs = {}
  locale nr = #Z, nc = #Z[1]
  pour i = 1 a nr - 1
    pour j = 1 a nc - 1
      locale p00 = {X[i][j], Y[i][j], Z[i][j]}
      locale p10 = {X[i][j + 1], Y[i][j + 1], Z[i][j + 1]}
      locale p11 = {X[i + 1][j + 1], Y[i + 1][j + 1], Z[i + 1][j + 1]}
      locale p01 = {X[i + 1][j], Y[i + 1][j], Z[i + 1][j]}
      locale zmn = min(p00[3], p10[3], p11[3], p01[3]), zmx = max(p00[3], p10[3], p11[3], p01[3])
      si zmn <= L et zmx >= L et zmn < zmx et non MPL_EST_NAN(zmn) et non MPL_EST_NAN(zmx)
        && case coupée en 4 triangles autour du centre (moins d'ambiguïtés)
        locale c = {(p00[1] + p10[1] + p11[1] + p01[1]) / 4, (p00[2] + p10[2] + p11[2] + p01[2]) / 4, (p00[3] + p10[3] + p11[3] + p01[3]) / 4}
        MPL_ISO_TRI(p00, p10, c, L, segs)
        MPL_ISO_TRI(p10, p11, c, L, segs)
        MPL_ISO_TRI(p11, p01, c, L, segs)
        MPL_ISO_TRI(p01, p00, c, L, segs)
      finsi
    suivant
  suivant
retourner segs

procedure MPL_ISO_TRI(a, b, c, L, segs)
  locale pts = {}
  pour chaque e dans {{a, b}, {b, c}, {c, a}}
    locale u = e[1], v = e[2]
    si (u[3] < L et v[3] >= L) ou (u[3] >= L et v[3] < L)
      locale t = (L - u[3]) / (v[3] - u[3])
      inserer(pts, {u[1] + t * (v[1] - u[1]), u[2] + t * (v[2] - u[2])})
    finsi
  suivant
  si #pts = 2
    inserer(segs, {pts[1][1], pts[1][2], pts[2][1], pts[2][2]})
  finsi
retourner

fonction MPL_LIMITES_GRILLE(X, Y)
  locale lim = {x0 = nul}
  pour i = 1 a #X
    pour j = 1 a #X[i]
      MPL_ETENDRE(lim, X[i][j], Y[i][j])
    suivant
  suivant
retourner lim

fonction AX_CLABEL(ax, cs, niveaux, o)
  && étiquettes des lignes de niveau : clabel(cs, {inline = vrai, fontsize = 9, fmt = "%1.1f", colors})
  si MPL_EST_OPTIONS(niveaux)
    o = niveaux
    niveaux = nul
  finsi
  locale a = MPL_ARTISTE(ax, "clabel", 3, o)
  a.cs = cs
  a.fmt = OPT(o, "fmt") ou "%1.3g"
  a.choix = niveaux
  a.lim = {x0 = nul}
  cs.etiquetee = vrai
retourner a

&& ---------------------------------------------------------------- champs de vecteurs

fonction AX_QUIVER(ax, a1, a2, a3, a4, a5, a6)
  && quiver(U, V) | quiver(X, Y, U, V [, C]), {color, cmap, scale, width, pivot = "tail"|"mid"|"tip", angles}
  locale args = {}
  locale o = nul
  pour chaque arg_ dans {a1, a2, a3, a4, a5, a6}
    si arg_ <> nul
      si MPL_EST_OPTIONS(arg_)
        o = arg_
      sinon
        inserer(args, arg_)
      finsi
    finsi
  suivant
  locale X = nul, Y = nul, U = nul, V = nul, C = nul
  si #args >= 4
    X = args[1]
    Y = args[2]
    U = args[3]
    V = args[4]
    C = args[5]
  sinon
    U = args[1]
    V = args[2]
    C = args[3]
  finsi
  si type(U[1]) = "table" et (X = nul ou type(X[1]) <> "table")
    si X = nul
      X = MPL_SEQUENCE(#U[1])
      Y = MPL_SEQUENCE(#U)
    finsi
    locale g = NP_MESHGRID(X, Y)
    X = g.x
    Y = g.y
  finsi
  locale a = MPL_ARTISTE(ax, "fleches", 2, o)
  a.x = NP_FLATTEN(X ou MPL_SEQUENCE(#U))
  a.y = NP_FLATTEN(Y ou NP_ZEROS(#U))
  a.u = NP_FLATTEN(U)
  a.v = NP_FLATTEN(V)
  a.couleur = OPT(o, "color") ou "black"
  a.echelle = OPT(o, "scale")
  a.largeur = OPT(o, "width")
  a.pivot = OPT(o, "pivot") ou "tail"
  a.angles = OPT(o, "angles") ou "uv"
  a.lim = MPL_LIMITES(a.x, a.y)
  si C <> nul
    a.valeurs = NP_FLATTEN(C)
    MPL_MAPPABLE(ax, a, a.valeurs, o)
  finsi
retourner a

fonction AX_QUIVERKEY(ax, q, x, y, u, texte, o)
  && flèche de référence : quiverkey(q, 0.9, 1.02, 2, "2 m/s")
  locale a = MPL_ARTISTE(ax, "quiverkey", 3, o)
  a.q = q
  a.x = x
  a.y = y
  a.u = u
  a.texte = texte
  a.lim = {x0 = nul}
retourner a

fonction MPL_BILINEAIRE(G, fx, fy)
  && valeur de la grille G en coordonnées d'indice (0..nc-1, 0..nr-1)
  locale nr = #G, nc = #G[1]
  locale i = max(0, min(nr - 2, plancher(fy))), j = max(0, min(nc - 2, plancher(fx)))
  locale ty = fy - i, tx = fx - j
  locale a = G[i + 1][j + 1], b = G[i + 1][j + 2], c = G[i + 2][j + 1], d = G[i + 2][j + 2]
retourner (a * (1 - tx) + b * tx) * (1 - ty) + (c * (1 - tx) + d * tx) * ty

fonction AX_STREAMPLOT(ax, x, y, U, V, o)
  && lignes de courant : streamplot(x, y, U, V, {density = 1, color, cmap, linewidth, arrowsize = 1, broken_streamlines})
  locale dens = OPT(o, "density") ou 1
  locale nx = #x, ny = #y
  locale mx = arrondi(30 * dens), my = arrondi(30 * dens)
  locale masque = NP_ZEROS({my, mx})
  locale couleur = OPT(o, "color")
  locale cgrille = nul
  si type(couleur) = "table" et type(couleur[1]) = "table"
    cgrille = couleur
    couleur = nul
  finsi
  si couleur = nul et cgrille = nul
    couleur = MPL_COULEUR_SUIVANTE(ax)
  finsi
  locale vmax = 0
  pour i = 1 a ny
    pour j = 1 a nx
      vmax = max(vmax, racine(U[i][j] ^ 2 + V[i][j] ^ 2))
    suivant
  suivant
  si vmax = 0
    vmax = 1
  finsi
  locale lignes = {}
  && graines : cases du masque, du bord vers l'intérieur
  locale graines = {}
  pour d = 0 a max(mx, my)
    pour j = d a mx - 1 - d
      inserer(graines, {j, d})
      inserer(graines, {j, my - 1 - d})
    suivant
    pour i = d + 1 a my - 2 - d
      inserer(graines, {d, i})
      inserer(graines, {mx - 1 - d, i})
    suivant
  suivant
  pour chaque gr dans graines
    si gr[2] >= 0 et gr[2] < my et gr[1] >= 0 et gr[1] < mx et masque[gr[2] + 1][gr[1] + 1] = 0
      && départ au centre de la case du masque, en coordonnées d'indice de la grille de données
      locale fx = (gr[1] + 0.5) / mx * (nx - 1)
      locale fy = (gr[2] + 0.5) / my * (ny - 1)
      locale avant = MPL_INTEGRER(U, V, fx, fy, 1, masque, mx, my, nx, ny, vmax)
      locale arriere = MPL_INTEGRER(U, V, fx, fy, -1, masque, mx, my, nx, ny, vmax)
      locale pts = {}
      pour k = #arriere a 2 pas -1
        inserer(pts, arriere[k])
      suivant
      pour chaque p dans avant
        inserer(pts, p)
      suivant
      si #pts >= 6
        && occupation définitive des cases traversées
        pour chaque p dans pts
          locale cj = min(mx - 1, max(0, plancher(p[1] / max(1, nx - 1) * mx)))
          locale ci = min(my - 1, max(0, plancher(p[2] / max(1, ny - 1) * my)))
          masque[ci + 1][cj + 1] = 1
        suivant
        && en coordonnées de données
        locale xs = {}, ys = {}, vs = {}
        pour chaque p dans pts
          inserer(xs, NP_INTERP(p[1], MPL_SEQUENCE(nx), x))
          inserer(ys, NP_INTERP(p[2], MPL_SEQUENCE(ny), y))
          si cgrille <> nul
            inserer(vs, MPL_BILINEAIRE(cgrille, p[1], p[2]))
          finsi
        suivant
        inserer(lignes, {x = xs, y = ys, v = vs, n_av = #arriere})
      finsi
    finsi
  suivant
  locale a = MPL_ARTISTE(ax, "courant", 2, o)
  a.lignes = lignes
  a.couleur = couleur
  a.lw = OPT(o, "linewidth") ou MPL_NUM(MPL.rc["lines.linewidth"])
  a.taille_fleche = OPT(o, "arrowsize") ou 1
  a.lim = {x0 = x[1], x1 = x[#x], y0 = y[1], y1 = y[#y]}
  inserer(a.sticky.x, x[1])
  inserer(a.sticky.x, x[#x])
  inserer(a.sticky.y, y[1])
  inserer(a.sticky.y, y[#y])
  si cgrille <> nul
    MPL_MAPPABLE(ax, a, cgrille, o)
    a.par_valeur = vrai
  finsi
retourner a

fonction MPL_INTEGRER(U, V, fx, fy, sens, masque, mx, my, nx, ny, vmax)
  && Runge-Kutta d'ordre 2 en coordonnées d'indice, arrêt au bord, sur une case occupée ou à vitesse nulle
  locale pts = {{fx, fy}}
  locale pas_ = 0.25 * min((nx - 1) / mx, (ny - 1) / my) * 1.0
  locale vus = {}
  locale k0 = ""
  pour n = 1 a 600
    locale u1 = MPL_BILINEAIRE(U, fx, fy), v1 = MPL_BILINEAIRE(V, fx, fy)
    locale s1 = racine(u1 * u1 + v1 * v1)
    si s1 < 1e-9 * vmax
      sortir
    finsi
    && vitesse normalisée (pas en longueur de grille), rapportée aux échelles des axes d'indice
    locale ux = u1 / s1, uy = v1 / s1
    locale mxp = fx + sens * pas_ * ux / 2, myp = fy + sens * pas_ * uy / 2
    si mxp < 0 ou myp < 0 ou mxp > nx - 1 ou myp > ny - 1
      sortir
    finsi
    locale u2 = MPL_BILINEAIRE(U, mxp, myp), v2 = MPL_BILINEAIRE(V, mxp, myp)
    locale s2 = racine(u2 * u2 + v2 * v2)
    si s2 < 1e-12
      sortir
    finsi
    fx = fx + sens * pas_ * u2 / s2
    fy = fy + sens * pas_ * v2 / s2
    si fx < 0 ou fy < 0 ou fx > nx - 1 ou fy > ny - 1
      sortir
    finsi
    locale cj = min(mx - 1, plancher(fx / max(1, nx - 1) * mx))
    locale ci = min(my - 1, plancher(fy / max(1, ny - 1) * my))
    locale k = chaine(ci) + "|" + chaine(cj)
    si k <> k0
      si masque[ci + 1][cj + 1] <> 0 et n > 1
        sortir
      finsi
      k0 = k
    finsi
    inserer(pts, {fx, fy})
  suivant
retourner pts

&& ---------------------------------------------------------------- barres de couleurs

fonction FIG_COLORBAR(fig, m, o)
  && fig:colorbar(mappable, {ax, label, orientation = "vertical"|"horizontal", shrink, aspect = 20, pad, ticks, format, extend})
  si MPL_EST_OPTIONS(m)
    o = m
    m = nul
  finsi
  m = m ou OPT(o, "mappable") ou fig.mappable
  si m = nul
    retourner nul
  finsi
  locale parent = OPT(o, "ax") ou m.ax
  si type(parent) = "table" et #parent > 0
    parent = parent[#parent]
  finsi
  locale cb = MPL_NOUVEL_AXE(fig, nul, nul)
  fig.courant = parent
  cb.cbar_de = parent
  cb.orientation = OPT(o, "orientation") ou OPT(o, "location") ou "vertical"
  si cb.orientation = "bottom" ou cb.orientation = "top"
    cb.orientation = "horizontal"
  finsi
  si cb.orientation = "right" ou cb.orientation = "left"
    cb.orientation = "vertical"
  finsi
  cb.shrink = OPT(o, "shrink") ou 1
  cb.aspect_cb = OPT(o, "aspect") ou 20
  cb.pad_cb = OPT(o, "pad")
  cb.fraction = OPT(o, "fraction") ou 0.15
  cb.mappable = m
  cb.extend = OPT(o, "extend") ou "neither"
  inserer(parent.cbars, cb)
  && contenu : un dégradé (ou des bandes) sur les limites de la normalisation
  locale g = MPL_ARTISTE(cb, "degrade", 0, {})
  g.m = m
  g.lim = {x0 = nul}
  locale nm = m.norm
  locale v0 = nm.vmin, v1 = nm.vmax
  si m.levels <> nul et m.genre = "contourf"
    v0 = m.levels[1]
    v1 = m.levels[#m.levels]
  finsi
  pour chaque nom dans {"left", "right", "top", "bottom"}
    cb.spines[majuscule(nom)].visible = vrai
  suivant
  si cb.orientation = "horizontal"
    cb.xlim = {v0, v1}
    cb.ylim = {0, 1}
    cb.sans_ticks_y = vrai
    cb.masque_lbl.y = vrai
    si nm.genre = "log"
      cb.xscale = "log"
    finsi
  sinon
    cb.ylim = {v0, v1}
    cb.xlim = {0, 1}
    cb.sans_ticks_x = vrai
    cb.masque_lbl.x = vrai
    cb.cote.y = "right"
    si nm.genre = "log"
      cb.yscale = "log"
    finsi
  finsi
  si m.genre = "contourf" et m.levels <> nul et OPT(o, "ticks") = nul
    && graduations des niveaux (au plus une dizaine)
    locale lv = m.levels
    si #lv <= 12
      si cb.orientation = "horizontal"
        cb.xticks = lv
      sinon
        cb.yticks = lv
      finsi
    finsi
  finsi
  si OPT(o, "ticks") <> nul
    si cb.orientation = "horizontal"
      cb.xticks = OPT(o, "ticks")
    sinon
      cb.yticks = OPT(o, "ticks")
    finsi
  finsi
  si OPT(o, "format") <> nul
    si cb.orientation = "horizontal"
      cb.fmt.x = OPT(o, "format")
    sinon
      cb.fmt.y = OPT(o, "format")
    finsi
  finsi
  si OPT(o, "label") <> nul
    CB_SET_LABEL(cb, OPT(o, "label"))
  finsi
  cb.ax = cb
retourner cb

fonction COLORBAR(m, o)
retourner FIG_COLORBAR(GCF(), m, o)

procedure CB_SET_LABEL(cb, t, o)
  && cb:set_label("texte") : légende de la barre de couleurs
  si cb.cbar_de = nul
    retourner
  finsi
  si cb.orientation = "horizontal"
    cb.xlabel = {texte = t, o = o}
  sinon
    cb.ylabel = {texte = t, o = o}
  finsi
retourner

fonction AX_COLORBAR(ax, m, o)
  && ax:colorbar(mappable) : barre de couleurs rattachée à cet axe
  locale o2 = copier(o ou {})
  o2.AX = ax
retourner FIG_COLORBAR(ax.fig, m ou ax.mappable, o2)

procedure CB_SET_TICKS(cb, ticks, labels)
  si cb.orientation = "horizontal"
    AX_SET_XTICKS(cb, ticks, labels)
  sinon
    AX_SET_YTICKS(cb, ticks, labels)
  finsi
retourner

procedure CB_SET_TICKLABELS(cb, labels)
  si cb.orientation = "horizontal"
    cb.xticklabels = labels
  sinon
    cb.yticklabels = labels
  finsi
retourner
