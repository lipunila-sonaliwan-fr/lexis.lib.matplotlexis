&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : textes (mesure, alignement, rotation) et notation mathématique ($…$).
&&
&& Le texte entre $ et $ suit la syntaxe TeX de matplotlib (mathtext) : lettres grecques
&& (\alpha … \Omega), exposants ^{…} et indices _{…}, \frac{a}{b}, \sqrt{x}, \sum, \int,
&& \infty, \pm, \times, \leq, \rightarrow, \mathrm{…}, \mathbf{…}, \sin, \log…
&& Dans une chaîne Lexis+, la barre oblique inverse s'écrit doublée : "$\\alpha^2$"
&& (ou dans une chaîne longue [[$\alpha^2$]]).
&&
&& Le rendu PNG et PDF passe par le moteur vectoriel de Lexis+ (polices Poppins, Lora,
&& DejaVu Sans Mono) ; les caractères absents de Poppins (grec, flèches…) sont écrits en
&& DejaVu Sans Mono. Le fichier SVG reste un SVG standard.

fonction MPL_SYMBOLES()
  si MPL.symboles <> nul
    retourner MPL.symboles
  finsi
  locale s = {}
  locale grec = {{"alpha", "α"}, {"beta", "β"}, {"gamma", "γ"}, {"delta", "δ"}, {"epsilon", "ϵ"}, {"varepsilon", "ε"}, ;
    {"zeta", "ζ"}, {"eta", "η"}, {"theta", "θ"}, {"vartheta", "ϑ"}, {"iota", "ι"}, {"kappa", "κ"}, {"lambda", "λ"}, ;
    {"mu", "μ"}, {"nu", "ν"}, {"xi", "ξ"}, {"pi", "π"}, {"varpi", "ϖ"}, {"rho", "ρ"}, {"varrho", "ϱ"}, {"sigma", "σ"}, ;
    {"varsigma", "ς"}, {"tau", "τ"}, {"upsilon", "υ"}, {"phi", "ϕ"}, {"varphi", "φ"}, {"chi", "χ"}, {"psi", "ψ"}, ;
    {"omega", "ω"}, {"Gamma", "Γ"}, {"Delta", "Δ"}, {"Theta", "Θ"}, {"Lambda", "Λ"}, {"Xi", "Ξ"}, {"Pi", "Π"}, ;
    {"Sigma", "Σ"}, {"Upsilon", "Υ"}, {"Phi", "Φ"}, {"Psi", "Ψ"}, {"Omega", "Ω"}}
  pour chaque g dans grec
    s[g[1]] = {g[2], vrai}
  suivant
  locale ops = {{"times", "×"}, {"cdot", "·"}, {"pm", "±"}, {"mp", "∓"}, {"div", "÷"}, {"leq", "≤"}, {"le", "≤"}, ;
    {"geq", "≥"}, {"ge", "≥"}, {"neq", "≠"}, {"ne", "≠"}, {"approx", "≈"}, {"equiv", "≡"}, {"sim", "∼"}, {"simeq", "≃"}, ;
    {"propto", "∝"}, {"infty", "∞"}, {"partial", "∂"}, {"nabla", "∇"}, {"sum", "∑"}, {"prod", "∏"}, {"int", "∫"}, ;
    {"oint", "∮"}, {"rightarrow", "→"}, {"to", "→"}, {"leftarrow", "←"}, {"gets", "←"}, {"Rightarrow", "⇒"}, ;
    {"Leftarrow", "⇐"}, {"leftrightarrow", "↔"}, {"Leftrightarrow", "⇔"}, {"uparrow", "↑"}, {"downarrow", "↓"}, ;
    {"mapsto", "↦"}, {"in", "∈"}, {"notin", "∉"}, {"subset", "⊂"}, {"supset", "⊃"}, {"subseteq", "⊆"}, {"cup", "∪"}, ;
    {"cap", "∩"}, {"forall", "∀"}, {"exists", "∃"}, {"emptyset", "∅"}, {"degree", "°"}, {"circ", "∘"}, {"bullet", "•"}, ;
    {"star", "⋆"}, {"ast", "∗"}, {"prime", "′"}, {"ldots", "…"}, {"cdots", "⋯"}, {"dots", "…"}, {"hbar", "ℏ"}, ;
    {"ell", "ℓ"}, {"Re", "ℜ"}, {"Im", "ℑ"}, {"aleph", "ℵ"}, {"angle", "∠"}, {"perp", "⊥"}, {"parallel", "∥"}, ;
    {"wedge", "∧"}, {"vee", "∨"}, {"neg", "¬"}, {"oplus", "⊕"}, {"otimes", "⊗"}, {"ll", "≪"}, {"gg", "≫"}, ;
    {"langle", "⟨"}, {"rangle", "⟩"}, {"lfloor", "⌊"}, {"rfloor", "⌋"}, {"lceil", "⌈"}, {"rceil", "⌉"}, ;
    {"%", "%"}, {"$", "$"}, {"_", "_"}, {"{", "{"}, {"}", "}"}, {"#", "#"}, {"&", "&"}, {"backslash", "\\"}, ;
    {"AA", "Å"}, {"euro", "€"}, {"checkmark", "✓"}, {"spadesuit", "♠"}, {"heartsuit", "♥"}, {"clubsuit", "♣"}, {"diamondsuit", "♦"}}
  pour chaque g dans ops
    s[g[1]] = {g[2], faux}
  suivant
  MPL.symboles = s
retourner s

fonction MPL_FONCTIONS_TEX()
retourner ENSEMBLE_MPL({"sin", "cos", "tan", "cot", "sec", "csc", "arcsin", "arccos", "arctan", "sinh", "cosh", "tanh", ;
  "log", "ln", "lg", "exp", "lim", "max", "min", "sup", "inf", "arg", "det", "dim", "deg", "gcd", "ker", "Pr", "mod"})

fonction ENSEMBLE_MPL(l)
  locale e = {}
  pour chaque m dans l
    e[m] = vrai
  suivant
retourner e

fonction MPL_HORS_POPPINS(ch)
  && caractère absent de Poppins : écrit en DejaVu Sans Mono
  locale c = code(ch)
  si c = nul
    retourner faux
  finsi
  si c >= 880 et c <= 1023
    retourner vrai
  finsi
  si c >= 8304 et c <= 8351
    retourner vrai
  finsi
  si c >= 8592 et c <= 8703
    retourner vrai
  finsi
  si c >= 8704 et c <= 8959
    retourner non contient({8722, 8734, 8730, 8804, 8805, 8776, 8747, 8721, 8706}, c)
  finsi
  si c >= 8448 et c <= 8527
    retourner vrai
  finsi
  si c >= 9632
    retourner vrai
  finsi
retourner faux

&& ---------------------------------------------------------------- découpage en morceaux (runs)

fonction MPL_RUNS(txt, taille, gras, famille)
  && morceaux {t, police, taille, dy, ital, gras} d'une ligne de texte
  locale runs = {}
  locale s = chaine(txt)
  locale morceaux = decouper(s, "$")
  si #morceaux < 3
    MPL_RUNS_TEXTE(runs, s, taille, 0, faux, gras, famille)
    retourner runs
  finsi
  pour i = 1 a #morceaux
    locale m = morceaux[i]
    si mod(i, 2) = 1
      si m <> ""
        MPL_RUNS_TEXTE(runs, m, taille, 0, faux, gras, famille)
      finsi
    sinon
      && notation mathématique ; tabulation et saut de ligne viennent d'un \t ou \n mal échappé
      m = remplacertexte(remplacertexte(m, car(9), "\\t"), car(10), "\\n")
      locale toks = MPL_TEX_JETONS(m)
      locale pos = {i = 1, op = vrai}
      MPL_TEX_GROUPE(runs, toks, pos, taille, 0, gras, famille, faux, "")
    finsi
  suivant
retourner runs

procedure MPL_RUNS_TEXTE(runs, s, taille, dy, ital, gras, famille)
  && texte ordinaire : séparé en morceaux Poppins / DejaVu selon les caractères
  locale cur = ""
  locale mono = faux
  pour chaque ch dans caracteres(s)
    locale m = MPL_HORS_POPPINS(ch) et famille <> "mono"
    si m <> mono et cur <> ""
      MPL_AJOUTER_RUN(runs, {t = cur, police = sisinon(mono, "mono", famille ou "sans"), taille = taille, dy = dy, ital = ital et non mono, gras = gras})
      cur = ""
    finsi
    mono = m
    cur = cur + ch
  suivant
  si cur <> ""
    MPL_AJOUTER_RUN(runs, {t = cur, police = sisinon(mono, "mono", famille ou "sans"), taille = taille, dy = dy, ital = ital et non mono, gras = gras})
  finsi
retourner

procedure MPL_AJOUTER_RUN(runs, r)
  && fusionne avec le morceau précédent s'il a le même style (moins d'éléments <text>)
  si #runs > 0
    locale p = runs[#runs]
    si p.police = r.police et p.taille = r.taille et p.dy = r.dy et p.ital = r.ital et p.gras = r.gras
      p.t = p.t + r.t
      retourner
    finsi
  finsi
  inserer(runs, r)
retourner

fonction MPL_TEX_JETONS(s)
  locale l = {}
  locale cs = caracteres(s)
  locale i = 1
  tantque i <= #cs
    locale ch = cs[i]
    si ch = "\\"
      locale j = i + 1
      locale nom = ""
      tantque j <= #cs et ((code(cs[j]) >= 65 et code(cs[j]) <= 90) ou (code(cs[j]) >= 97 et code(cs[j]) <= 122))
        nom = nom + cs[j]
        j += 1
      fintantque
      si nom = "" et j <= #cs
        nom = cs[j]
        j += 1
      finsi
      inserer(l, {g = "cmd", v = nom})
      i = j
      boucler
    finsi
    inserer(l, {g = "car", v = ch})
    i += 1
  fintantque
retourner l

procedure MPL_TEX_GROUPE(runs, toks, pos, taille, dy, gras, famille, droit, fin)
  && lit les jetons jusqu'à « fin » (} ou rien) et produit les morceaux
  locale sym = MPL_SYMBOLES()
  locale fct = MPL_FONCTIONS_TEX()
  tantque pos.i <= #toks
    locale t = toks[pos.i]
    pos.i += 1
    si t.g = "car" et t.v = "}" et fin = "}"
      retourner
    finsi
    si t.g = "car" et t.v = "{"
      pos.op = vrai
      MPL_TEX_GROUPE(runs, toks, pos, taille, dy, gras, famille, droit, "}")
      pos.op = faux
      boucler
    finsi
    si t.g = "car" et (t.v = "^" ou t.v = "_")
      locale haut = t.v = "^"
      locale ts = taille * 0.7
      locale d2 = dy + sisinon(haut, -0.42 * taille, 0.18 * taille)
      && ^\circ : degré
      si pos.i <= #toks et toks[pos.i].g = "cmd" et toks[pos.i].v = "circ" et haut
        pos.i += 1
        MPL_RUNS_TEXTE(runs, "°", taille, dy, faux, gras, famille)
        boucler
      finsi
      pos.op = vrai
      MPL_TEX_ARGUMENT(runs, toks, pos, ts, d2, gras, famille, droit)
      pos.op = faux
      boucler
    finsi
    si t.g = "car"
      locale c = t.v
      si c = " "
        && les espaces sont ignorés en mode mathématique (sauf \ ,)
        boucler
      finsi
      locale lettre = (code(c) >= 65 et code(c) <= 90) ou (code(c) >= 97 et code(c) <= 122)
      si c = "-"
        c = "−"
      finsi
      si position(c, "=<>") > 0 ou (position(c, "+−") > 0 et non pos.op)
        c = " " + c + " "
      finsi
      MPL_RUNS_TEXTE(runs, c, taille, dy, lettre et non droit, gras, famille)
      pos.op = position(c, "+−=<>(,") > 0
      boucler
    finsi
    && commandes
    locale v = t.v
    si sym[v] <> nul
      locale ital_g = sym[v][2] et minuscule(v) = v et non droit
      locale txt = sym[v][1]
      si contient({"times", "cdot", "pm", "mp", "leq", "le", "geq", "ge", "neq", "ne", "approx", "equiv", "rightarrow", "to", ;
                   "leftarrow", "Rightarrow", "leftrightarrow", "in", "subset", "propto", "sim", "div", "mapsto"}, v)
        txt = " " + txt + " "
      finsi
      MPL_RUNS_TEXTE(runs, txt, taille, dy, ital_g, gras, famille)
      pos.op = gauche(txt, 1) = " "
      boucler
    finsi
    si fct[v] <> nul
      locale suiv = sisinon(pos.i <= #toks, toks[pos.i], nul)
      && espace fine après sin, log… sauf devant ( ^ _
      si suiv <> nul et non (suiv.g = "car" et position(suiv.v, "(^_{[") > 0)
        MPL_RUNS_TEXTE(runs, v + " ", taille, dy, faux, gras, famille)
      sinon
        MPL_RUNS_TEXTE(runs, v, taille, dy, faux, gras, famille)
      finsi
      pos.op = faux
      boucler
    finsi
    faire cas
    cas v = "frac" ou v = "dfrac" ou v = "tfrac"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, droit)
      MPL_RUNS_TEXTE(runs, "/", taille, dy, faux, gras, famille)
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, droit)
    cas v = "sqrt"
      MPL_RUNS_TEXTE(runs, "√", taille, dy, faux, gras, famille)
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, droit)
    cas v = "mathrm" ou v = "text" ou v = "mathdefault" ou v = "operatorname" ou v = "rm" ou v = "mathsf"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, vrai)
    cas v = "mathbf" ou v = "bf" ou v = "boldsymbol"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, vrai, famille, vrai)
    cas v = "mathit" ou v = "it"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, faux)
    cas v = "mathtt" ou v = "texttt"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, "mono", vrai)
    cas v = "mathcal" ou v = "mathbb" ou v = "mathfrak" ou v = "overline" ou v = "hat" ou v = "bar" ou v = "vec" ou v = "tilde" ou v = "dot"
      MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, droit)
      si v = "vec"
        MPL_RUNS_TEXTE(runs, "→", taille * 0.55, dy - 0.55 * taille, faux, gras, famille)
      finsi
    cas v = "left" ou v = "right" ou v = "big" ou v = "Big" ou v = "displaystyle"
      && délimiteur suivant écrit tel quel
    cas v = "," ou v = ":" ou v = ">" ou v = ";" ou v = " "
      MPL_RUNS_TEXTE(runs, " ", taille, dy, faux, gras, famille)
    cas v = "quad" ou v = "qquad"
      MPL_RUNS_TEXTE(runs, "  ", taille, dy, faux, gras, famille)
    cas v = "!"
    autrement
      MPL_RUNS_TEXTE(runs, v, taille, dy, faux, gras, famille)
    fincas
  fintantque
retourner

procedure MPL_TEX_ARGUMENT(runs, toks, pos, taille, dy, gras, famille, droit)
  && argument : un groupe {…}, une commande ou un caractère
  si pos.i > #toks
    retourner
  finsi
  locale t = toks[pos.i]
  si t.g = "car" et t.v = "{"
    pos.i += 1
    MPL_TEX_GROUPE(runs, toks, pos, taille, dy, gras, famille, droit, "}")
    retourner
  finsi
  && un seul jeton
  locale sous = {t}
  pos.i += 1
  locale p2 = {i = 1, op = vrai}
  MPL_TEX_GROUPE(runs, sous, p2, taille, dy, gras, famille, droit, "")
retourner

&& ---------------------------------------------------------------- mesure

fonction MPL_POLICE_NOM(p)
  && famille transmise au moteur de rendu et au SVG
  si p = "mono"
    retourner "DejaVu Sans Mono"
  finsi
  si p = "serif"
    retourner "Lora"
  finsi
retourner "Poppins"

fonction MPL_POLICE_SVG(p)
  si p = "mono"
    retourner "DejaVu Sans Mono, monospace"
  finsi
  si p = "serif"
    retourner "Lora, DejaVu Serif, Georgia, serif"
  finsi
retourner "Poppins, DejaVu Sans, Arial, sans-serif"

fonction MPL_MESURE(t, police, taille, gras)
  si MPL.mode_rendu et MPL.echelle_texte <> nul et #t > 1
    && rendu PNG : le moteur place chaque glyphe au pixel entier ; on additionne les avances arrondies
    locale e = MPL.echelle_texte
    locale total = 0
    pour chaque ch dans caracteres(t)
      total += arrondi(MPL_MESURE_BRUTE(ch, police, taille, gras) * e)
    suivant
    retourner total / e
  finsi
retourner MPL_MESURE_BRUTE(t, police, taille, gras)

fonction MPL_MESURE_BRUTE(t, police, taille, gras)
  t = remplacertexte(t, " ", car(160))
  locale k = police + "|" + chaine(gras = vrai) + "|" + t
  locale m = MPL.mesures[k]
  si m = nul
    m = publication.mesurer(t, sisinon(police = "mono", "Mono", sisinon(police = "serif", "Lora", "Poppins")), 100, gras = vrai) / 100
    MPL.mesures[k] = m
  finsi
retourner m * taille

fonction MPL_FAMILLE()
  locale f = minuscule(chaine(MPL.rc["font.family"]))
  si contient(f, "mono")
    retourner "mono"
  finsi
  si contient(f, "serif") et non contient(f, "sans")
    retourner "serif"
  finsi
retourner "sans"

fonction MPL_TAILLE_TEXTE(txt, taille, gras)
  && {l, h} en points d'un texte (plusieurs lignes possibles)
  locale lignes = decouper(chaine(txt), car(10))
  locale lmax = 0
  pour chaque l dans lignes
    locale w = 0
    pour chaque r dans MPL_RUNS(l, taille, gras, MPL_FAMILLE())
      w += MPL_MESURE(r.t, r.police, r.taille, r.gras)
    suivant
    lmax = max(lmax, w)
  suivant
retourner {l = lmax, h = taille * (1.2 * #lignes - 0.2) + taille * 0.25, n = #lignes}

&& ---------------------------------------------------------------- émission SVG

fonction MPL_N(v)
  && nombre pour le SVG
  si v = nul ou v <> v
    retourner "0"
  finsi
  locale r = arrondi(v, 2)
  si r = 0
    retourner "0"
  finsi
retourner chaine(r)

fonction MPL_ESC(s)
retourner remplacertexte(remplacertexte(remplacertexte(s, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")

fonction MPL_SVG_TEXTE(parts, x, y, txt, o)
  && écrit un texte (ancre x, y en points) ; o = {taille, couleur, alpha, ha, va, rot, gras, ital, famille}
  && renvoie la boîte englobante {x0, y0, x1, y1}
  si txt = nul
    retourner nul
  finsi
  txt = chaine(txt)
  si txt = ""
    retourner nul
  finsi
  locale taille = o.taille ou 10
  locale ha = o.ha ou "left"
  locale va = o.va ou "baseline"
  locale rot = o.rot ou 0
  si rot = "vertical"
    rot = 90
  sinonsi rot = "horizontal"
    rot = 0
  finsi
  rot = MPL_NUM(rot)
  locale famille = o.famille ou MPL_FAMILLE()
  locale lignes = decouper(txt, car(10))
  locale nl = #lignes
  locale pas_ligne = taille * 1.2
  && largeur de chaque ligne
  locale lr = {}
  locale lmax = 0
  pour chaque l dans lignes
    locale runs = MPL_RUNS(l, taille, o.gras, famille)
    locale w = 0
    pour chaque r dans runs
      si MPL.mode_rendu et MPL.echelle_texte <> nul
        && le moteur PNG arrondit la taille des polices au pixel : on mesure à la taille réellement rendue
        r.taille = max(1, arrondi(r.taille * MPL.echelle_texte)) / MPL.echelle_texte
      finsi
      r.w = MPL_MESURE(r.t, r.police, r.taille, r.gras)
      w += r.w
    suivant
    inserer(lr, {runs = runs, w = w})
    lmax = max(lmax, w)
  suivant
  && position verticale de la première ligne de base, dans le repère du texte
  locale hauteur_bloc = pas_ligne * (nl - 1)
  locale b0 = 0
  faire cas
  cas va = "top"
    b0 = 0.76 * taille
  cas va = "center"
    b0 = 0.36 * taille - hauteur_bloc / 2
  cas va = "bottom"
    b0 = -0.24 * taille - hauteur_bloc
  cas va = "center_baseline"
    b0 = -hauteur_bloc / 2
  autrement
    b0 = -hauteur_bloc
  fincas
  locale a = sisinon(ha = "center", 0.5, sisinon(ha = "right", 1, 0))
  locale rad = -rot * pi() / 180
  locale cr = cos(rad), sr = sin(rad)
  si rot <> 0 et o.mode_rot = "default"
    && rotation_mode « default » de matplotlib : on aligne la boîte du texte TOURNÉ sur (x, y) selon ha / va
    locale mnx = nul, mxx = nul, mny = nul, mxy = nul
    pour chaque q dans {{-a * lmax, b0 - 0.76 * taille}, {(1 - a) * lmax, b0 - 0.76 * taille}, ;
                        {-a * lmax, b0 + hauteur_bloc + 0.24 * taille}, {(1 - a) * lmax, b0 + hauteur_bloc + 0.24 * taille}}
      locale qx = q[1] * cr - q[2] * sr, qy = q[1] * sr + q[2] * cr
      mnx = sisinon(mnx = nul, qx, min(mnx, qx))
      mxx = sisinon(mxx = nul, qx, max(mxx, qx))
      mny = sisinon(mny = nul, qy, min(mny, qy))
      mxy = sisinon(mxy = nul, qy, max(mxy, qy))
    suivant
    locale rx = sisinon(ha = "center", (mnx + mxx) / 2, sisinon(ha = "right", mxx, mnx))
    locale ry = mxy - 0.24 * taille * abs(cr)
    faire cas
    cas va = "top"
      ry = mny
    cas va = "center" ou va = "center_baseline"
      ry = (mny + mxy) / 2
    cas va = "bottom"
      ry = mxy
    fincas
    x = x - rx
    y = y - ry
  finsi
  locale couleur = MPL_COUL(o.couleur ou "black", o.alpha)
  si couleur = nul
    retourner nul
  finsi
  locale attr_c = ' fill="' + couleur.hex + '"' + sisinon(couleur.a < 1, ' fill-opacity="' + MPL_N(couleur.a) + '"', "")
  locale rendu = MPL.mode_rendu = vrai
  locale bx0 = nul, by0 = nul, bx1 = nul, by1 = nul
  pour li = 1 a nl
    locale lig_ = lr[li]
    && alignement des lignes entre elles (ha)
    locale dx = -a * lig_.w
    locale base = b0 + (li - 1) * pas_ligne
    pour chaque r dans lig_.runs
      locale ox = dx, oy = base + r.dy
      && le moteur de rendu supprime les espaces de tête : on les remplace par un décalage
      locale tt = r.t
      tantque #tt > 0 et gauche(tt, 1) = " "
        ox = ox + MPL_MESURE(" ", r.police, r.taille, r.gras)
        tt = droite(tt, #tt - 1)
      fintantque
      && point d'ancrage du morceau dans le repère de la figure
      locale px = x + ox * cr - oy * sr
      locale py = y + ox * sr + oy * cr
      locale style = ' font-family="' + MPL_POLICE_SVG(r.police) + '" font-size="' + MPL_N(r.taille) + '"' + ;
                     sisinon(r.gras ou o.gras = vrai, ' font-weight="bold"', "") + sisinon(r.ital ou o.ital = vrai, ' font-style="italic"', "")
      si rot = 0
        inserer(parts, '<text x="' + MPL_N(px) + '" y="' + MPL_N(py) + '"' + style + attr_c + '>' + MPL_ESC(remplacertexte(tt, " ", car(160))) + '</text>')
      sinonsi rendu
        && moteur de Lexis+ : pivot de rotation au milieu gauche de la boîte (voir MPL_ROT_RENDU)
        locale c = MPL_ROT_RENDU(px, py, r.w, r.taille, -rot)
        inserer(parts, '<text x="' + MPL_N(c[1]) + '" y="' + MPL_N(c[2]) + '"' + style + attr_c + ' transform="rotate(' + ;
                       MPL_N(-rot) + ' ' + MPL_N(c[1]) + ' ' + MPL_N(c[2]) + ')">' + MPL_ESC(remplacertexte(tt, " ", car(160))) + '</text>')
      sinon
        inserer(parts, '<text x="' + MPL_N(px) + '" y="' + MPL_N(py) + '"' + style + attr_c + ' transform="rotate(' + ;
                       MPL_N(-rot) + ' ' + MPL_N(px) + ' ' + MPL_N(py) + ')">' + MPL_ESC(remplacertexte(tt, " ", car(160))) + '</text>')
      finsi
      && boîte englobante (coins du morceau)
      pour chaque q dans {{ox, oy - 0.8 * r.taille}, {ox + r.w, oy - 0.8 * r.taille}, {ox, oy + 0.25 * r.taille}, {ox + r.w, oy + 0.25 * r.taille}}
        locale qx = x + q[1] * cr - q[2] * sr, qy = y + q[1] * sr + q[2] * cr
        si bx0 = nul
          bx0 = qx
          bx1 = qx
          by0 = qy
          by1 = qy
        sinon
          bx0 = min(bx0, qx)
          bx1 = max(bx1, qx)
          by0 = min(by0, qy)
          by1 = max(by1, qy)
        finsi
      suivant
      dx += r.w
    suivant
  suivant
retourner {x0 = bx0, y0 = by0, x1 = bx1, y1 = by1}

fonction MPL_ROT_RENDU(px, py, w, taille, ang)
  && Le moteur vectoriel de Lexis+ tourne un texte autour du milieu gauche de sa boîte
  && (à 0.45 corps au-dessus de la ligne de base, décalé d'une demi-largeur) et non autour
  && du point (x, y) comme le prévoit SVG : on déplace l'ancre pour obtenir le même résultat.
  locale kx = -0.5 * w, ky = -0.45 * taille
  locale r = ang * pi() / 180
  locale c = cos(r), s = sin(r)
retourner {px + c * kx - s * ky - kx, py + s * kx + c * ky - ky}

fonction MPL_BOITE_TEXTE(txt, taille, gras, ha, va, rot, x, y)
  && boîte englobante sans écrire (mise en page)
  locale p = {}
retourner MPL_SVG_TEXTE(p, x, y, txt, {taille = taille, gras = gras, ha = ha, va = va, rot = rot})
