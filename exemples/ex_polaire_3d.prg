&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : coordonnées polaires et graphiques 3D.

procedure EX_POLAIRE
  && Courbes polaires : rosace et spirale
  locale t = np.linspace(0, 2 * pi(), 400)
  locale rose = np.abs(np.cos(np.multiply(4, t)))
  locale r = plt.subplots(1, 2, {figsize = {9, 4.5}, subplot_kw = {projection = "polar"}})
  r.axs[1][1]:plot(t, rose, "C3", {lw = 2})
  r.axs[1][1]:set_title("Rosace |cos 4θ|")
  locale t2 = np.linspace(0, 6 * pi(), 600)
  r.axs[1][2]:plot(t2, np.divide(t2, 6 * pi()), "C0")
  r.axs[1][2]:set_theta_zero_location("N")
  r.axs[1][2]:set_theta_direction(-1)
  r.axs[1][2]:set_title("Spirale (zéro au nord, sens horaire)")
retourner

procedure EX_RADAR
  && Diagramme en radar (côtés droits entre les axes)
  locale crit = {"vitesse", "fiabilité", "confort", "sécurité", "prix", "autonomie"}
  locale a = {4, 3, 5, 4, 2, 3}, b = {3, 5, 3, 4, 4, 4}
  locale n = #crit
  locale ang = {}
  pour i = 0 a n - 1
    inserer(ang, 2 * pi() * i / n)
  suivant
  locale r = plt.subplots({figsize = {6.5, 6}, subplot_kw = {projection = "polar"}})
  locale ax = r.ax
  pour chaque s dans {{a, "modèle A", "C0"}, {b, "modèle B", "C1"}}
    locale contour = COTES_DROITS(ang, s[1])
    ax:plot(contour.t, contour.r, {color = s[3], label = s[2]})
    ax:fill(contour.t, contour.r, {color = s[3], alpha = 0.25})
    ax:plot(ang, s[1], "o", {color = s[3]})
  suivant
  locale degres = {}
  pour chaque v dans ang
    inserer(degres, v * 180 / pi())
  suivant
  ax:set_thetagrids(degres, crit)
  ax:set_rlim(0, 5)
  ax:legend({loc = "upper right", bbox_to_anchor = {1.2, 1.12}})
  ax:set_title("Comparaison (radar)")
retourner

fonction COTES_DROITS(angles, valeurs)
  && en polaire, matplotlib relie les points par des arcs : on échantillonne des segments droits
  locale t = {}, rr = {}
  locale n = #angles
  pour i = 1 a n
    locale j = mod(i, n) + 1
    locale x0 = valeurs[i] * cos(angles[i]), y0 = valeurs[i] * sin(angles[i])
    locale x1 = valeurs[j] * cos(angles[j]), y1 = valeurs[j] * sin(angles[j])
    pour k = 0 a 19
      locale u = k / 20
      locale px = x0 + (x1 - x0) * u, py = y0 + (y1 - y0) * u
      locale th = atan(py, px)
      && angles continus (pas de saut de 2π qui ferait un tour complet)
      si #t > 0
        tantque th - t[#t] > pi()
          th = th - 2 * pi()
        fintantque
        tantque t[#t] - th > pi()
          th = th + 2 * pi()
        fintantque
      finsi
      inserer(t, th)
      inserer(rr, racine(px * px + py * py))
    suivant
  suivant
  inserer(t, t[1] + 2 * pi())
  inserer(rr, rr[1])
retourner {t = t, r = rr}

procedure EX_BARRES_POLAIRES
  && Barres en coordonnées polaires (rose des vents fictive)
  np.seed(19680801)
  locale n = 16
  locale theta = np.linspace(0, 2 * pi(), n + 1)
  locale rayons = np.multiply(10, np.rand(n))
  locale largeur = 2 * pi() / n * 0.9
  locale cm = plt.get_cmap("viridis")
  locale cs = {}, th = {}
  pour i = 1 a n
    inserer(cs, cm:couleur(rayons[i] / 10))
    inserer(th, theta[i])
  suivant
  locale r = plt.subplots({figsize = {6, 6}, subplot_kw = {projection = "polar"}})
  r.ax:bar(th, rayons, largeur, {color = cs, alpha = 0.85, edgecolor = "white"})
  r.ax:set_title("Barres polaires")
retourner

fonction ONDE(x, y)
  locale d = racine(x * x + y * y)
retourner sin(d) / max(0.0001, d) * 2

procedure EX_SURFACE_3D
  && Surface 3D colorée (plot_surface)
  locale x = np.linspace(-8, 8, 40), y = np.linspace(-8, 8, 40)
  locale g = np.meshgrid(x, y)
  locale z = np.apply2(@ONDE, g.x, g.y)
  locale fig = plt.figure({figsize = {7, 5.5}})
  locale ax = fig:add_subplot(1, 1, 1, {projection = "3d"})
  locale s = ax:plot_surface(g.x, g.y, z, {cmap = "coolwarm"})
  fig:colorbar(s, {shrink = 0.6, label = "z"})
  ax:set_xlabel("x")
  ax:set_ylabel("y")
  ax:set_zlabel("z")
  ax:set_title("plot_surface : sinus cardinal radial")
retourner

procedure EX_FILAIRE_3D
  && Surface ombrée d'une couleur et grille filaire
  locale x = np.linspace(-2, 2, 30), y = np.linspace(-2, 2, 30)
  locale g = np.meshgrid(x, y)
  locale z = {}
  pour i = 1 a #y
    locale l = {}
    pour j = 1 a #x
      locale a = g.x[i][j], b = g.y[i][j]
      inserer(l, a * exp(-a * a - b * b))
    suivant
    inserer(z, l)
  suivant
  locale fig = plt.figure({figsize = {10, 4.5}})
  locale ax1 = fig:add_subplot(1, 2, 1, {projection = "3d"})
  ax1:plot_surface(g.x, g.y, z, {color = "C1"})
  ax1:set_title("surface ombrée")
  locale ax2 = fig:add_subplot(1, 2, 2, {projection = "3d"})
  ax2:plot_wireframe(g.x, g.y, z, {rstride = 2, cstride = 2, color = "C0", linewidth = 0.8})
  ax2:view_init(35, -45)
  ax2:set_title("plot_wireframe")
retourner

procedure EX_NUAGE_3D
  && Nuage de points 3D coloré
  np.seed(42)
  locale n = 300
  locale xs = {}, ys = {}, zs = {}
  pour i = 1 a n
    locale t = np.uniform(0, 4 * pi())
    locale r_ = np.normal(1, 0.08)
    inserer(xs, r_ * cos(t) * (1 + 0.1 * t))
    inserer(ys, r_ * sin(t) * (1 + 0.1 * t))
    inserer(zs, t / 4 + np.normal(0, 0.1))
  suivant
  locale fig = plt.figure({figsize = {6.5, 5.5}})
  locale ax = fig:add_subplot(1, 1, 1, {projection = "3d"})
  locale sc = ax:scatter(xs, ys, zs, {c = zs, cmap = "viridis", s = 18})
  fig:colorbar(sc, {shrink = 0.6, label = "hauteur"})
  ax:set_title("scatter 3D (hélice bruitée)")
retourner

procedure EX_BARRES_3D
  && Pavés 3D (bar3d)
  locale xs = {}, ys = {}, hs = {}, cs = {}
  pour i = 0 a 3
    pour j = 0 a 4
      inserer(xs, i)
      inserer(ys, j)
      inserer(hs, 1 + mod(i * 7 + j * 3, 9))
      inserer(cs, "C" + chaine(i))
    suivant
  suivant
  locale fig = plt.figure({figsize = {7, 5.5}})
  locale ax = fig:add_subplot(1, 1, 1, {projection = "3d"})
  ax:bar3d(xs, ys, np.zeros(#xs), 0.6, 0.6, hs, {color = cs})
  ax:set_xlabel("trimestre")
  ax:set_ylabel("région")
  ax:set_zlabel("ventes")
  ax:set_title("bar3d")
retourner

procedure EX_COURBE_3D
  && Courbe paramétrique 3D (plot avec x, y, z)
  locale t = np.linspace(-4 * pi(), 4 * pi(), 400)
  locale z = np.linspace(-2, 2, 400)
  locale x = {}, y = {}
  pour i = 1 a #t
    locale r_ = z[i] ^ 2 + 1
    inserer(x, r_ * sin(t[i]))
    inserer(y, r_ * cos(t[i]))
  suivant
  locale fig = plt.figure({figsize = {6.5, 5.5}})
  locale ax = fig:add_subplot(1, 1, 1, {projection = "3d"})
  ax:plot(x, y, z, {label = "courbe paramétrique", lw = 1.8})
  ax:legend()
  ax:set_title("plot 3D")
retourner
