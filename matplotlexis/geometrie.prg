&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : géométrie du rendu (découpage au cadre des axes, marqueurs, hachures,
&& styles de trait SVG).

&& ---------------------------------------------------------------- découpage

fonction MPL_COUPER_SEGMENT(x0, y0, x1, y1, b)
  && Liang-Barsky : segment découpé au rectangle b = {x, y, w, h} -> {x0, y0, x1, y1} ou nul
  locale t0 = 0, t1 = 1
  locale dx = x1 - x0, dy = y1 - y0
  locale p = {-dx, dx, -dy, dy}
  locale q = {x0 - b.x, b.x + b.w - x0, y0 - b.y, b.y + b.h - y0}
  pour i = 1 a 4
    si p[i] = 0
      si q[i] < 0
        retourner nul
      finsi
    sinon
      locale r = q[i] / p[i]
      si p[i] < 0
        si r > t1
          retourner nul
        finsi
        si r > t0
          t0 = r
        finsi
      sinon
        si r < t0
          retourner nul
        finsi
        si r < t1
          t1 = r
        finsi
      finsi
    finsi
  suivant
retourner {x0 + t0 * dx, y0 + t0 * dy, x0 + t1 * dx, y0 + t1 * dy}

fonction MPL_COUPER_POLYLIGNE(pts, b)
  && liste de polylignes visibles (points {x, y} ; les points nul coupent la ligne)
  locale res = {}
  locale cur = nul
  locale n = #pts
  pour i = 1 a n - 1
    locale a = pts[i], c = pts[i + 1]
    si a = nul ou c = nul
      cur = nul
      boucler
    finsi
    locale s = MPL_COUPER_SEGMENT(a[1], a[2], c[1], c[2], b)
    si s = nul
      cur = nul
    sinon
      si cur = nul ou abs(cur[#cur][1] - s[1]) > 1e-6 ou abs(cur[#cur][2] - s[2]) > 1e-6
        cur = {{s[1], s[2]}}
        inserer(res, cur)
      finsi
      inserer(cur, {s[3], s[4]})
      && sortie du cadre : la ligne suivante recommence
      si abs(s[3] - c[1]) > 1e-6 ou abs(s[4] - c[2]) > 1e-6
        cur = nul
      finsi
    finsi
  suivant
retourner res

fonction MPL_COUPER_POLYGONE(pts, b)
  && Sutherland-Hodgman sur les 4 bords du rectangle
  locale sortie = pts
  pour bord = 1 a 4
    locale entree = sortie
    sortie = {}
    locale n = #entree
    si n = 0
      retourner sortie
    finsi
    pour i = 1 a n
      locale cur = entree[i]
      locale prec = entree[sisinon(i = 1, n, i - 1)]
      locale ic = MPL_DEDANS(cur, b, bord)
      locale ip = MPL_DEDANS(prec, b, bord)
      si ic
        si non ip
          inserer(sortie, MPL_INTERSECTION(prec, cur, b, bord))
        finsi
        inserer(sortie, cur)
      sinonsi ip
        inserer(sortie, MPL_INTERSECTION(prec, cur, b, bord))
      finsi
    suivant
  suivant
retourner sortie

fonction MPL_DEDANS(p, b, bord)
  faire cas
  cas bord = 1
    retourner p[1] >= b.x
  cas bord = 2
    retourner p[1] <= b.x + b.w
  cas bord = 3
    retourner p[2] >= b.y
  fincas
retourner p[2] <= b.y + b.h

fonction MPL_INTERSECTION(a, c, b, bord)
  locale t = 0
  faire cas
  cas bord = 1
    t = (b.x - a[1]) / (c[1] - a[1])
  cas bord = 2
    t = (b.x + b.w - a[1]) / (c[1] - a[1])
  cas bord = 3
    t = (b.y - a[2]) / (c[2] - a[2])
  autrement
    t = (b.y + b.h - a[2]) / (c[2] - a[2])
  fincas
retourner {a[1] + t * (c[1] - a[1]), a[2] + t * (c[2] - a[2])}

fonction MPL_DANS_BOITE(x, y, b, marge)
  marge = marge ou 0
retourner x >= b.x - marge et x <= b.x + b.w + marge et y >= b.y - marge et y <= b.y + b.h + marge

&& ---------------------------------------------------------------- chemins

fonction MPL_D_POINTS(pts, ferme)
  && données de chemin SVG « M x y L x y … »
  locale m = {}
  pour i = 1 a #pts
    inserer(m, sisinon(i = 1, "M", "L") + MPL_N(pts[i][1]) + " " + MPL_N(pts[i][2]))
  suivant
  si ferme
    inserer(m, "Z")
  finsi
retourner joindre(m, "")

fonction MPL_POINTS_ATTR(pts)
  locale m = {}
  pour chaque p dans pts
    inserer(m, MPL_N(p[1]) + "," + MPL_N(p[2]))
  suivant
retourner joindre(m, " ")

fonction MPL_TRAIT(couleur, lw, ls, alpha, dashes, cap)
  && attributs stroke d'un trait
  locale c = MPL_COUL(couleur, alpha)
  si c = nul ou lw = nul ou lw <= 0 ou ls = "none"
    retourner ' stroke="none"'
  finsi
  locale s = ' stroke="' + c.hex + '" stroke-width="' + MPL_N(lw) + '"'
  si c.a < 1
    s = s + ' stroke-opacity="' + MPL_N(c.a) + '"'
  finsi
  locale d = nul
  si dashes <> nul
    d = dashes
  sinonsi type(ls) = "table"
    d = ls[2] ou ls
  sinonsi ls = "--"
    d = {3.7 * lw, 1.6 * lw}
  sinonsi ls = "-."
    d = {6.4 * lw, 1.6 * lw, 1 * lw, 1.6 * lw}
  sinonsi ls = ":"
    d = {1 * lw, 1.65 * lw}
  finsi
  si d <> nul
    locale m = {}
    pour chaque v dans d
      inserer(m, MPL_N(v))
    suivant
    s = s + ' stroke-dasharray="' + joindre(m, ",") + '"'
    si ls = ":"
      s = s + ' stroke-linecap="butt"'
    finsi
  sinon
    s = s + ' stroke-linecap="' + (cap ou "projecting") + '"'
    si (cap ou "projecting") = "projecting"
      s = remplacertexte(s, '"projecting"', '"square"')
    finsi
  finsi
retourner s + ' stroke-linejoin="round"'

fonction MPL_REMPLI(couleur, alpha)
  locale c = MPL_COUL(couleur, alpha)
  si c = nul
    retourner ' fill="none"'
  finsi
  locale s = ' fill="' + c.hex + '"'
  si c.a < 1
    s = s + ' fill-opacity="' + MPL_N(c.a) + '"'
  finsi
retourner s

&& ---------------------------------------------------------------- marqueurs

fonction MPL_MARQUEUR_REMPLI(m)
retourner position(m, "+x|_1234,") = 0 ou m = "X" ou m = "P"

fonction MPL_MARQUEUR(m, x, y, taille, attr_f, attr_s)
  && élément SVG d'un marqueur centré en (x, y), taille = diamètre nominal (points)
  locale r = taille / 2
  si m = "."
    retourner '<circle cx="' + MPL_N(x) + '" cy="' + MPL_N(y) + '" r="' + MPL_N(r * 0.5) + '"' + attr_f + attr_s + '/>'
  finsi
  si m = ","
    retourner '<rect x="' + MPL_N(x - 0.5) + '" y="' + MPL_N(y - 0.5) + '" width="1" height="1"' + attr_f + '/>'
  finsi
  locale pts = nul
  locale trait = faux
  faire cas
  cas m = "s"
    pts = {{-r, -r}, {r, -r}, {r, r}, {-r, r}}
  cas m = "D"
    pts = {{0, -r * 1.414}, {r * 1.414, 0}, {0, r * 1.414}, {-r * 1.414, 0}}
  cas m = "d"
    pts = {{0, -r * 1.414}, {r * 0.85, 0}, {0, r * 1.414}, {-r * 0.85, 0}}
  cas m = "^"
    pts = {{0, -r}, {r, r}, {-r, r}}
  cas m = "v"
    pts = {{0, r}, {r, -r}, {-r, -r}}
  cas m = "<"
    pts = {{-r, 0}, {r, -r}, {r, r}}
  cas m = ">"
    pts = {{r, 0}, {-r, -r}, {-r, r}}
  cas m = "p"
    pts = MPL_POLYGONE_REGULIER(5, r, 0)
  cas m = "h"
    pts = MPL_POLYGONE_REGULIER(6, r, 0)
  cas m = "H"
    pts = MPL_POLYGONE_REGULIER(6, r, pi() / 6)
  cas m = "8"
    pts = MPL_POLYGONE_REGULIER(8, r, pi() / 8)
  cas m = "o"
    retourner '<circle cx="' + MPL_N(x) + '" cy="' + MPL_N(y) + '" r="' + MPL_N(r) + '"' + attr_f + attr_s + '/>'
  cas m = "*"
    pts = {}
    pour i = 0 a 9
      locale t = -pi() / 2 + i * pi() / 5
      locale rr = sisinon(mod(i, 2) = 0, r, r * 0.381966)
      inserer(pts, {rr * cos(t), rr * sin(t)})
    suivant
  cas m = "X"
    locale e = r * 0.25
    pts = {{-r, -r + e}, {-r + e, -r}, {0, -e}, {r - e, -r}, {r, -r + e}, {e, 0}, {r, r - e}, {r - e, r}, {0, e}, {-r + e, r}, {-r, r - e}, {-e, 0}}
  cas m = "P"
    locale e = r / 3
    pts = {{-e, -r}, {e, -r}, {e, -e}, {r, -e}, {r, e}, {e, e}, {e, r}, {-e, r}, {-e, e}, {-r, e}, {-r, -e}, {-e, -e}}
  autrement
    trait = vrai
  fincas
  si non trait
    locale m2 = {}
    pour chaque p dans pts
      inserer(m2, MPL_N(x + p[1]) + "," + MPL_N(y + p[2]))
    suivant
    retourner '<polygon points="' + joindre(m2, " ") + '"' + attr_f + attr_s + '/>'
  finsi
  && marqueurs en traits
  locale segs = {}
  faire cas
  cas m = "+"
    segs = {{-r, 0, r, 0}, {0, -r, 0, r}}
  cas m = "x"
    locale k = r * 0.7071
    segs = {{-k, -k, k, k}, {-k, k, k, -k}}
  cas m = "|"
    segs = {{0, -r, 0, r}}
  cas m = "_"
    segs = {{-r, 0, r, 0}}
  cas m = "1"
    segs = {{0, 0, 0, r}, {0, 0, -r * 0.866, -r * 0.5}, {0, 0, r * 0.866, -r * 0.5}}
  cas m = "2"
    segs = {{0, 0, 0, -r}, {0, 0, -r * 0.866, r * 0.5}, {0, 0, r * 0.866, r * 0.5}}
  cas m = "3"
    segs = {{0, 0, -r, 0}, {0, 0, r * 0.5, -r * 0.866}, {0, 0, r * 0.5, r * 0.866}}
  cas m = "4"
    segs = {{0, 0, r, 0}, {0, 0, -r * 0.5, -r * 0.866}, {0, 0, -r * 0.5, r * 0.866}}
  autrement
    retourner '<circle cx="' + MPL_N(x) + '" cy="' + MPL_N(y) + '" r="' + MPL_N(r) + '"' + attr_f + attr_s + '/>'
  fincas
  locale d = {}
  pour chaque s dans segs
    inserer(d, "M" + MPL_N(x + s[1]) + " " + MPL_N(y + s[2]) + "L" + MPL_N(x + s[3]) + " " + MPL_N(y + s[4]))
  suivant
retourner '<path d="' + joindre(d, "") + '" fill="none"' + attr_s + '/>'

fonction MPL_POLYGONE_REGULIER(n, r, rot)
  locale pts = {}
  pour i = 0 a n - 1
    locale t = -pi() / 2 + rot + 2 * pi() * i / n
    inserer(pts, {r * cos(t), r * sin(t)})
  suivant
retourner pts

&& ---------------------------------------------------------------- hachures

procedure MPL_HACHURES(parts, pts, motif, couleur, lw)
  && hachures dans un polygone (points en coordonnées de la figure)
  si motif = nul ou motif = "" ou #pts < 3
    retourner
  finsi
  locale x0 = pts[1][1], x1 = pts[1][1], y0 = pts[1][2], y1 = pts[1][2]
  pour chaque p dans pts
    x0 = min(x0, p[1])
    x1 = max(x1, p[1])
    y0 = min(y0, p[2])
    y1 = max(y1, p[2])
  suivant
  locale densite = 0
  locale genres = {}
  pour chaque ch dans caracteres(motif)
    si genres[ch] = nul
      genres[ch] = 0
    finsi
    genres[ch] += 1
  suivant
  locale d = {}
  pour chaque ch, nb dans genres
    locale ecart = 72 / (6 * nb)
    && lignes : direction (dx, dy) normalisée
    locale dirs = {}
    si ch = "/"
      dirs = {{1, -1}}
    sinonsi ch = "\\"
      dirs = {{1, 1}}
    sinonsi ch = "|"
      dirs = {{0, 1}}
    sinonsi ch = "-"
      dirs = {{1, 0}}
    sinonsi ch = "+"
      dirs = {{0, 1}, {1, 0}}
    sinonsi ch = "x" ou ch = "X"
      dirs = {{1, -1}, {1, 1}}
    finsi
    pour chaque dv dans dirs
      locale n_ = racine(dv[1] ^ 2 + dv[2] ^ 2)
      locale ux = dv[1] / n_, uy = dv[2] / n_
      locale nx = -uy, ny = ux
      && balayage des droites perpendiculaires à n
      locale proj = {}
      pour chaque p dans {{x0, y0}, {x1, y0}, {x0, y1}, {x1, y1}}
        inserer(proj, p[1] * nx + p[2] * ny)
      suivant
      locale pmin = NP_MIN(proj), pmax = NP_MAX(proj)
      locale k = plafond(pmin / ecart)
      tantque k * ecart <= pmax
        locale c = k * ecart
        && intersections de la droite {p : p·n = c} avec les côtés
        locale ts = {}
        locale m = #pts
        pour i = 1 a m
          locale a = pts[i], b = pts[mod(i, m) + 1]
          locale da = a[1] * nx + a[2] * ny - c, db = b[1] * nx + b[2] * ny - c
          si (da < 0 et db >= 0) ou (da >= 0 et db < 0)
            locale t = da / (da - db)
            locale qx = a[1] + t * (b[1] - a[1]), qy = a[2] + t * (b[2] - a[2])
            inserer(ts, {qx * ux + qy * uy, qx, qy})
          finsi
        suivant
        trier(ts, @MPL_CMP_PREMIER)
        pour j = 1 a #ts - 1 pas 2
          inserer(d, "M" + MPL_N(ts[j][2]) + " " + MPL_N(ts[j][3]) + "L" + MPL_N(ts[j + 1][2]) + " " + MPL_N(ts[j + 1][3]))
        suivant
        k += 1
      fintantque
    suivant
    si ch = "." ou ch = "o" ou ch = "O" ou ch = "*"
      locale rr = sisinon(ch = ".", 0.8, sisinon(ch = "o", 2, 3))
      locale yy = y0 + ecart / 2
      tantque yy < y1
        locale xx = x0 + ecart / 2
        tantque xx < x1
          si MPL_POINT_DANS_POLY(xx, yy, pts)
            inserer(d, "M" + MPL_N(xx - rr) + " " + MPL_N(yy) + "a" + MPL_N(rr) + " " + MPL_N(rr) + " 0 1 0 " + MPL_N(2 * rr) + " 0a" + ;
                       MPL_N(rr) + " " + MPL_N(rr) + " 0 1 0 " + MPL_N(-2 * rr) + " 0")
          finsi
          xx += ecart
        fintantque
        yy += ecart
      fintantque
    finsi
  suivant
  si #d > 0
    inserer(parts, '<path d="' + joindre(d, "") + '" fill="none"' + MPL_TRAIT(couleur, lw ou 1, "-", nul, nul, "butt") + '/>')
  finsi
retourner

fonction MPL_CMP_PREMIER(a, b)
retourner a[1] < b[1]

fonction MPL_POINT_DANS_POLY(x, y, pts)
  locale dedans = faux
  locale n = #pts
  locale j = n
  pour i = 1 a n
    locale a = pts[i], b = pts[j]
    si ((a[2] > y) <> (b[2] > y)) et (x < (b[1] - a[1]) * (y - a[2]) / (b[2] - a[2]) + a[1])
      dedans = non dedans
    finsi
    j = i
  suivant
retourner dedans
