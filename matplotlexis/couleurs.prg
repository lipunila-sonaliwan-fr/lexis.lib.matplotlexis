&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : couleurs, transparence, cartes de couleurs (colormaps) et normalisations.
&&
&& Une couleur s'écrit comme dans matplotlib :
&&   "red", "tab:blue", "C0".."C9" (cycle courant), "r" "g" "b" "c" "m" "y" "k" "w",
&&   "#1f77b4", "#1f77b480" (avec alpha), "#abc", "0.5" (niveau de gris),
&&   {0.1, 0.2, 0.5} ou {0.1, 0.2, 0.5, 0.8} (composantes de 0 à 1), "none".

fonction MPL_RGB(spec)
  && {r, g, b (0..255), a (0..1)} ou nul (« none »)
  si spec = nul
    retourner nul
  finsi
  si type(spec) = "table"
    si #spec >= 3
      retourner {r = MPL_OCTET(spec[1] * 255), g = MPL_OCTET(spec[2] * 255), b = MPL_OCTET(spec[3] * 255), ;
                 a = sisinon(#spec >= 4, spec[4], 1)}
    finsi
    si spec.r <> nul
      retourner spec
    finsi
    retourner nul
  finsi
  locale s = minuscule(rogner(chaine(spec)))
  si s = "none" ou s = ""
    retourner nul
  finsi
  si commencepar(s, "#")
    retourner MPL_HEX_RGB(s)
  finsi
  && cycle : C0, C1…
  si #s >= 2 et gauche(s, 1) = "c" et nombre(souschaine(s, 2)) <> nul
    locale cyc = MPL_CYCLE()
    locale i = entier(nombre(souschaine(s, 2)))
    retourner MPL_RGB(cyc[mod(i, #cyc) + 1])
  finsi
  && niveau de gris « 0.5 »
  locale g = nombre(s)
  si g <> nul
    retourner {r = MPL_OCTET(g * 255), g = MPL_OCTET(g * 255), b = MPL_OCTET(g * 255), a = 1}
  finsi
  locale noms = MPL.couleurs
  si commencepar(s, "xkcd:")
    s = souschaine(s, 6)
  finsi
  locale h = noms[s]
  si h = nul
    && « tab:blue » écrit « tab blue », « dark blue » pour « darkblue »
    h = noms[remplacertexte(s, " ", "")]
  finsi
  si h = nul
    retourner {r = 0, g = 0, b = 0, a = 1}
  finsi
retourner MPL_HEX_RGB(h)

fonction MPL_OCTET(v)
retourner max(0, min(255, arrondi(v)))

fonction MPL_HEX_RGB(s)
  locale h = souschaine(s, 2)
  si #h = 3 ou #h = 4
    locale l = {}
    pour chaque ch dans caracteres(h)
      inserer(l, ch + ch)
    suivant
    h = joindre(l, "")
  finsi
  locale r = {r = MPL_HEX2(souschaine(h, 1, 2)), g = MPL_HEX2(souschaine(h, 3, 2)), b = MPL_HEX2(souschaine(h, 5, 2)), a = 1}
  si #h >= 8
    r.a = MPL_HEX2(souschaine(h, 7, 2)) / 255
  finsi
retourner r

fonction MPL_HEX2(s)
  locale chiffres = "0123456789abcdef"
  locale a = position(minuscule(gauche(s, 1)), chiffres) - 1
  locale b = position(minuscule(droite(s, 1)), chiffres) - 1
retourner max(0, a) * 16 + max(0, b)

fonction MPL_HEX(c)
  && "#rrggbb" d'une couleur {r, g, b}
  si c = nul
    retourner "none"
  finsi
retourner "#" + MPL_2HEX(c.r) + MPL_2HEX(c.g) + MPL_2HEX(c.b)

fonction MPL_2HEX(v)
  locale chiffres = "0123456789abcdef"
  locale n = MPL_OCTET(v)
retourner souschaine(chiffres, entier(n / 16) + 1, 1) + souschaine(chiffres, mod(n, 16) + 1, 1)

fonction MPL_COUL(spec, alpha)
  && couleur prête pour le SVG : {hex, a} ; alpha remplace celui de la couleur s'il est donné
  locale c = MPL_RGB(spec)
  si c = nul
    retourner nul
  finsi
  locale a = c.a
  si alpha <> nul
    a = alpha * sisinon(c.a < 1, c.a, 1)
  finsi
retourner {hex = MPL_HEX(c), a = a, r = c.r, g = c.g, b = c.b}

fonction MPL_MELANGE(c1, c2, t)
  && couleur entre c1 et c2 (tables {r, g, b})
retourner {r = c1.r + (c2.r - c1.r) * t, g = c1.g + (c2.g - c1.g) * t, b = c1.b + (c2.b - c1.b) * t, a = 1}

fonction MPL_LUMINANCE(c)
retourner (0.299 * c.r + 0.587 * c.g + 0.114 * c.b) / 255

fonction MPL_CYCLE()
  locale c = MPL.rc["axes.prop_cycle"]
  si type(c) = "chaine"
    c = decouper(c, " ")
  finsi
retourner c

&&
&& Cartes de couleurs
&&

fonction COLORMAPS()
  && noms des cartes disponibles (plt.colormaps())
  locale l = {}
  pour chaque k, v dans MPL.cartes
    inserer(l, k)
  suivant
  trier(l)
retourner l

fonction GET_CMAP(nom, n)
  && carte de couleurs par son nom ("viridis", "RdBu_r"…) ; n : nombre de niveaux (carte discrète)
  si type(nom) = "table"
    retourner nom
  finsi
  si nom = nul
    nom = MPL.rc["image.cmap"]
  finsi
  locale s = minuscule(nom)
  locale inverse = faux
  si finitpar(s, "_r")
    inverse = vrai
    s = gauche(s, #s - 2)
  finsi
  locale d = MPL.cartes[s]
  si d = nul
    d = MPL.cartes["viridis"]
  finsi
  locale pts = {}
  pour chaque h dans decouper(d.c, " ")
    inserer(pts, MPL_HEX_RGB(h))
  suivant
  si inverse
    locale r = {}
    pour i = #pts a 1 pas -1
      inserer(r, pts[i])
    suivant
    pts = r
  finsi
  locale cm = {nom = nom, genre = d.genre, pts = pts, n = n, sous = nul, dessus = nul, mauvais = nul}
  fixermetatable(cm, MPL.mt_carte)
retourner cm

fonction LINEARSEGMENTEDCOLORMAP_FROM_LIST(nom, couleurs, n)
  && carte continue à partir d'une liste de couleurs (LinearSegmentedColormap.from_list)
  locale pts = {}
  pour chaque c dans couleurs
    inserer(pts, MPL_RGB(c))
  suivant
  locale cm = {nom = nom, genre = "continue", pts = pts, n = n}
  fixermetatable(cm, MPL.mt_carte)
retourner cm

fonction LISTEDCOLORMAP(couleurs, nom)
  && carte discrète (ListedColormap)
  locale pts = {}
  pour chaque c dans couleurs
    inserer(pts, MPL_RGB(c))
  suivant
  locale cm = {nom = nom ou "listed", genre = "qualitative", pts = pts}
  fixermetatable(cm, MPL.mt_carte)
retourner cm

fonction MPL_CARTE_RGB(cm, t)
  && couleur {r, g, b} pour t dans [0, 1]
  si t = nul
    retourner MPL_RGB(cm.mauvais ou "none") ou {r = 255, g = 255, b = 255, a = 0}
  finsi
  si t < 0 et cm.sous <> nul
    retourner MPL_RGB(cm.sous)
  finsi
  si t > 1 et cm.dessus <> nul
    retourner MPL_RGB(cm.dessus)
  finsi
  t = max(0, min(1, t))
  locale pts = cm.pts
  locale np = #pts
  si cm.n <> nul et cm.n >= 1
    && carte discrète à n niveaux
    t = min(cm.n - 1, plancher(t * cm.n)) / max(1, cm.n - 1)
  finsi
  si cm.genre = "qualitative"
    locale i = min(np, plancher(t * np) + 1)
    si cm.n <> nul
      i = min(np, arrondi(t * (cm.n - 1)) + 1)
    finsi
    retourner pts[i]
  finsi
  locale x = t * (np - 1)
  locale i = plancher(x)
  si i >= np - 1
    retourner pts[np]
  finsi
retourner MPL_MELANGE(pts[i + 1], pts[i + 2], x - i)

fonction MPL_CARTE_HEX(cm, t)
retourner MPL_HEX(MPL_CARTE_RGB(cm, t))

fonction CARTE_APPELER(cm, t)
  && cm:couleur(t) -> "#rrggbb" ; t peut être une liste
  si type(t) = "table"
    locale r = {}
    pour chaque v dans t
      inserer(r, MPL_CARTE_HEX(cm, v))
    suivant
    retourner r
  finsi
retourner MPL_CARTE_HEX(cm, t)

fonction CARTE_REVERSED(cm)
  locale pts = {}
  pour i = #cm.pts a 1 pas -1
    inserer(pts, cm.pts[i])
  suivant
  locale r = {nom = cm.nom + "_r", genre = cm.genre, pts = pts, n = cm.n}
  fixermetatable(r, MPL.mt_carte)
retourner r

fonction CARTE_RESAMPLED(cm, n)
  locale r = copier(cm)
  r.n = n
  fixermetatable(r, MPL.mt_carte)
retourner r

procedure CARTE_SET_UNDER(cm, c)
  cm.sous = c
retourner

procedure CARTE_SET_OVER(cm, c)
  cm.dessus = c
retourner

procedure CARTE_SET_BAD(cm, c)
  cm.mauvais = c
retourner

&&
&& Normalisations : Normalize, LogNorm, TwoSlopeNorm, BoundaryNorm, PowerNorm
&&

fonction NORMALIZE(vmin, vmax)
retourner {genre = "lin", vmin = vmin, vmax = vmax}

fonction LOGNORM(vmin, vmax)
retourner {genre = "log", vmin = vmin, vmax = vmax}

fonction TWOSLOPENORM(vcenter, vmin, vmax)
retourner {genre = "deux", centre = vcenter, vmin = vmin, vmax = vmax}

fonction POWERNORM(gamma, vmin, vmax)
retourner {genre = "puissance", gamma = gamma, vmin = vmin, vmax = vmax}

fonction BOUNDARYNORM(bornes, ncolors)
retourner {genre = "bornes", bornes = bornes, n = ncolors, vmin = bornes[1], vmax = bornes[#bornes]}

fonction MPL_NORME(nm, v)
  && v ramené dans [0, 1] (nul si v n'est pas un nombre)
  si v = nul ou type(v) <> "nombre" ou v <> v
    retourner nul
  finsi
  locale a = nm.vmin, b = nm.vmax
  faire cas
  cas nm.genre = "log"
    si v <= 0
      retourner nul
    finsi
    retourner (log(v, 10) - log(a, 10)) / max(1e-300, log(b, 10) - log(a, 10))
  cas nm.genre = "deux"
    locale c = nm.centre
    si v < c
      retourner 0.5 * (v - a) / max(1e-300, c - a)
    finsi
    retourner 0.5 + 0.5 * (v - c) / max(1e-300, b - c)
  cas nm.genre = "puissance"
    locale x = (v - a) / max(1e-300, b - a)
    retourner max(0, x) ^ nm.gamma
  cas nm.genre = "bornes"
    locale bs = nm.bornes
    pour i = 1 a #bs - 1
      si v >= bs[i] et v < bs[i + 1]
        retourner (i - 0.5) / (#bs - 1)
      finsi
    suivant
    retourner sisinon(v < bs[1], -0.01, 1.01)
  fincas
  si b = a
    retourner 0.5
  finsi
retourner (v - a) / (b - a)

fonction MPL_NORME_INVERSE(nm, t)
  locale a = nm.vmin, b = nm.vmax
  faire cas
  cas nm.genre = "log"
    retourner 10 ^ (log(a, 10) + t * (log(b, 10) - log(a, 10)))
  cas nm.genre = "deux"
    si t < 0.5
      retourner a + (nm.centre - a) * t * 2
    finsi
    retourner nm.centre + (b - nm.centre) * (t - 0.5) * 2
  cas nm.genre = "puissance"
    retourner a + (b - a) * t ^ (1 / nm.gamma)
  fincas
retourner a + (b - a) * t
