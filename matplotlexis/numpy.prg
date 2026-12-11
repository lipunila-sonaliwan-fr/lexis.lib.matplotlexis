&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : petit « numpy » pour préparer les données des graphiques.
&&
&&   np = plt.numpy()
&&   x = np.linspace(0, 2 * pi(), 200)
&&   y = np.sin(x)                       && fonctions élément par élément (listes et grilles 2D)
&&   g = np.meshgrid(x, y)  -> g.x, g.y   (grilles)
&&   np.random_seed(1) ; np.randn(100) ; np.normal(0, 1, 500)
&&
&& Les opérations acceptent un nombre, une liste ou une liste de listes (grille).

fonction NUMPY()
  si MPL.np <> nul
    retourner MPL.np
  finsi
  locale t = {}
  t.linspace = @NP_LINSPACE
  t.arange = @NP_ARANGE
  t.logspace = @NP_LOGSPACE
  t.zeros = @NP_ZEROS
  t.ones = @NP_ONES
  t.full = @NP_FULL
  t.meshgrid = @NP_MESHGRID
  t.sin = @NP_SIN
  t.cos = @NP_COS
  t.tan = @NP_TAN
  t.arcsin = @NP_ARCSIN
  t.arccos = @NP_ARCCOS
  t.arctan = @NP_ARCTAN
  t.arctan2 = @NP_ARCTAN2
  t.sinh = @NP_SINH
  t.cosh = @NP_COSH
  t.tanh = @NP_TANH
  t.exp = @NP_EXP
  t.log = @NP_LOG
  t.log10 = @NP_LOG10
  t.log2 = @NP_LOG2
  t.sqrt = @NP_SQRT
  t.abs = @NP_ABS
  t.sign = @NP_SIGN
  t.floor = @NP_FLOOR
  t.ceil = @NP_CEIL
  t.round = @NP_ROUND
  t.square = @NP_SQUARE
  t.power = @NP_POWER
  t.add = @NP_ADD
  t.subtract = @NP_SUBTRACT
  t.multiply = @NP_MULTIPLY
  t.divide = @NP_DIVIDE
  t.maximum = @NP_MAXIMUM
  t.minimum = @NP_MINIMUM
  t.clip = @NP_CLIP
  t.where = @NP_WHERE
  t.apply = @NP_APPLY
  t.apply2 = @NP_APPLY2
  t.sum = @NP_SUM
  t.mean = @NP_MEAN
  t.median = @NP_MEDIAN
  t.std = @NP_STD
  t.var = @NP_VAR
  t.min = @NP_MIN
  t.max = @NP_MAX
  t.argmin = @NP_ARGMIN
  t.argmax = @NP_ARGMAX
  t.percentile = @NP_PERCENTILE
  t.quantile = @NP_QUANTILE
  t.cumsum = @NP_CUMSUM
  t.cumprod = @NP_CUMPROD
  t.diff = @NP_DIFF
  t.sort = @NP_SORT
  t.argsort = @NP_ARGSORT
  t.unique = @NP_UNIQUE
  t.concatenate = @NP_CONCATENATE
  t.flatten = @NP_FLATTEN
  t.transpose = @NP_TRANSPOSE
  t.reshape = @NP_RESHAPE
  t.histogram = @NP_HISTOGRAM
  t.convolve = @NP_CONVOLVE
  t.interp = @NP_INTERP
  t.polyfit = @NP_POLYFIT
  t.polyval = @NP_POLYVAL
  t.corrcoef = @NP_CORRCOEF
  t.shape = @NP_SHAPE
  t.take = @NP_TAKE
  t.random_seed = @NP_RANDOM_SEED
  t.seed = @NP_RANDOM_SEED
  t.rand = @NP_RAND
  t.randn = @NP_RANDN
  t.random = @NP_RAND
  t.normal = @NP_NORMAL
  t.uniform = @NP_UNIFORM
  t.randint = @NP_RANDINT
  t.choice = @NP_CHOICE
  t.poisson = @NP_POISSON
  t.exponential = @NP_EXPONENTIAL
  t.lognormal = @NP_LOGNORMAL
  t.shuffle = @NP_SHUFFLE
  t.multivariate_normal = @NP_MULTIVARIATE_NORMAL
  t.pi = pi()
  t.e = exp(1)
  t.nan = exp(1000) - exp(1000)
  t.inf = exp(1000)
  MPL.np = t
retourner t

&& ---------------------------------------------------------------- création

fonction NP_LINSPACE(debut, fin, n, avec_fin)
  n = n ou 50
  locale r = {}
  si n = 1
    retourner {debut}
  finsi
  locale div = sisinon(avec_fin = faux, n, n - 1)
  pour i = 0 a n - 1
    inserer(r, debut + (fin - debut) * i / div)
  suivant
retourner r

fonction NP_ARANGE(a, b, pas_)
  && arange(n), arange(a, b), arange(a, b, pas)
  si b = nul
    b = a
    a = 0
  finsi
  pas_ = pas_ ou 1
  locale r = {}
  locale n = plafond((b - a) / pas_ - 1e-12)
  pour i = 0 a n - 1
    inserer(r, a + i * pas_)
  suivant
retourner r

fonction NP_LOGSPACE(a, b, n)
  locale r = {}
  pour chaque v dans NP_LINSPACE(a, b, n ou 50)
    inserer(r, 10 ^ v)
  suivant
retourner r

fonction NP_FULL(forme, v)
  si type(forme) = "nombre"
    locale r = {}
    pour i = 1 a forme
      inserer(r, v)
    suivant
    retourner r
  finsi
  locale g = {}
  pour i = 1 a forme[1]
    inserer(g, NP_FULL(forme[2], v))
  suivant
retourner g

fonction NP_ZEROS(forme)
retourner NP_FULL(forme, 0)

fonction NP_ONES(forme)
retourner NP_FULL(forme, 1)

fonction NP_MESHGRID(x, y)
  && grilles X (lignes identiques) et Y (colonnes identiques) : {x, y}
  locale gx = {}, gy = {}
  pour chaque yv dans y
    locale lx = {}, ly = {}
    pour chaque xv dans x
      inserer(lx, xv)
      inserer(ly, yv)
    suivant
    inserer(gx, lx)
    inserer(gy, ly)
  suivant
retourner {x = gx, y = gy, X = gx, Y = gy}

&& ---------------------------------------------------------------- élément par élément

fonction NP_MAP(v, f)
  si type(v) = "table"
    locale r = {}
    pour chaque e dans v
      inserer(r, NP_MAP(e, f))
    suivant
    retourner r
  finsi
retourner appeler(f, v)

fonction NP_MAP2(a, b, f)
  && a et b : nombres, listes ou grilles (diffusion d'un nombre)
  si type(a) = "table" et type(b) = "table"
    locale r = {}
    pour i = 1 a min(#a, #b)
      inserer(r, NP_MAP2(a[i], b[i], f))
    suivant
    retourner r
  finsi
  si type(a) = "table"
    locale r = {}
    pour chaque e dans a
      inserer(r, NP_MAP2(e, b, f))
    suivant
    retourner r
  finsi
  si type(b) = "table"
    locale r = {}
    pour chaque e dans b
      inserer(r, NP_MAP2(a, e, f))
    suivant
    retourner r
  finsi
retourner appeler(f, a, b)

fonction NP_APPLY(f, v)
  && applique une fonction utilisateur @F à chaque élément
retourner NP_MAP(v, f)

fonction NP_APPLY2(f, a, b)
  && applique @F(a, b) élément par élément (grilles de meshgrid par exemple)
retourner NP_MAP2(a, b, f)

fonction NP_SIN(v)
retourner NP_MAP(v, @NPF_SIN)
fonction NPF_SIN(x)
retourner sin(x)
fonction NP_COS(v)
retourner NP_MAP(v, @NPF_COS)
fonction NPF_COS(x)
retourner cos(x)
fonction NP_TAN(v)
retourner NP_MAP(v, @NPF_TAN)
fonction NPF_TAN(x)
retourner tan(x)
fonction NP_ARCSIN(v)
retourner NP_MAP(v, @NPF_ARCSIN)
fonction NPF_ARCSIN(x)
retourner asin(x)
fonction NP_ARCCOS(v)
retourner NP_MAP(v, @NPF_ARCCOS)
fonction NPF_ARCCOS(x)
retourner acos(x)
fonction NP_ARCTAN(v)
retourner NP_MAP(v, @NPF_ARCTAN)
fonction NPF_ARCTAN(x)
retourner atan(x)
fonction NP_ARCTAN2(a, b)
retourner NP_MAP2(a, b, @NPF_ARCTAN2)
fonction NPF_ARCTAN2(a, b)
retourner atan(a, b)
fonction NP_SINH(v)
retourner NP_MAP(v, @NPF_SINH)
fonction NPF_SINH(x)
retourner (exp(x) - exp(-x)) / 2
fonction NP_COSH(v)
retourner NP_MAP(v, @NPF_COSH)
fonction NPF_COSH(x)
retourner (exp(x) + exp(-x)) / 2
fonction NP_TANH(v)
retourner NP_MAP(v, @NPF_TANH)
fonction NPF_TANH(x)
  si x > 20
    retourner 1
  finsi
  si x < -20
    retourner -1
  finsi
retourner (exp(2 * x) - 1) / (exp(2 * x) + 1)
fonction NP_EXP(v)
retourner NP_MAP(v, @NPF_EXP)
fonction NPF_EXP(x)
retourner exp(x)
fonction NP_LOG(v)
retourner NP_MAP(v, @NPF_LOG)
fonction NPF_LOG(x)
retourner log(x)
fonction NP_LOG10(v)
retourner NP_MAP(v, @NPF_LOG10)
fonction NPF_LOG10(x)
retourner log(x, 10)
fonction NP_LOG2(v)
retourner NP_MAP(v, @NPF_LOG2)
fonction NPF_LOG2(x)
retourner log(x, 2)
fonction NP_SQRT(v)
retourner NP_MAP(v, @NPF_SQRT)
fonction NPF_SQRT(x)
retourner racine(x)
fonction NP_ABS(v)
retourner NP_MAP(v, @NPF_ABS)
fonction NPF_ABS(x)
retourner abs(x)
fonction NP_SIGN(v)
retourner NP_MAP(v, @NPF_SIGN)
fonction NPF_SIGN(x)
retourner sisinon(x > 0, 1, sisinon(x < 0, -1, 0))
fonction NP_FLOOR(v)
retourner NP_MAP(v, @NPF_FLOOR)
fonction NPF_FLOOR(x)
retourner plancher(x)
fonction NP_CEIL(v)
retourner NP_MAP(v, @NPF_CEIL)
fonction NPF_CEIL(x)
retourner plafond(x)
fonction NP_ROUND(v, d)
  si type(v) = "table"
    locale r = {}
    pour chaque e dans v
      inserer(r, NP_ROUND(e, d))
    suivant
    retourner r
  finsi
retourner arrondi(v, d ou 0)
fonction NP_SQUARE(v)
retourner NP_MAP(v, @NPF_SQUARE)
fonction NPF_SQUARE(x)
retourner x * x
fonction NP_POWER(a, b)
retourner NP_MAP2(a, b, @NPF_POWER)
fonction NPF_POWER(a, b)
retourner a ^ b
fonction NP_ADD(a, b)
retourner NP_MAP2(a, b, @NPF_ADD)
fonction NPF_ADD(a, b)
retourner a + b
fonction NP_SUBTRACT(a, b)
retourner NP_MAP2(a, b, @NPF_SUBTRACT)
fonction NPF_SUBTRACT(a, b)
retourner a - b
fonction NP_MULTIPLY(a, b)
retourner NP_MAP2(a, b, @NPF_MULTIPLY)
fonction NPF_MULTIPLY(a, b)
retourner a * b
fonction NP_DIVIDE(a, b)
retourner NP_MAP2(a, b, @NPF_DIVIDE)
fonction NPF_DIVIDE(a, b)
retourner a / b
fonction NP_MAXIMUM(a, b)
retourner NP_MAP2(a, b, @NPF_MAXIMUM)
fonction NPF_MAXIMUM(a, b)
retourner max(a, b)
fonction NP_MINIMUM(a, b)
retourner NP_MAP2(a, b, @NPF_MINIMUM)
fonction NPF_MINIMUM(a, b)
retourner min(a, b)

fonction NP_CLIP(v, a, b)
  si type(v) = "table"
    locale r = {}
    pour chaque e dans v
      inserer(r, NP_CLIP(e, a, b))
    suivant
    retourner r
  finsi
retourner max(a, min(b, v))

fonction NP_WHERE(cond, a, b)
  && cond : liste de logiques ; a, b : listes ou nombres
  locale r = {}
  pour i = 1 a #cond
    locale va = sisinon(type(a) = "table", a[i], a)
    locale vb = sisinon(type(b) = "table", b[i], b)
    inserer(r, sisinon(cond[i], va, vb))
  suivant
retourner r

&& ---------------------------------------------------------------- réductions

fonction NP_FLATTEN(v)
  locale r = {}
  NP_APLATIR(v, r)
retourner r

procedure NP_APLATIR(v, r)
  si type(v) = "table"
    pour chaque e dans v
      NP_APLATIR(e, r)
    suivant
  sinon
    inserer(r, v)
  finsi
retourner

fonction NP_SUM(v)
  locale s = 0
  pour chaque e dans NP_FLATTEN(v)
    s += e
  suivant
retourner s

fonction NP_MEAN(v)
  locale l = NP_FLATTEN(v)
  si #l = 0
    retourner MPL_NAN()
  finsi
retourner NP_SUM(l) / #l

fonction NP_VAR(v, ddof)
  locale l = NP_FLATTEN(v)
  locale m = NP_MEAN(l)
  locale s = 0
  pour chaque e dans l
    s += (e - m) ^ 2
  suivant
retourner s / max(1, #l - (ddof ou 0))

fonction NP_STD(v, ddof)
retourner racine(NP_VAR(v, ddof))

fonction NP_MIN(v)
  locale l = NP_FLATTEN(v)
  locale m = l[1]
  pour chaque e dans l
    si e < m
      m = e
    finsi
  suivant
retourner m

fonction NP_MAX(v)
  locale l = NP_FLATTEN(v)
  locale m = l[1]
  pour chaque e dans l
    si e > m
      m = e
    finsi
  suivant
retourner m

fonction NP_ARGMIN(v)
  locale k = 1
  pour i = 2 a #v
    si v[i] < v[k]
      k = i
    finsi
  suivant
retourner k

fonction NP_ARGMAX(v)
  locale k = 1
  pour i = 2 a #v
    si v[i] > v[k]
      k = i
    finsi
  suivant
retourner k

fonction NP_SORT(v)
  locale r = copier(NP_FLATTEN(v))
  trier(r)
retourner r

fonction NP_ARGSORT(v)
  locale idx = {}
  pour i = 1 a #v
    inserer(idx, {i = i, v = v[i]})
  suivant
  trier(idx, @NP_CMP_V)
  locale r = {}
  pour chaque e dans idx
    inserer(r, e.i)
  suivant
retourner r

fonction NP_CMP_V(a, b)
retourner a.v < b.v

fonction NP_QUANTILE(v, q)
  && quantile par interpolation linéaire (méthode par défaut de numpy)
  si type(q) = "table"
    locale r = {}
    pour chaque e dans q
      inserer(r, NP_QUANTILE(v, e))
    suivant
    retourner r
  finsi
  locale s = NP_SORT(v)
  locale n = #s
  si n = 0
    retourner MPL_NAN()
  finsi
  locale pos = q * (n - 1)
  locale i = plancher(pos)
  si i >= n - 1
    retourner s[n]
  finsi
retourner s[i + 1] + (s[i + 2] - s[i + 1]) * (pos - i)

fonction NP_PERCENTILE(v, p)
  si type(p) = "table"
    locale r = {}
    pour chaque e dans p
      inserer(r, NP_QUANTILE(v, e / 100))
    suivant
    retourner r
  finsi
retourner NP_QUANTILE(v, p / 100)

fonction NP_MEDIAN(v)
retourner NP_QUANTILE(v, 0.5)

fonction NP_CUMSUM(v)
  locale r = {}
  locale s = 0
  pour chaque e dans v
    s += e
    inserer(r, s)
  suivant
retourner r

fonction NP_CUMPROD(v)
  locale r = {}
  locale s = 1
  pour chaque e dans v
    s = s * e
    inserer(r, s)
  suivant
retourner r

fonction NP_DIFF(v)
  locale r = {}
  pour i = 2 a #v
    inserer(r, v[i] - v[i - 1])
  suivant
retourner r

fonction NP_UNIQUE(v)
  locale s = NP_SORT(v)
  locale r = {}
  pour chaque e dans s
    si #r = 0 ou r[#r] <> e
      inserer(r, e)
    finsi
  suivant
retourner r

fonction NP_CONCATENATE(a, b, c, d)
  locale r = {}
  pour chaque l dans {a, b, c, d}
    si l <> nul
      pour chaque e dans l
        inserer(r, e)
      suivant
    finsi
  suivant
retourner r

fonction NP_TRANSPOSE(g)
  locale r = {}
  si #g = 0
    retourner r
  finsi
  pour j = 1 a #g[1]
    locale l = {}
    pour i = 1 a #g
      inserer(l, g[i][j])
    suivant
    inserer(r, l)
  suivant
retourner r

fonction NP_RESHAPE(v, lignes, colonnes)
  locale l = NP_FLATTEN(v)
  si colonnes = nul ou colonnes < 0
    colonnes = plafond(#l / lignes)
  finsi
  locale r = {}
  pour i = 0 a lignes - 1
    locale ligne = {}
    pour j = 1 a colonnes
      inserer(ligne, l[i * colonnes + j])
    suivant
    inserer(r, ligne)
  suivant
retourner r

fonction NP_SHAPE(v)
  si type(v) <> "table"
    retourner {}
  finsi
  si #v > 0 et type(v[1]) = "table"
    retourner {#v, #v[1]}
  finsi
retourner {#v}

fonction NP_TAKE(v, indices)
  locale r = {}
  pour chaque i dans indices
    inserer(r, v[i])
  suivant
retourner r

fonction NP_HISTOGRAM(v, bins, plage)
  && {counts, edges} ; bins : nombre de classes ou liste des bornes
  locale l = NP_FLATTEN(v)
  locale bords = {}
  si type(bins) = "table"
    bords = bins
  sinon
    bins = bins ou 10
    locale a = 0, b = 1
    si plage <> nul
      a = plage[1]
      b = plage[2]
    sinonsi #l > 0
      a = NP_MIN(l)
      b = NP_MAX(l)
    finsi
    si a = b
      a = a - 0.5
      b = b + 0.5
    finsi
    bords = NP_LINSPACE(a, b, bins + 1)
  finsi
  locale nb = #bords - 1
  locale c = NP_ZEROS(nb)
  locale a0 = bords[1], b0 = bords[#bords]
  locale uniforme = type(bins) <> "table"
  pour chaque x dans l
    si x >= a0 et x <= b0
      locale k = 0
      si uniforme
        k = min(nb, plancher((x - a0) / (b0 - a0) * nb) + 1)
      sinon
        k = nb
        pour i = 1 a nb
          si x < bords[i + 1]
            k = i
            sortir
          finsi
        suivant
      finsi
      c[k] += 1
    finsi
  suivant
retourner {counts = c, edges = bords, comptes = c, bornes = bords}

fonction NP_CONVOLVE(a, v, mode)
  && convolution (mode « full » par défaut, « same », « valid »)
  locale na = #a, nv = #v
  locale r = {}
  pour k = 1 a na + nv - 1
    locale s = 0
    pour j = max(1, k - na + 1) a min(k, nv)
      s += a[k - j + 1] * v[j]
    suivant
    inserer(r, s)
  suivant
  si mode = "same"
    locale deb = plancher((nv - 1) / 2)
    locale l = {}
    pour i = 1 a max(na, nv)
      inserer(l, r[i + deb])
    suivant
    retourner l
  finsi
  si mode = "valid"
    locale l = {}
    pour i = min(na, nv) a max(na, nv)
      inserer(l, r[i])
    suivant
    retourner l
  finsi
retourner r

fonction NP_INTERP(x, xp, fp)
  si type(x) = "table"
    locale r = {}
    pour chaque e dans x
      inserer(r, NP_INTERP(e, xp, fp))
    suivant
    retourner r
  finsi
  si x <= xp[1]
    retourner fp[1]
  finsi
  si x >= xp[#xp]
    retourner fp[#fp]
  finsi
  pour i = 1 a #xp - 1
    si x <= xp[i + 1]
      retourner fp[i] + (fp[i + 1] - fp[i]) * (x - xp[i]) / (xp[i + 1] - xp[i])
    finsi
  suivant
retourner fp[#fp]

fonction NP_POLYFIT(x, y, deg)
  && moindres carrés : coefficients du plus haut degré au terme constant (comme numpy)
  locale n = deg + 1
  locale m = {}
  pour i = 1 a n
    locale ligne = NP_ZEROS(n + 1)
    inserer(m, ligne)
  suivant
  pour k = 1 a #x
    locale p = {}
    pour j = 0 a 2 * deg
      inserer(p, x[k] ^ j)
    suivant
    pour i = 1 a n
      pour j = 1 a n
        m[i][j] += p[i + j - 1]
      suivant
      m[i][n + 1] += y[k] * p[i]
    suivant
  suivant
  && Gauss avec pivot partiel
  pour c = 1 a n
    locale piv = c
    pour r = c + 1 a n
      si abs(m[r][c]) > abs(m[piv][c])
        piv = r
      finsi
    suivant
    locale tmp = m[c]
    m[c] = m[piv]
    m[piv] = tmp
    pour r = 1 a n
      si r <> c et m[c][c] <> 0
        locale f = m[r][c] / m[c][c]
        pour j = c a n + 1
          m[r][j] -= f * m[c][j]
        suivant
      finsi
    suivant
  suivant
  locale coef = {}
  pour i = n a 1 pas -1
    inserer(coef, m[i][n + 1] / m[i][i])
  suivant
retourner coef

fonction NP_POLYVAL(p, x)
  si type(x) = "table"
    locale r = {}
    pour chaque e dans x
      inserer(r, NP_POLYVAL(p, e))
    suivant
    retourner r
  finsi
  locale s = 0
  pour chaque c dans p
    s = s * x + c
  suivant
retourner s

fonction NP_CORRCOEF(x, y)
  locale mx = NP_MEAN(x), my = NP_MEAN(y)
  locale sxy = 0, sxx = 0, syy = 0
  pour i = 1 a #x
    sxy += (x[i] - mx) * (y[i] - my)
    sxx += (x[i] - mx) ^ 2
    syy += (y[i] - my) ^ 2
  suivant
retourner sxy / racine(sxx * syy)

&& ---------------------------------------------------------------- hasard (reproductible)

procedure NP_RANDOM_SEED(g)
  MPL.hasard = max(1, mod(entier(g ou 1) * 7919 + 1, 2147483646))
  MPL.gauss_reserve = nul
retourner

fonction NP_U()
  && uniforme dans ]0, 1[ (Park et Miller)
  MPL.hasard = mod(16807 * MPL.hasard, 2147483647)
retourner MPL.hasard / 2147483647

fonction NP_G()
  && gaussienne centrée réduite (Box et Muller)
  si MPL.gauss_reserve <> nul
    locale g = MPL.gauss_reserve
    MPL.gauss_reserve = nul
    retourner g
  finsi
  locale u1 = NP_U(), u2 = NP_U()
  locale r = racine(-2 * log(u1))
  MPL.gauss_reserve = r * sin(2 * pi() * u2)
retourner r * cos(2 * pi() * u2)

fonction NP_TIRAGES(forme, f, a, b)
  si forme = nul
    retourner appeler(f, a, b)
  finsi
  si type(forme) = "table"
    si #forme = 1
      forme = forme[1]
    sinon
      locale g = {}
      pour i = 1 a forme[1]
        inserer(g, NP_TIRAGES(forme[2], f, a, b))
      suivant
      retourner g
    finsi
  finsi
  locale r = {}
  pour i = 1 a forme
    inserer(r, appeler(f, a, b))
  suivant
retourner r

fonction NP_RAND(n, m)
  && rand(n) ou rand(n, m) : uniformes dans [0, 1[
retourner NP_TIRAGES(sisinon(m = nul, n, {n, m}), @NPT_UNIF, 0, 1)

fonction NP_RANDN(n, m)
retourner NP_TIRAGES(sisinon(m = nul, n, {n, m}), @NPT_GAUSS, 0, 1)

fonction NP_NORMAL(moy, ecart, n)
retourner NP_TIRAGES(n, @NPT_GAUSS, moy ou 0, ecart ou 1)

fonction NP_UNIFORM(a, b, n)
retourner NP_TIRAGES(n, @NPT_UNIF, a ou 0, b ou 1)

fonction NP_RANDINT(a, b, n)
  && entiers dans [a, b[ ; randint(b, nul, n) : [0, b[
  si b = nul
    b = a
    a = 0
  finsi
retourner NP_TIRAGES(n, @NPT_ENTIER, a, b)

fonction NP_EXPONENTIAL(echelle, n)
retourner NP_TIRAGES(n, @NPT_EXPO, echelle ou 1, 0)

fonction NP_LOGNORMAL(moy, ecart, n)
retourner NP_TIRAGES(n, @NPT_LOGN, moy ou 0, ecart ou 1)

fonction NP_POISSON(lam, n)
retourner NP_TIRAGES(n, @NPT_POISSON, lam ou 1, 0)

fonction NPT_UNIF(a, b)
retourner a + (b - a) * NP_U()
fonction NPT_GAUSS(m, s)
retourner m + s * NP_G()
fonction NPT_ENTIER(a, b)
retourner a + min(b - a - 1, plancher(NP_U() * (b - a)))
fonction NPT_EXPO(e, z)
retourner -e * log(NP_U())
fonction NPT_LOGN(m, s)
retourner exp(m + s * NP_G())
fonction NPT_POISSON(lam, z)
  locale l = exp(-lam), k = 0, p = 1
  tantque vrai
    p = p * NP_U()
    si p <= l
      retourner k
    finsi
    k += 1
  fintantque
retourner k

fonction NP_CHOICE(v, n)
  si type(v) = "nombre"
    v = NP_ARANGE(v)
  finsi
  si n = nul
    retourner v[NPT_ENTIER(1, #v + 1)]
  finsi
  locale r = {}
  pour i = 1 a n
    inserer(r, v[NPT_ENTIER(1, #v + 1)])
  suivant
retourner r

fonction NP_SHUFFLE(v)
  pour i = #v a 2 pas -1
    locale j = NPT_ENTIER(1, i + 1)
    locale t = v[i]
    v[i] = v[j]
    v[j] = t
  suivant
retourner v

fonction NP_MULTIVARIATE_NORMAL(moy, cov, n)
  && couples (x, y) d'une loi normale à 2 dimensions : {x = {…}, y = {…}}
  locale a = racine(cov[1][1])
  locale b = cov[1][2] / a
  locale c = racine(max(0, cov[2][2] - b * b))
  locale xs = {}, ys = {}
  pour i = 1 a n
    locale z1 = NP_G(), z2 = NP_G()
    inserer(xs, moy[1] + a * z1)
    inserer(ys, moy[2] + b * z1 + c * z2)
  suivant
retourner {x = xs, y = ys}
