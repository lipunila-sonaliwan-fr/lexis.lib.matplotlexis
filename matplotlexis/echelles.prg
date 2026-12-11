&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : limites automatiques, échelles (linéaire, log, symlog), transformations,
&& graduations (localisateurs) et mise en forme des nombres (formateurs).

&& ---------------------------------------------------------------- échelles

fonction MPL_S(echelle, v, seuil)
  && valeur dans l'espace de l'échelle (nul si impossible)
  si v = nul ou v <> v
    retourner nul
  finsi
  faire cas
  cas echelle = "log"
    si v <= 0
      retourner nul
    finsi
    retourner log(v, 10)
  cas echelle = "symlog"
    seuil = seuil ou 1
    si abs(v) <= seuil
      retourner v / seuil
    finsi
    retourner sisinon(v > 0, 1, -1) * (1 + log(abs(v) / seuil, 10))
  cas echelle = "logit"
    si v <= 0 ou v >= 1
      retourner nul
    finsi
    retourner log(v / (1 - v), 10)
  fincas
retourner v

fonction MPL_S_INV(echelle, s, seuil)
  faire cas
  cas echelle = "log"
    retourner 10 ^ s
  cas echelle = "symlog"
    seuil = seuil ou 1
    si abs(s) <= 1
      retourner s * seuil
    finsi
    retourner sisinon(s > 0, 1, -1) * seuil * 10 ^ (abs(s) - 1)
  cas echelle = "logit"
    locale e = 10 ^ s
    retourner e / (1 + e)
  fincas
retourner s

fonction MPL_SEUIL(ax, A_)
  si ax.seuil_sym = nul
    retourner 1
  finsi
retourner ax.seuil_sym[A_] ou 1

fonction MPL_TX(ax, v)
  && abscisse en points (repère de la figure, origine en haut à gauche)
  locale s = MPL_S(ax.xscale, v, MPL_SEUIL(ax, "X"))
  si s = nul
    retourner nul
  finsi
retourner ax.box.x + (s - ax.sx0) / (ax.sx1 - ax.sx0) * ax.box.w

fonction MPL_TY(ax, v)
  locale s = MPL_S(ax.yscale, v, MPL_SEUIL(ax, "Y"))
  si s = nul
    retourner nul
  finsi
retourner ax.box.y + ax.box.h - (s - ax.sy0) / (ax.sy1 - ax.sy0) * ax.box.h

fonction MPL_TXA(ax, f)
  && fraction des axes -> points
retourner ax.box.x + f * ax.box.w

fonction MPL_TYA(ax, f)
retourner ax.box.y + ax.box.h - f * ax.box.h

fonction MPL_INV_TX(ax, px)
retourner MPL_S_INV(ax.xscale, ax.sx0 + (px - ax.box.x) / ax.box.w * (ax.sx1 - ax.sx0), MPL_SEUIL(ax, "X"))

fonction MPL_INV_TY(ax, py)
retourner MPL_S_INV(ax.yscale, ax.sy0 + (ax.box.y + ax.box.h - py) / ax.box.h * (ax.sy1 - ax.sy0), MPL_SEUIL(ax, "Y"))

fonction MPL_POINT(ax, x, y, coords)
  && {px, py} selon le système de coordonnées : data, axes, figure (fractions) ou mixte
  si coords = "axes" ou coords = "axes fraction"
    retourner {MPL_TXA(ax, x), MPL_TYA(ax, y)}
  finsi
  si coords = "figure" ou coords = "figure fraction"
    retourner {x * ax.fig.wpt, ax.fig.hpt - y * ax.fig.hpt}
  finsi
  si coords = "figure points"
    retourner {x, ax.fig.hpt - y}
  finsi
  si coords = "xaxis"
    retourner {MPL_TX(ax, x), MPL_TYA(ax, y)}
  finsi
  si coords = "yaxis"
    retourner {MPL_TXA(ax, x), MPL_TY(ax, y)}
  finsi
  si ax.projection = "polar"
    retourner MPL_POLAIRE_PT(ax, x, y)
  finsi
retourner {MPL_TX(ax, x), MPL_TY(ax, y)}

&& ---------------------------------------------------------------- limites automatiques

procedure MPL_LIMITES_AXE(ax)
  && ax.vx, ax.vy : limites de la vue (dans l'ordre affiché) ; ax.sx0… : en espace d'échelle
  locale gx = ax.partage.x ou {ax}
  locale gy = ax.partage.y ou {ax}
  ax.vx = MPL_LIMITES_UNE(ax, gx, "X")
  ax.vy = MPL_LIMITES_UNE(ax, gy, "Y")
  ax.sx0 = MPL_S(ax.xscale, ax.vx[1], MPL_SEUIL(ax, "X"))
  ax.sx1 = MPL_S(ax.xscale, ax.vx[2], MPL_SEUIL(ax, "X"))
  ax.sy0 = MPL_S(ax.yscale, ax.vy[1], MPL_SEUIL(ax, "Y"))
  ax.sy1 = MPL_S(ax.yscale, ax.vy[2], MPL_SEUIL(ax, "Y"))
  si ax.sx0 = nul ou ax.sx1 = nul ou ax.sx0 = ax.sx1
    ax.sx0 = 0
    ax.sx1 = 1
  finsi
  si ax.sy0 = nul ou ax.sy1 = nul ou ax.sy0 = ax.sy1
    ax.sy0 = 0
    ax.sy1 = 1
  finsi
retourner

fonction MPL_LIMITES_UNE(ax, groupe, A_)
  locale explicite = sisinon(A_ = "X", ax.xlim, ax.ylim)
  && limites explicites d'un axe du groupe partagé
  pour chaque g dans groupe
    locale e = sisinon(A_ = "X", g.xlim, g.ylim)
    si e <> nul et e[1] <> nul et e[2] <> nul
      explicite = e
      sortir
    finsi
  suivant
  locale echelle = sisinon(A_ = "X", ax.xscale, ax.yscale)
  locale lo = nul, hi = nul
  locale sticky = {}
  si explicite = nul ou explicite[1] = nul ou explicite[2] = nul
    pour chaque g dans groupe
      pour chaque a dans g.artistes
        si a.visible <> faux et a.lim <> nul
          locale l = a.lim
          locale v0 = sisinon(A_ = "X", l.x0, l.y0), v1 = sisinon(A_ = "X", l.x1, l.y1)
          si v0 <> nul et non (A_ = "X" et l.seul_y = vrai) et non (A_ = "Y" et l.seul_x = vrai)
            si echelle = "log" et v0 <= 0
              v0 = MPL_MIN_POSITIF(a, A_)
            finsi
            si v0 <> nul et non MPL_EST_NAN(v0) et non MPL_EST_NAN(v1)
              si lo = nul ou v0 < lo
                lo = v0
              finsi
              si hi = nul ou v1 > hi
                hi = v1
              finsi
            finsi
          finsi
          pour chaque s dans a.sticky[A_]
            inserer(sticky, s)
          suivant
        finsi
      suivant
    suivant
  finsi
  si lo = nul
    si echelle = "log"
      lo = 1
      hi = 10
    sinon
      lo = 0
      hi = 1
    finsi
    sticky = {lo, hi}
  finsi
  && marges dans l'espace de l'échelle
  locale m = ax.marges[A_]
  si m = nul
    m = MPL_NUM(MPL.rc[sisinon(A_ = "X", "axes.xmargin", "axes.ymargin")])
  finsi
  locale seuil = MPL_SEUIL(ax, A_)
  locale slo = MPL_S(echelle, lo, seuil), shi = MPL_S(echelle, hi, seuil)
  si slo = nul ou shi = nul
    slo = 0
    shi = 1
  finsi
  si slo = shi
    locale d = sisinon(slo = 0, 0.05, abs(slo) * 0.05)
    slo = slo - d
    shi = shi + d
  finsi
  locale delta = (shi - slo) * m
  locale nlo = slo - delta, nhi = shi + delta
  pour chaque s dans sticky
    locale ss = MPL_S(echelle, s, seuil)
    si ss <> nul
      si ss <= slo + 1e-12 * max(1, abs(slo)) et ss >= nlo
        nlo = max(nlo, ss)
      finsi
      si ss >= shi - 1e-12 * max(1, abs(shi)) et ss <= nhi
        nhi = min(nhi, ss)
      finsi
    finsi
  suivant
  locale a0 = MPL_S_INV(echelle, nlo, seuil), a1 = MPL_S_INV(echelle, nhi, seuil)
  si explicite <> nul
    si explicite[1] <> nul
      a0 = explicite[1]
    finsi
    si explicite[2] <> nul
      a1 = explicite[2]
    finsi
  finsi
  && inversions
  si explicite = nul ou explicite[1] = nul ou explicite[2] = nul
    si A_ = "Y" et ax.y_inverse_auto = vrai
      locale t = a0
      a0 = a1
      a1 = t
    finsi
  finsi
  si (A_ = "X" et ax.x_inverse = vrai) ou (A_ = "Y" et ax.y_inverse = vrai)
    locale t = a0
    a0 = a1
    a1 = t
  finsi
retourner {a0, a1}

fonction MPL_MIN_POSITIF(a, A_)
  locale l = sisinon(A_ = "X", a.x, a.y)
  si l = nul et a.pts <> nul
    l = {}
    pour chaque p dans a.pts
      inserer(l, sisinon(A_ = "X", p[1], p[2]))
    suivant
  finsi
  si l = nul
    retourner nul
  finsi
  locale m = nul
  pour chaque v dans l
    si type(v) = "nombre" et v > 0 et (m = nul ou v < m)
      m = v
    finsi
  suivant
retourner m

&& ---------------------------------------------------------------- graduations

fonction MPL_GRADUATIONS_NETTES(a, b, nbins, couvrir, pas_entiers)
  && valeurs « rondes » (pas de 1, 2, 2.5, 5 × 10^k) entre a et b
  locale lo = min(a, b), hi = max(a, b)
  si hi = lo
    hi = lo + 1
  finsi
  nbins = max(1, nbins ou 9)
  locale brut = (hi - lo) / nbins
  locale mag = 10 ^ plancher(log(brut, 10))
  locale pas_ = 10 * mag
  pour chaque s dans {1, 2, 2.5, 5, 10}
    si pas_entiers et s = 2.5
      boucler
    finsi
    si s * mag >= brut * (1 - 1e-9)
      pas_ = s * mag
      sortir
    finsi
  suivant
  si pas_entiers et pas_ < 1
    pas_ = 1
  finsi
  locale k0 = 0, k1 = 0
  si couvrir
    k0 = plancher(lo / pas_ + 1e-9)
    k1 = plafond(hi / pas_ - 1e-9)
  sinon
    k0 = plafond(lo / pas_ - 1e-9)
    k1 = plancher(hi / pas_ + 1e-9)
  finsi
  locale dec = MPL_DECIMALES_PAS(pas_)
  locale r = {}
  pour k = k0 a k1
    inserer(r, arrondi(k * pas_, dec + 2))
  suivant
retourner r

fonction MPL_DECIMALES_PAS(p)
  pour d = 0 a 12
    locale v = p * 10 ^ d
    si abs(v - arrondi(v)) < 1e-6 * max(1, abs(v))
      retourner d
    finsi
  suivant
retourner 12

fonction MPL_NBINS(longueur, taille, horizontal)
  && nombre de classes selon la place disponible (comme MaxNLocator « auto »)
  locale n = longueur / (taille * sisinon(horizontal, 5.5, 3.2))
retourner max(2, min(9, plancher(n)))

fonction MPL_TICKS(ax, A_)
  && {maj = valeurs, mineurs, labels, offset} pour l'axe "X" ou "Y"
  locale echelle = sisinon(A_ = "X", ax.xscale, ax.yscale)
  locale v0 = sisinon(A_ = "X", ax.vx[1], ax.vy[1]), v1 = sisinon(A_ = "X", ax.vx[2], ax.vy[2])
  locale lo = min(v0, v1), hi = max(v0, v1)
  locale longueur = sisinon(A_ = "X", ax.box.w, ax.box.h)
  locale ts = MPL_TAILLE_POLICE(ax.tick[A_].labelsize ou MPL.rc[sisinon(A_ = "X", "xtick.labelsize", "ytick.labelsize")])
  locale fixe = sisinon(A_ = "X", ax.xticks, ax.yticks)
  locale noms = sisinon(A_ = "X", ax.xticklabels, ax.yticklabels)
  locale loc = ax.loc[A_]
  locale fmt = ax.fmt[A_]
  locale cat = ax.cat[A_]
  locale maj = {}
  locale mineurs = {}
  locale labels = nul
  locale offset = ""
  locale eps = (hi - lo) * 1e-9
  si fixe <> nul
    maj = fixe
    si noms <> nul
      labels = {}
      pour i = 1 a #maj
        inserer(labels, chaine(noms[i] ou ""))
      suivant
    finsi
  sinonsi cat <> nul et loc = nul
    pour i = 0 a #cat.noms - 1
      si i >= lo - eps et i <= hi + eps
        inserer(maj, i)
      finsi
    suivant
    labels = {}
    pour chaque v dans maj
      inserer(labels, cat.noms[v + 1])
    suivant
  sinonsi loc <> nul
    maj = MPL_LOCALISER(loc, lo, hi, echelle, longueur, ts, A_ = "X")
  sinonsi echelle = "log"
    locale d0 = plancher(log(lo, 10) + 1e-9), d1 = plafond(log(hi, 10) - 1e-9)
    locale nd = d1 - d0
    locale saut = max(1, plafond(nd / MPL_NBINS(longueur, ts, A_ = "X")))
    pour d = d0 a d1
      si mod(d, saut) = 0
        locale v = 10 ^ d
        si v >= lo * (1 - 1e-9) et v <= hi * (1 + 1e-9)
          inserer(maj, v)
        finsi
      finsi
      si saut = 1
        pour k = 2 a 9
          locale v = k * 10 ^ d
          si v >= lo et v <= hi
            inserer(mineurs, v)
          finsi
        suivant
      finsi
    suivant
    si #maj = 0
      && moins d'une décade : graduations linéaires
      maj = MPL_GRADUATIONS_NETTES(lo, hi, MPL_NBINS(longueur, ts, A_ = "X"), faux)
      fmt = fmt ou {genre = "scalaire"}
    finsi
  sinonsi echelle = "symlog"
    locale s = MPL_SEUIL(ax, A_)
    inserer(maj, 0)
    pour d = 0 a 30
      locale v = s * 10 ^ d
      si v > max(abs(lo), abs(hi)) * (1 + 1e-9)
        sortir
      finsi
      si v <= hi
        inserer(maj, v)
      finsi
      si -v >= lo
        inserer(maj, -v)
      finsi
    suivant
    trier(maj)
  sinon
    maj = MPL_GRADUATIONS_NETTES(lo, hi, MPL_NBINS(longueur, ts, A_ = "X"), faux)
  finsi
  && graduations secondaires
  si ax.minor[A_] et echelle <> "log"
    locale ml = ax.minloc[A_]
    si ml <> nul et ml.genre <> "autominor"
      mineurs = MPL_LOCALISER(ml, lo, hi, echelle, longueur, ts, A_ = "X")
    sinonsi #maj >= 2
      locale pas_ = maj[2] - maj[1]
      locale mant = pas_ / 10 ^ plancher(log(abs(pas_), 10) + 1e-9)
      locale nd = sisinon(ml <> nul et ml.n <> nul, ml.n, sisinon(abs(mant - 1) < 1e-6 ou abs(mant - 5) < 1e-6, 5, 4))
      locale sous = pas_ / nd
      locale k0 = plafond(lo / sous - 1e-9), k1 = plancher(hi / sous + 1e-9)
      pour k = k0 a k1
        locale v = k * sous
        si abs(v / pas_ - arrondi(v / pas_)) > 1e-6
          inserer(mineurs, v)
        finsi
      suivant
    finsi
  finsi
  si ax.minor[A_] = faux et echelle = "log" et A_ <> nul
    && matplotlib montre toujours les graduations secondaires des échelles log
  finsi
  locale mfix = sisinon(A_ = "X", ax.minticks_x, ax.minticks_y)
  si mfix <> nul
    mineurs = mfix
  finsi
  && garder ce qui est dans la vue
  locale dans = {}
  locale lbl_dans = {}
  pour i = 1 a #maj
    locale v = maj[i]
    si type(v) = "nombre" et v >= lo - eps et v <= hi + eps
      inserer(dans, v)
      si labels <> nul
        inserer(lbl_dans, labels[i])
      finsi
    finsi
  suivant
  si labels <> nul
    labels = lbl_dans
  finsi
  maj = dans
  && libellés
  si labels = nul
    locale r = MPL_FORMATER_TICKS(maj, fmt, echelle, ax, A_)
    labels = r.labels
    offset = r.offset
  finsi
retourner {maj = maj, mineurs = mineurs, labels = labels, offset = offset}

fonction MPL_LOCALISER(loc, lo, hi, echelle, longueur, ts, horizontal)
  locale r = {}
  faire cas
  cas loc.genre = "multiple"
    locale b = loc.base
    locale k0 = plafond((lo - loc.offset) / b - 1e-9), k1 = plancher((hi - loc.offset) / b + 1e-9)
    si k1 - k0 > 1000
      k1 = k0 + 1000
    finsi
    pour k = k0 a k1
      inserer(r, arrondi(k * b + loc.offset, MPL_DECIMALES_PAS(b) + 2))
    suivant
  cas loc.genre = "maxn"
    r = MPL_GRADUATIONS_NETTES(lo, hi, loc.nbins, faux, loc.entier)
  cas loc.genre = "fixe"
    r = loc.valeurs
  cas loc.genre = "lineaire"
    r = NP_LINSPACE(lo, hi, loc.n)
  cas loc.genre = "log"
    pour d = plancher(log(max(lo, 1e-300), 10)) a plafond(log(hi, 10))
      si loc.subs = nul
        inserer(r, 10 ^ d)
      sinon
        pour chaque s dans loc.subs
          inserer(r, s * 10 ^ d)
        suivant
      finsi
    suivant
  fincas
retourner r

&& ---------------------------------------------------------------- formats

fonction MPL_FORMATER_TICKS(vals, fmt, echelle, ax, A_)
  locale labels = {}
  locale offset = ""
  si fmt <> nul et type(fmt) = "chaine"
    fmt = {genre = "format", f = fmt}
  finsi
  si fmt <> nul et type(fmt) = "procedure"
    fmt = {genre = "fonction", f = fmt}
  finsi
  si fmt <> nul et fmt.genre <> "scalaire"
    pour i = 1 a #vals
      locale v = vals[i]
      locale s = ""
      faire cas
      cas fmt.genre = "format"
        s = FORMATER(v, fmt.f)
      cas fmt.genre = "fonction"
        s = chaine(appeler(fmt.f, v, i - 1))
      cas fmt.genre = "pourcent"
        locale d = fmt.d
        locale p = v / fmt.xmax * 100
        si d = nul
          d = 0
          si #vals >= 2
            d = max(0, MPL_DECIMALES_PAS(abs(vals[2] - vals[1]) / fmt.xmax * 100))
          finsi
          d = min(d, 4)
        finsi
        s = MPL_FIXE(p, d) + fmt.symbole
      cas fmt.genre = "ingenieur"
        s = MPL_INGENIEUR(v, fmt.d) + fmt.unite
      cas fmt.genre = "nul"
        s = ""
      cas fmt.genre = "fixe"
        s = chaine(fmt.valeurs[i] ou "")
      cas fmt.genre = "logmath"
        s = "$10^{" + chaine(arrondi(log(v, 10))) + "}$"
      fincas
      inserer(labels, MPL_MOINS(s))
    suivant
    retourner {labels = labels, offset = ""}
  finsi
  si echelle = "log"
    pour chaque v dans vals
      locale e = log(v, 10)
      si abs(e - arrondi(e)) < 1e-6
        inserer(labels, "$\\mathdefault{10^{" + MPL_MOINS(chaine(arrondi(e))) + "}}$")
      sinon
        inserer(labels, MPL_MOINS(MPL_GENERAL(v)))
      finsi
    suivant
    retourner {labels = labels, offset = ""}
  finsi
  && scalaire : notation scientifique au-delà de 1e6 ou en deçà de 1e-5 (rcParams axes.formatter.limits)
  locale mx = 0
  pour chaque v dans vals
    mx = max(mx, abs(v))
  suivant
  locale expo = 0
  si mx > 0
    locale e = plancher(log(mx, 10) + 1e-9)
    locale lims = MPL.rc["axes.formatter.limits"]
    si e >= lims[2] ou e <= lims[1]
      expo = e
    finsi
  finsi
  locale vs = {}
  pour chaque v dans vals
    inserer(vs, v / 10 ^ expo)
  suivant
  locale d = 0
  si #vs >= 2
    d = MPL_DECIMALES_PAS(abs(vs[2] - vs[1]))
    && toutes les valeurs doivent s'écrire exactement
    pour chaque v dans vs
      tantque d < 10 et abs(v * 10 ^ d - arrondi(v * 10 ^ d)) > 1e-6 * max(1, abs(v * 10 ^ d))
        d += 1
      fintantque
    suivant
  sinonsi #vs = 1
    d = min(6, MPL_DECIMALES_PAS(vs[1]))
  finsi
  pour chaque v dans vs
    inserer(labels, MPL_MOINS(MPL_FIXE(v, d)))
  suivant
  si expo <> 0
    offset = "$\\times\\mathdefault{10^{" + MPL_MOINS(chaine(expo)) + "}}$"
  finsi
retourner {labels = labels, offset = offset}

fonction MPL_MOINS(s)
  && signe moins typographique (rcParams axes.unicode_minus)
  si MPL_VRAI(MPL.rc["axes.unicode_minus"]) et commencepar(s, "-")
    retourner "−" + souschaine(s, 2)
  finsi
retourner s

fonction MPL_FIXE(v, d)
  && nombre avec d décimales exactement
  si d <= 0
    locale r = arrondi(v)
    si r = 0
      r = 0
    finsi
    retourner chaine(r, 1, 0)
  finsi
  locale r = arrondi(v, d)
  si r = 0
    r = 0
  finsi
retourner chaine(r, 1, d)

fonction MPL_GENERAL(v, prec)
  && format %g : prec chiffres significatifs, sans zéros inutiles
  prec = prec ou 6
  si v = 0
    retourner "0"
  finsi
  si v <> v
    retourner "nan"
  finsi
  locale e = plancher(log(abs(v), 10))
  && arrondi à prec chiffres
  locale r = arrondi(v / 10 ^ (e - prec + 1)) * 10 ^ (e - prec + 1)
  si r <> 0
    e = plancher(log(abs(r), 10) + 1e-12)
  finsi
  si e < -4 ou e >= prec
    locale m = r / 10 ^ e
    locale sm = MPL_SANS_ZEROS(MPL_FIXE(m, max(0, prec - 1)))
    retourner sm + "e" + sisinon(e < 0, "-", "+") + droite("0" + chaine(abs(e)), 2)
  finsi
retourner MPL_SANS_ZEROS(MPL_FIXE(r, max(0, prec - 1 - e)))

fonction MPL_SANS_ZEROS(s)
  si non contient(s, ".")
    retourner s
  finsi
  tantque finitpar(s, "0")
    s = gauche(s, #s - 1)
  fintantque
  si finitpar(s, ".")
    s = gauche(s, #s - 1)
  finsi
retourner s

fonction MPL_EXPO(v, d)
  && format %.de
  si v = 0
    retourner MPL_FIXE(0, d) + "e+00"
  finsi
  locale e = plancher(log(abs(v), 10))
  locale m = v / 10 ^ e
  si abs(arrondi(m, d)) >= 10
    m = m / 10
    e += 1
  finsi
retourner MPL_FIXE(m, d) + "e" + sisinon(e < 0, "-", "+") + droite("0" + chaine(abs(e)), 2)

fonction MPL_MILLIERS(s, sep)
  && 1234567.5 -> 1,234,567.5
  locale signe = ""
  si commencepar(s, "-")
    signe = "-"
    s = souschaine(s, 2)
  finsi
  locale ent = s, frac = ""
  locale p = position(".", s)
  si p > 0
    ent = gauche(s, p - 1)
    frac = souschaine(s, p)
  finsi
  locale r = ""
  locale n = #ent
  pour i = 1 a n
    r = r + souschaine(ent, i, 1)
    si i < n et mod(n - i, 3) = 0
      r = r + sep
    finsi
  suivant
retourner signe + r + frac

fonction MPL_INGENIEUR(v, d)
  si v = 0
    retourner "0 "
  finsi
  locale prefixes = {"y", "z", "a", "f", "p", "n", "µ", "m", "", "k", "M", "G", "T", "P", "E", "Z", "Y"}
  locale e = plancher(log(abs(v), 10) / 3 + 1e-9)
  e = max(-8, min(8, e))
  locale m = v / 10 ^ (3 * e)
  locale s = sisinon(d = nul, MPL_GENERAL(m, 4), MPL_FIXE(m, d))
retourner s + " " + prefixes[e + 9]

fonction FORMATER(v, f)
  && formats de Python : "%.2f", "%d", "%g", "%.1e", "%5.1f%%", "{:.2f}", "{x:,.0f}", "{:.0%}", "{x} €"
  si f = nul
    retourner MPL_GENERAL(v)
  finsi
  si type(f) = "procedure"
    retourner chaine(appeler(f, v))
  finsi
  locale p = position("{", f)
  si p > 0
    locale q = position("}", f)
    si q < p
      retourner f
    finsi
    locale dedans = souschaine(f, p + 1, q - p - 1)
    locale spec = ""
    locale dp = position(":", dedans)
    si dp > 0
      spec = souschaine(dedans, dp + 1)
    finsi
    retourner gauche(f, p - 1) + MPL_FORMAT_SPEC(v, spec) + FORMATER_RESTE(v, souschaine(f, q + 1))
  finsi
  && style printf
  locale i = 1
  locale r = ""
  tantque i <= #f
    locale ch = souschaine(f, i, 1)
    si ch = "%" et i < #f et souschaine(f, i + 1, 1) = "%"
      r = r + "%"
      i += 2
      boucler
    finsi
    si ch = "%"
      locale j = i + 1
      tantque j <= #f et position(souschaine(f, j, 1), "0123456789.+- ,") > 0
        j += 1
      fintantque
      locale conv = souschaine(f, j, 1)
      locale spec = souschaine(f, i + 1, j - i - 1) + conv
      r = r + MPL_FORMAT_SPEC(v, spec)
      i = j + 1
      boucler
    finsi
    r = r + ch
    i += 1
  fintantque
retourner r

fonction FORMATER_RESTE(v, f)
  si position("{", f) > 0
    retourner FORMATER(v, f)
  finsi
retourner f

fonction MPL_FORMAT_SPEC(v, spec)
  && spécification de format : [signe][largeur][,][.précision][type]
  si type(v) <> "nombre"
    retourner chaine(v)
  finsi
  locale t = droite(spec, 1)
  locale corps = spec
  si position(t, "fdeEgG%s") > 0 et #spec > 0
    corps = gauche(spec, #spec - 1)
  sinon
    t = ""
  finsi
  locale plus = commencepar(corps, "+")
  locale milliers = contient(corps, ",")
  locale prec = nul
  locale pp = position(".", corps)
  si pp > 0
    prec = nombre(souschaine(corps, pp + 1))
  finsi
  locale s = ""
  faire cas
  cas t = "f" ou t = "F"
    s = MPL_FIXE(v, prec ou 6)
  cas t = "d"
    s = MPL_FIXE(arrondi(v), 0)
  cas t = "e" ou t = "E"
    s = MPL_EXPO(v, prec ou 6)
  cas t = "%"
    s = MPL_FIXE(v * 100, prec ou 6) + "%"
  cas t = "g" ou t = "G"
    s = MPL_GENERAL(v, max(1, prec ou 6))
  cas t = "s"
    s = MPL_GENERAL(v)
  autrement
    si prec <> nul
      s = MPL_FIXE(v, prec)
    sinon
      s = MPL_GENERAL(v, 12)
    finsi
  fincas
  si milliers
    s = MPL_MILLIERS(s, ",")
  finsi
  si plus et v >= 0
    s = "+" + s
  finsi
retourner s
