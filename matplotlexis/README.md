```
   _._   
 o|- -|o This project is licensed under CC BY-NC-SA 4.0 international license.
  ( l )  http://sonaliwan.fr - SIRET 13033319800013
    =    Author: jean-marc "jihem" quere 2026          
```
> L'usage commercial n'est pas couvert par cette licence, contactez **metalab (at) sonaliwan.fr**.

![](matplotlexis.png)
# MatplotLexis — matplotlib pour Lexis+

**MatplotLexis** est une bibliothèque Lexis+ (`matplotlexis.lxb`) qui reprend l'interface de
**[matplotlib](https://matplotlib.org)** : `pyplot`, figures et axes, plus de 60 types de tracés, graduations, légendes,
barres de couleurs, 80 cartes de couleurs, feuilles de style, notation mathématique `$…$`,
coordonnées polaires, 3D, animations, et une petite partie de **numpy** pour préparer les
données. Elle produit du **SVG**, du **PNG** et du **PDF**, ou affiche les figures dans une
fenêtre (`plt.show()`).

Tout est écrit en Lexis+ : le rendu, la mise en page (*constrained layout*), les lignes de
niveau (*marching squares*), les lignes de courant (Runge-Kutta), l'estimation de densité des
violons, la projection 3D… Aucune dépendance extérieure.

![](apercu.png)

La galerie (`exemples-matplotlexis`) contient 56 exemples commentés, avec leur code source.

---

## Démarrage

1. Copier `distribution/lib/matplotlexis.lxb` dans le dossier `lib/` de votre projet
   (application **graphique** : la bibliothèque utilise le paquet `interface` pour `show()`).
2. Dans le programme :

```lexis
plt = paquet("matplotlexis")
np = plt.numpy()

x = np.linspace(0, 2 * pi(), 200)
plt.figure({figsize = {7, 4}})
plt.plot(x, np.sin(x), {label = "sin(x)"})
plt.plot(x, np.cos(x), "--", {label = "cos(x)"})
plt.title("Fonctions trigonométriques")
plt.xlabel("x (radians)")
plt.legend()
plt.grid(vrai, {alpha = 0.3})
plt.savefig("trigo.png", {dpi = 150})     && ou .svg, .pdf
plt.show()                                 && fenêtre avec boutons PNG / SVG / PDF
```

Pour régénérer la bibliothèque depuis les sources :
`wdlexisgen matplotlexis --type=bibliotheque-lexis` → `distribution/lib/matplotlexis.lxb`.

---

## Passer de Python à Lexis+

| matplotlib (Python) | MatplotLexis (Lexis+) |
| --- | --- |
| `import matplotlib.pyplot as plt` | `plt = paquet("matplotlexis")` |
| `import numpy as np` | `np = plt.numpy()` |
| `plt.plot(x, y, 'r--', lw=2, label='a')` | `plt.plot(x, y, "r--", {lw = 2, label = "a"})` |
| `fig, ax = plt.subplots()` | `r = plt.subplots()` puis `r.fig`, `r.ax` |
| `fig, axs = plt.subplots(2, 3)` ; `axs[0, 1]` | `r = plt.subplots(2, 3)` ; `r.axs[1][2]` (indices à partir de 1) |
| `ax.set_title('t')` | `ax:set_title("t")` (méthode : deux-points) |
| `ax.spines['top'].set_visible(False)` | `ax.spines.top:set_visible(faux)` |
| `ax.xaxis.set_major_formatter(f)` | `ax.xaxis:set_major_formatter(f)` |
| `True`, `False`, `None` | `vrai`, `faux`, `nul` |
| `[1, 2, 3]`, `(1, 2)` | `{1, 2, 3}`, `{1, 2}` |
| `dict(a=1)` / mots-clés | table d'options en **dernier** argument : `{a = 1}` |
| `r'$\alpha^2$'` | `"$\\alpha^2$"` (doubler la barre oblique inverse) |
| `lambda v, pos: …` | une fonction Lexis+ passée par `@NOM` |
| `fig.savefig('f.png', bbox_inches='tight')` | `fig:savefig("f.png", {bbox_inches = "tight"})` |
| `mosaic = fig.subplot_mosaic('AB;CC')` | `r = plt.subplot_mosaic("AB;CC")` puis `r.axd.A` |

**Points d'attention**

- Les options s'écrivent en minuscules comme dans matplotlib ; elles sont reconnues sans
  tenir compte de la casse (`cellText`, `rowLabels`…). Les alias courts sont acceptés
  (`lw`, `ls`, `c`, `ec`, `fc`, `ms`, `mec`, `mfc`).
- Dans une chaîne Lexis+, `\n` et `\t` sont interprétés : écrire `"$\\theta$"`,
  `"$\\nabla$"`, `"$\\tau$"`. Un `\t` ou `\n` resté simple dans une formule est rattrapé.
- Les tableaux de numpy sont des tables Lexis+ : une liste `{…}` (1D) ou une liste de
  lignes `{{…}, {…}}` (2D, comme `np.meshgrid`).
- Les noms Lexis+ ignorent la casse : dans un exemple, ne nommez pas une variable comme une
  fonction de votre programme.
- Les objets retournés (lignes, barres, image, colorbar…) ont des méthodes
  (`l:set_ydata(y)`, `cb:set_label("…")`) et des champs lisibles.

---

## Référence

### Figures et axes

| Fonction | Rôle |
| --- | --- |
| `figure({figsize, dpi, facecolor, edgecolor, layout = "constrained"\|"tight"\|"none", num})` | nouvelle figure (constrained layout par défaut) |
| `subplots(nl, nc, {sharex, sharey, width_ratios, height_ratios, subplot_kw = {projection}, gridspec_kw})` | `{fig, ax, axs, axes}` |
| `subplot(nl, nc, i)`, `subplot(221)`, `subplot2grid({nl, nc}, {l, c}, {rowspan, colspan})` | axes dans une grille |
| `subplot_mosaic("AAB;CDB" \| {{"A","B"}, …})` | `{fig, axd}` (axes nommés) |
| `gridspec(nl, nc)`, `fig:add_gridspec(…)`, `gs:case(l0, c0, l1, c1)` | grilles avec cases fusionnées |
| `fig:add_subplot(…, {projection = "polar"\|"3d"})`, `fig:add_axes({x, y, l, h})`, `axes(rect)` | ajout d'axes |
| `gcf()`, `gca()`, `sca(ax)`, `clf()`, `cla()`, `close(fig\|"all")`, `fignums()` | figure / axes courants |
| `ax:twinx()`, `ax:twiny()`, `ax:sharex(autre)`, `ax:sharey(autre)` | axes jumeaux et partagés |
| `suptitle`, `supxlabel`, `supylabel`, `figtext`, `fig:text`, `figlegend` | textes de figure |
| `tight_layout({pad})`, `subplots_adjust({left, right, bottom, top, wspace, hspace})` | mise en page |
| `fig:set_size_inches(l, h)`, `fig:set_dpi`, `fig:set_facecolor` | dimensions |

### Tracés (pyplot `plt.f(…)` ou méthode `ax:f(…)`)

| Courbes | `plot` (formats `"r--o"`, `"C1:"`, `drawstyle`, `markevery`, `fillstyle`), `step`, `stairs`, `loglog`, `semilogx`, `semilogy`, `errorbar`, `fill_between`, `fill_betweenx` (`where`, `interpolate`, `step`), `stackplot`, `stem`, `eventplot`, `hlines`, `vlines`, `axhline`, `axvline`, `axhspan`, `axvspan`, `axline` |
| --- | --- |
| Barres | `bar`, `barh` (`bottom`, `left`, `yerr`, `xerr`, `hatch`, `tick_label`, `align`), `bar_label` (`fmt`, `label_type = "center"`, `padding`), `broken_barh`, `pie` (`autopct`, `explode`, `shadow`, `startangle`, `wedgeprops = {width}`, `radius`, `counterclock`), `table` |
| Statistiques | `hist` (`bins`, `density`, `cumulative`, `histtype = bar\|step\|stepfilled`, `stacked`, `weights`, `orientation`, plusieurs séries), `hist2d`, `hexbin`, `boxplot` (`notch`, `patch_artist`, `showmeans`, `vert`, `whis`, `tick_labels`), `violinplot` (`showmeans`, `showmedians`, `showextrema`), `scatter` (`s`, `c` + `cmap`/`norm`, `marker`, `edgecolors`, `alpha`) |
| Champs 2D | `imshow` (`cmap`, `norm`, `vmin`, `vmax`, `origin`, `extent`, `aspect`, images RGB), `matshow`, `pcolormesh`, `pcolor`, `contour`, `contourf` (`levels`, `colors`, `cmap`), `clabel`, `quiver`, `quiverkey`, `streamplot` (`density`, `color` = tableau, `linewidth`) |
| Barres de couleurs | `colorbar(mappable, {ax, orientation, shrink, aspect, pad, ticks, format, label})`, `cb:set_label`, `cb:set_ticks`, `cb:set_ticklabels`, `clim`, `gci` |
| Polaires | `subplot_kw = {projection = "polar"}`, `polar(θ, r)`, `set_theta_zero_location`, `set_theta_direction`, `set_rlim`, `set_rmax`, `set_rticks`, `set_rlabel_position`, `set_thetagrids`, `set_thetamin/max`, `thetagrids`, `rgrids` |
| 3D | `projection = "3d"` ; `plot(x, y, z)`, `scatter(x, y, z)`, `plot_surface` (`cmap` ou couleur ombrée), `plot_wireframe` (`rstride`, `cstride`), `bar3d`, `contour3d`, `text3d`, `set_zlabel`, `set_zlim`, `view_init(elev, azim)`, `set_box_aspect` |
| Textes | `text` (`transform = ax.transAxes`, `ha`, `va`, `rotation`, `rotation_mode`, `bbox = {boxstyle, facecolor, edgecolor}`), `annotate` (`xytext`, `xycoords`, `textcoords = "offset points"`, `arrowprops = {arrowstyle, connectionstyle = "arc3,rad=…", shrink, color}`), `arrow`, `title(…, {loc})` |
| Pièces | `Rectangle` → `plt.rectangle`, `circle`, `ellipse`, `polygon`, `wedge`, `arc`, `regularpolygon`, `fancybboxpatch` + `ax:add_patch` / `add_artist` |

### Axes, graduations, légendes

| Fonction | Rôle |
| --- | --- |
| `xlim`, `ylim`, `set_xlim`, `get_xlim`, `invert_xaxis`, `margins`, `autoscale_view` | limites |
| `xscale`/`set_xscale("linear"\|"log"\|"symlog"\|"logit", {linthresh})` | échelles |
| `xticks(pos, noms, {rotation})`, `set_xticks(pos, noms, {minor})`, `set_xticklabels`, `tick_params({axis, which, direction, length, labelsize, labelcolor, rotation, labelbottom…})`, `minorticks_on/off` | graduations |
| `xaxis:set_major_locator(…)` : `multiplelocator`, `maxnlocator`, `fixedlocator`, `linearlocator`, `loglocator`, `autominorlocator`, `indexlocator`, `nulllocator` | localisateurs |
| `xaxis:set_major_formatter(…)` : `percentformatter`, `funcformatter(@F)`, `formatstrformatter("%.1f")`, `strmethodformatter("{x:,.0f}")`, `engformatter("Hz")`, `scalarformatter`, `fixedformatter`, `nullformatter`, `logformatterscimathtext` | formats |
| `grid(vrai, {which, axis, color, ls, lw, alpha})`, `axis("off"\|"equal"\|"scaled"\|"tight"\|"image"\|{x0, x1, y0, y1})`, `set_aspect`, `box`, `label_outer` | cadre |
| `spines.left:set_position("zero"\|"center"\|{"outward", 10}\|{"data", v})`, `set_visible`, `set_color`, `set_bounds` | bords |
| `legend({loc, ncols, title, frameon, shadow, fontsize, bbox_to_anchor, labelcolor, handles, labels})`, `fig:legend({loc = "outside right upper"})`, `get_legend_handles_labels` | légendes (`loc = "best"` calculé) |

### Couleurs et styles

- Couleurs : noms CSS4, `tab:blue`, `C0`…`C9`, `#RRGGBB(AA)`, gris `"0.5"`, `{r, g, b(, a)}`.
- `get_cmap("viridis"\|"RdBu_r"…, n)`, `colormaps()` : 66 cartes continues et 12 qualitatives
  extraites de matplotlib ; `cm(0.3)` ou `cm:couleur(0.3)`, `cm:reversed()`, `cm:resampled(n)`,
  `set_under`, `set_over`, `set_bad`, `listedcolormap`, `linearsegmentedcolormap_from_list`.
- Normes : `normalize`, `lognorm`, `twoslopenorm(centre, vmin, vmax)`, `powernorm`, `boundarynorm`.
- `style_use("ggplot")` (+ `seaborn*`, `dark_background`, `bmh`, `fivethirtyeight`, `classic`,
  `grayscale`, `Solarize_Light2`, `tableau-colorblind10`, `fast`, `petroff10`), `style_available()`.
- `rcparams()`, `rc("lines", {linewidth = 2})`, `rcdefaults()`.

### Sorties et animation

| Fonction | Rôle |
| --- | --- |
| `savefig(chemin, {dpi, transparent, facecolor, bbox_inches = "tight", pad_inches})` | `.png`, `.svg`, `.pdf` |
| `to_svg()`, `fig:to_svg()` | code SVG de la figure |
| `show()` | fenêtre (un onglet par figure), boutons Enregistrer PNG / SVG / PDF, animations jouées |
| `funcanimation(fig, @MAJ, n \| liste, {interval, init_func, repeat, fargs})` | animation |
| `anim:save("film.pdf")` / `anim:save("dossier/image.png")` | PDF d'une page par image, ou images numérotées |

### numpy (`np = plt.numpy()`)

`linspace`, `arange`, `logspace`, `zeros`, `ones`, `full`, `meshgrid` (→ `{x, y}`) ;
opérations élément par élément sur nombres, listes et grilles : `add`, `subtract`, `multiply`,
`divide`, `power`, `sqrt`, `square`, `exp`, `log`, `log10`, `log2`, `sin`, `cos`, `tan`,
`arcsin`, `arccos`, `arctan`, `arctan2`, `sinh`, `cosh`, `tanh`, `abs`, `sign`, `floor`, `ceil`,
`round`, `clip`, `maximum`, `minimum`, `where`, `apply(@F, v)`, `apply2(@F, X, Y)` ;
réductions : `sum`, `mean`, `median`, `std`, `var`, `min`, `max`, `argmin`, `argmax`,
`percentile`, `quantile`, `cumsum`, `cumprod`, `diff` ; tableaux : `sort`, `argsort`,
`unique`, `concatenate`, `flatten`, `transpose`, `reshape`, `shape`, `take` ; calcul :
`histogram`, `convolve`, `interp`, `polyfit`, `polyval`, `corrcoef` ; hasard reproductible
(`seed`) : `rand`, `randn`, `random`, `normal`, `uniform`, `randint`, `choice`, `poisson`,
`exponential`, `lognormal`, `shuffle`, `multivariate_normal` ; constantes `pi`, `e`, `nan`, `inf`.

`plt.formater(v, "%.2f" | "{:,.0f}")` met en forme un nombre comme Python.

---

## Organisation des sources

| Fichier | Contenu |
| --- | --- |
| `principal.prg` | en-tête de la bibliothèque, version |
| `etat.prg` | état global, rcParams, styles, figures, axes, grilles, axes partagés et jumeaux |
| `artistes.prg` | courbes, barres, histogrammes, boîtes, violons, camemberts, aires, textes, pièces |
| `grilles.prg` | images, pcolormesh, lignes de niveau, champs de vecteurs, lignes de courant, barres de couleurs |
| `decor.prg` | titres, limites, échelles, graduations, localisateurs, formateurs, légendes, méthodes des objets |
| `echelles.prg` | transformations, échelles, calcul et format des graduations, `formater` |
| `texte.prg` | notation mathématique, mesure et écriture des textes (rotations, alignements) |
| `geometrie.prg` | découpage au cadre, traits, marqueurs, hachures |
| `rendu.prg` | mise en page et rendu SVG des axes, des artistes, des légendes et des tableaux |
| `speciaux.prg` | coordonnées polaires et 3D |
| `sortie.prg` | `savefig`, `show`, animations |
| `couleurs.prg`, `couleurs_donnees.prg` | couleurs, cartes, normes ; données extraites de matplotlib |
| `numpy.prg` | sous-ensemble de numpy |
| `methodes.prg` | méthodes des objets et fonctions pyplot sur l'axe courant |

## Limites connues

- Le rendu PNG passe par le moteur SVG de Lexis+ : pas de `clipPath` (le découpage au cadre est
  géométrique), polices Poppins (sans), Lora (serif) et DejaVu Sans Mono (grec, symboles).
- La notation mathématique couvre l'usage courant (lettres grecques, indices, exposants,
  `\frac`, `\sqrt`, `\mathrm`, `\mathbf`, opérateurs, flèches) mais n'est pas un moteur TeX.
- La 3D est une projection orthographique avec tri des faces (comme mplot3d).
- Les données passent par des tables Lexis+ : plusieurs dizaines de milliers de points
  restent rapides ; pour des images de grande taille préférer `pcolormesh` ou réduire la grille.

### Encore une chose !
Un p'tit geste qui peut - grandement - nous aider... \[La caféïne c'est important pour une équipe de neuro-atypiques : TSA, TDAH, TAG, HPI et/ou THPI (membres de **mensa.fr** et de **triplenine.org**).\]

[![Buy Me a Coffee](../buymeacoffe-fre.png)](https://buymeacoffee.com/sonaliwan.fr)
