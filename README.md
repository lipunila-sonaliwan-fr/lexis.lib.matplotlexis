```
   _._   
 o|- -|o This project is licensed under CC BY-NC-SA 4.0 international license.
  ( l )  http://sonaliwan.fr - SIRET 13033319800013
    =    Author: jean-marc "jihem" quere 2026          
```
> L'usage commercial n'est pas couvert par cette licence, contactez **metalab (at) sonaliwan.fr**.

![](galerie.png)

# Galerie MatplotLexis — 56 exemples de la bibliothèque matplotlexis

Application graphique Lexis+ qui présente la bibliothèque **matplotlexis** ([matplotlib](https://matplotlib.org) pour
Lexis+) : la liste des exemples à gauche, la figure rendue à droite et, dessous, son **code
source**. Toutes les données sont calculées ou tirées au hasard avec une graine fixe : elles
sont fictives.

![](apercu.png)

## Utilisation

- **Interface** : ouvrir le projet dans l'atelier (ou `wdlexisrt principal.prg`).
  - le champ *Filtrer* cherche dans les titres et dans le code (`hist`, `colorbar`, `3d`, `twinx`…) ; le premier exemple trouvé s'affiche après une courte pause ;
  - *Enregistrer PNG / SVG / PDF* sauve la figure affichée ;
  - *Animer* joue l'exemple FuncAnimation ;
  - *Exporter toute la galerie* écrit une image par exemple et un `index.html`.
- **Console** : `wdlexisrt principal.prg --generer dossier [EX_NOM …]`
  écrit `dossier/ex_*.png` et `dossier/index.html` (tous les exemples, ou ceux nommés).

## Les exemples

| Catégorie | Exemples |
| --- | --- |
| Courbes (`ex_courbes.prg`) | courbes et légende, styles de trait et marqueurs, grille 2 × 2, échelles log, axes partagés, `twinx`, `fill_between`, `step` / `stairs`, `errorbar`, annotations, axes à l'origine, notation mathématique, droites et bandes de repère |
| Barres et statistiques (`ex_barres_stats.prg`) | barres groupées et `bar_label`, barres empilées, `barh` trié, hachures, Gantt (`broken_barh`), histogramme et densité, histogrammes multiples, `hist2d` / `hexbin`, boîtes à moustaches, violons, nuage coloré, régression `polyfit`, camembert, anneaux, `stackplot`, `eventplot` |
| Images et champs (`ex_champs.prg`) | carte de chaleur annotée, `contour` + `clabel`, `contourf`, `pcolormesh` et `TwoSlopeNorm`, `quiver`, `streamplot`, Mandelbrot, cartes de couleurs |
| Polaire et 3D (`ex_polaire_3d.prg`) | rosace et spirale, radar, barres polaires, `plot_surface`, surface ombrée et `plot_wireframe`, nuage 3D, `bar3d`, courbe 3D |
| Mise en forme (`ex_mise_en_forme.prg`) | styles `ggplot`, `dark_background` et comparés, `subplot_mosaic`, `subplot2grid`, formateurs, pièces (`patches`), tableau (`ax.table`), légende extérieure, placement des textes, `FuncAnimation` |

Chaque exemple est une procédure `EX_…` qui utilise les globales `plt` et `np` :

```lexis
procedure EX_HISTOGRAMME
  && Histogramme normalisé et densité théorique
  np.seed(19680801)
  locale x = np.normal(100, 15, 600)
  locale r = plt.subplots({figsize = {7, 4.3}})
  r.ax:hist(x, 30, {density = vrai, alpha = 0.75, edgecolor = "white"})
  r.ax:set_title("Histogramme : $\\mu = 100$, $\\sigma = 15$")
retourner
```

## Ajouter un exemple

1. Écrire une procédure `EX_MON_EXEMPLE` dans l'un des fichiers `ex_*.prg` (la première ligne
   de commentaire `&& …` devient son titre).
2. (Re)Générer le catalogue, bouton en haut à droite de la fenêtre de "Galerie MatplotLexis".

## Fichiers

| Fichier | Rôle |
| --- | --- |
| `principal.prg` | interface de la galerie et mode console `--generer` |
| `ex_*.prg` | les 56 exemples |
| `catalogue.prg` | liste des exemples et leur code source (généré) |
| `lib/matplotlexis.lxb` | la bibliothèque |
| `generateur_catalogue.prg` | génération de `catalogue.prg` |

### Encore une chose !
Un p'tit geste qui peut - grandement - nous aider... \[La caféïne c'est important pour une équipe de neuro-atypiques : TSA, TDAH, TAG, HPI et/ou THPI (membres de **mensa.fr** et de **triplenine.org**).\]

[![Buy Me a Coffee](buymeacoffe-fre.png)](https://buymeacoffee.com/sonaliwan.fr)
