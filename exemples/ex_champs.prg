&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : images, contours, champs de vecteurs.

fonction BOSSES(x, y)
  && surface de démonstration (deux gaussiennes)
retourner exp(-(x * x + y * y)) - 0.7 * exp(-((x - 1.2) ^ 2 + (y - 0.8) ^ 2) * 2)

procedure EX_CARTE_CHALEUR
  && imshow d'une matrice annotée (« heatmap »)
  locale legumes = {"concombre", "tomate", "laitue", "asperge", "pomme de terre", "blé", "orge"}
  locale fermes = {"Ferme A", "Ferme B", "Ferme C", "Ferme D", "Ferme E", "Ferme F", "Ferme G"}
  locale rec = {{0.8, 2.4, 2.5, 3.9, 0.0, 4.0, 0.0}, {2.4, 0.0, 4.0, 1.0, 2.7, 0.0, 0.0}, {1.1, 2.4, 0.8, 4.3, 1.9, 4.4, 0.0}, ;
                {0.6, 0.0, 0.3, 0.0, 3.1, 0.0, 0.0}, {0.7, 1.7, 0.6, 2.6, 2.2, 6.2, 0.0}, {1.3, 1.2, 0.0, 0.0, 0.0, 3.2, 5.1}, ;
                {0.1, 2.0, 0.0, 1.4, 0.0, 1.9, 6.3}}
  locale r = plt.subplots({figsize = {7.5, 6.5}})
  locale ax = r.ax
  locale im = ax:imshow(rec, {cmap = "YlGn"})
  ax:set_xticks(np.arange(7), fermes, {rotation = 45, ha = "right"})
  ax:set_yticks(np.arange(7), legumes)
  pour i = 1 a 7
    pour j = 1 a 7
      locale v = rec[i][j]
      ax:text(j - 1, i - 1, plt.formater(v, "%.1f"), {ha = "center", va = "center", color = sisinon(v > 3, "white", "black"), fontsize = 9})
    suivant
  suivant
  r.fig:colorbar(im, {label = "récolte (t/an)"})
  ax:set_title("Récoltes de fermes imaginaires")
retourner

procedure EX_CONTOURS
  && Lignes de niveau étiquetées (contour + clabel)
  locale x = np.linspace(-3, 3, 80), y = np.linspace(-2, 3, 70)
  locale g = np.meshgrid(x, y)
  locale z = np.apply2(@BOSSES, g.x, g.y)
  locale r = plt.subplots({figsize = {7, 5}})
  locale cs = r.ax:contour(g.x, g.y, z, 10, {cmap = "RdBu_r"})
  r.ax:clabel(cs, {fontsize = 8, fmt = "%.2f"})
  r.ax:set_title("contour et clabel")
  r.ax:set_aspect("equal")
retourner

procedure EX_CONTOURS_REMPLIS
  && contourf avec barre de couleurs, lignes noires par-dessus
  locale x = np.linspace(-3, 3, 100), y = np.linspace(-3, 3, 100)
  locale g = np.meshgrid(x, y)
  locale z = np.apply2(@BOSSES, g.x, g.y)
  locale r = plt.subplots({figsize = {7, 5.5}})
  locale cf = r.ax:contourf(g.x, g.y, z, 14, {cmap = "viridis"})
  r.ax:contour(g.x, g.y, z, 14, {colors = "k", linewidths = 0.5})
  r.fig:colorbar(cf, {label = "altitude"})
  r.ax:set_title("contourf")
  r.ax:set_aspect("equal")
retourner

procedure EX_PCOLORMESH
  && pcolormesh sur une grille irrégulière, norme divergente
  locale x = np.logspace(0, 2, 30)
  locale y = np.linspace(-1, 1, 25)
  locale c = {}
  pour chaque yv dans y
    locale l = {}
    pour chaque xv dans x
      inserer(l, sin(log(xv) * 3) * yv * 2 + 0.3 * cos(yv * 6))
    suivant
    inserer(c, l)
  suivant
  locale r = plt.subplots({figsize = {7.5, 4.5}})
  locale m = r.ax:pcolormesh(x, y, c, {cmap = "RdBu_r", norm = plt.twoslopenorm(0, -2.3, 2.3), edgecolors = "white", linewidth = 0.3})
  r.ax:set_xscale("log")
  r.fig:colorbar(m)
  r.ax:set_title("pcolormesh (échelle x logarithmique, TwoSlopeNorm)")
retourner

procedure EX_QUIVER
  && Champ de vecteurs coloré par sa norme
  locale x = np.linspace(-2, 2, 18), y = np.linspace(-2, 2, 18)
  locale g = np.meshgrid(x, y)
  locale u = {}, v = {}, m = {}
  pour i = 1 a #y
    locale lu = {}, lv = {}, lm = {}
    pour j = 1 a #x
      locale px = g.x[i][j], py = g.y[i][j]
      locale a = -py + 0.3 * px, b = px + 0.3 * py
      inserer(lu, a)
      inserer(lv, b)
      inserer(lm, racine(a * a + b * b))
    suivant
    inserer(u, lu)
    inserer(v, lv)
    inserer(m, lm)
  suivant
  locale r = plt.subplots({figsize = {6.5, 5.5}})
  locale q = r.ax:quiver(g.x, g.y, u, v, m, {cmap = "viridis"})
  r.ax:quiverkey(q, 0.85, 1.03, 2, "|v| = 2")
  r.fig:colorbar(q, {label = "norme"})
  r.ax:set_aspect("equal")
  r.ax:set_title("quiver : tourbillon divergent", {loc = "left"})
retourner

procedure EX_LIGNES_COURANT
  && streamplot : écoulement autour d'un obstacle (champ analytique)
  locale x = np.linspace(-3, 3, 60), y = np.linspace(-2, 2, 40)
  locale u = {}, v = {}, vit = {}
  pour chaque yv dans y
    locale lu = {}, lv = {}, ls = {}
    pour chaque xv dans x
      locale r2 = max(0.3, xv * xv + yv * yv)
      locale a = 1 - (xv * xv - yv * yv) / (r2 * r2)
      locale b = -2 * xv * yv / (r2 * r2)
      inserer(lu, a)
      inserer(lv, b)
      inserer(ls, racine(a * a + b * b))
    suivant
    inserer(u, lu)
    inserer(v, lv)
    inserer(vit, ls)
  suivant
  locale r = plt.subplots({figsize = {8, 5}})
  locale s = r.ax:streamplot(x, y, u, v, {color = vit, cmap = "autumn", density = 1.2, linewidth = 1.2})
  r.fig:colorbar(s, {label = "vitesse"})
  r.ax:add_patch(plt.circle({0, 0}, 1, {color = "0.3", zorder = 3}))
  r.ax:set_aspect("equal")
  r.ax:set_title("streamplot : écoulement autour d'un cylindre")
retourner

procedure EX_MANDELBROT
  && Ensemble de Mandelbrot (imshow avec extent)
  locale nx = 160, ny = 120
  locale it = 40
  locale z = {}
  pour i = 0 a ny - 1
    locale l = {}
    locale ci = -1.2 + 2.4 * i / (ny - 1)
    pour j = 0 a nx - 1
      locale cr = -2.2 + 3.2 * j / (nx - 1)
      locale a = 0, b = 0, k = 0
      tantque k < it et a * a + b * b < 4
        locale t = a * a - b * b + cr
        b = 2 * a * b + ci
        a = t
        k += 1
      fintantque
      si k = it
        inserer(l, 0)
      sinon
        inserer(l, k + 1 - log(log(racine(a * a + b * b)), 2))
      finsi
    suivant
    inserer(z, l)
  suivant
  locale r = plt.subplots({figsize = {7.5, 5.6}})
  r.ax:imshow(z, {cmap = "magma", extent = {-2.2, 1.0, -1.2, 1.2}, origin = "lower"})
  r.ax:set_title("Ensemble de Mandelbrot (" + chaine(nx) + " × " + chaine(ny) + ", " + chaine(it) + " itérations)")
  r.ax:set_xlabel("Re(c)")
  r.ax:set_ylabel("Im(c)")
retourner

procedure EX_CARTES_COULEURS
  && Cartes de couleurs (colormaps) principales
  locale noms = {"viridis", "plasma", "inferno", "magma", "cividis", "coolwarm", "RdBu", "Spectral", "terrain", "twilight", "jet", "tab10"}
  locale grad = {np.linspace(0, 1, 128)}
  locale r = plt.subplots(#noms, 1, {figsize = {7, 6}})
  r.fig:subplots_adjust({top = 0.92, bottom = 0.02, left = 0.2, right = 0.98, hspace = 0.25})
  pour i = 1 a #noms
    locale ax = r.axs[i][1]
    ax:imshow(grad, {aspect = "auto", cmap = noms[i]})
    ax:text(-0.01, 0.5, noms[i], {va = "center", ha = "right", fontsize = 10, transform = ax.transAxes})
    ax:set_axis_off()
  suivant
  r.fig:suptitle("Quelques cartes de couleurs")
retourner
