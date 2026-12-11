&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : enregistrement (SVG, PNG, PDF), affichage (show) et animations.

fonction SAVEFIG(chemin, o)
retourner FIG_SAVEFIG(GCF(), chemin, o)

fonction FIG_SAVEFIG(fig, chemin, o)
  && savefig("figure.png", {dpi = 150, transparent = faux, facecolor, bbox_inches = "tight", pad_inches = 0.1})
  locale ext = minuscule(fichier.extension(chemin))
  si commencepar(ext, ".")
    ext = souschaine(ext, 2)
  finsi
  si ext = ""
    ext = "png"
    chemin = chemin + ".png"
  finsi
  locale dpi = OPT(o, "dpi") ou MPL.rc["savefig.dpi"]
  si dpi = "figure" ou dpi = nul
    dpi = fig.dpi
  finsi
  locale so = {transparent = OPT(o, "transparent") ou MPL_VRAI(MPL.rc["savefig.transparent"]), facecolor = OPT(o, "facecolor")}
  si so.facecolor = nul et MPL.rc["savefig.facecolor"] <> "auto"
    so.facecolor = MPL.rc["savefig.facecolor"]
  finsi
  locale rendu = ext <> "svg"
  MPL.echelle_texte = sisinon(ext = "png", dpi / 72, nul)
  && recadrage serré
  locale bb = OPT(o, "bbox_inches") ou MPL.rc["savefig.bbox"]
  si bb = "tight"
    locale pad = (OPT(o, "pad_inches") ou MPL_NUM(MPL.rc["savefig.pad_inches"])) * 72
    locale sans = MPL_SVG_FIGURE(fig, vrai, {sans_fond = vrai})
    locale boite = nul
    si type(publication.boîtesvg) = "procedure"
      boite = publication.boîtesvg(sans)
    sinon
      && moteur sans boîtesvg : boîte déduite de la mise en page (cadres + décorations)
      boite = MPL_BOITE_MISE_EN_PAGE(fig)
    finsi
    si boite <> nul
      so.viewbox = {boite.x - pad, boite.y - pad, boite.largeur + 2 * pad, boite.hauteur + 2 * pad}
    finsi
  finsi
  locale svg = MPL_SVG_FIGURE(fig, rendu, so)
  locale largeur_pt = fig.wpt
  si so.viewbox <> nul
    largeur_pt = so.viewbox[3]
  finsi
  faire cas
  cas ext = "svg"
    fichier.ecrire(chemin, '<?xml version="1.0" encoding="utf-8" standalone="no"?>' + car(10) + ;
                   '<!-- Créé avec MatplotLexis (Lexis+) -->' + car(10) + svg)
  cas ext = "png"
    publication.png(svg, chemin, arrondi(largeur_pt / 72 * dpi))
    MPL.echelle_texte = nul
  cas ext = "pdf"
    publication.pdfsvg(chemin, {svg}, {titre = sisinon(fig.suptitre <> nul, chaine(fig.suptitre.texte ou ""), "Figure " + fig.num)})
  autrement
    erreur "format non pris en charge : " + ext + " (svg, png ou pdf)"
  fincas
retourner chemin

fonction FIG_TO_SVG(fig, rendu)
  && code SVG de la figure (rendu = vrai : variante pour le moteur de Lexis+)
retourner MPL_SVG_FIGURE(fig, rendu = vrai, nul)

fonction TO_SVG(rendu)
retourner FIG_TO_SVG(GCF(), rendu)

&& ---------------------------------------------------------------- affichage

procedure SHOW(o)
  && affiche les figures ouvertes dans une fenêtre (une page par figure), puis les ferme
  si #MPL.figures = 0
    retourner
  finsi
  globale MPL_UI
  MPL_UI = paquet("interface")
  locale ui = MPL_UI
  locale figs = MPL.figures
  locale f1 = figs[1]
  locale lmax = 0, hmax = 0
  pour chaque f dans figs
    lmax = max(lmax, arrondi(f.l * f.dpi))
    hmax = max(hmax, arrondi(f.h * f.dpi))
  suivant
  locale titre = "Figure " + f1.num
  si #figs > 1
    titre = "MatplotLexis — " + #figs + " figures"
  sinonsi type(f1.etiquette) = "chaine"
    titre = f1.etiquette
  finsi
  locale fen = ui.fenetre{titre = titre, largeur = lmax + 16, hauteur = hmax + sisinon(#figs > 1, 90, 60), disposition = "bordure", densite = "compacte"}
  MPL.fenetre = fen
  MPL.vues = {}
  locale conteneur = fen
  locale onglets = nul
  si #figs > 1
    onglets = fen:ajouter(ui.onglets())
    onglets.ancrage = "centre"
  finsi
  pour chaque f dans figs
    locale page = fen
    si onglets <> nul
      page = onglets:ajouterpage("Figure " + f.num, "bordure")
    finsi
    locale barre = page:ajouter(ui.rangee())
    barre.ancrage = "haut"
    barre.espacement = 2
    locale vue = {fig = f, n = 0}
    pour chaque fmt dans {"PNG", "SVG", "PDF"}
      locale b = barre:ajouter(ui.bouton("Enregistrer " + fmt + "…", {plat = vrai}))
      b.surclic = @MPL_BOUTON_ENREGISTRER
      b.nom = minuscule(fmt) + ":" + #MPL.vues
      inserer(MPL.vues, {bouton = b, fig = f, ext = minuscule(fmt)})
    suivant
    locale info = barre:ajouter(ui.etiquette(""))
    info.poids = 1
    info.couleur = "#6B7280"
    vue.info = info
    locale chemin = MPL_RENDU_ECRAN(f, vue)
    locale img = page:ajouter(ui.image(chemin))
    img.ancrage = "centre"
    vue.img = img
    f.vue = vue
    info.valeur = arrondi(f.l * f.dpi) + " × " + arrondi(f.h * f.dpi) + " px"
  suivant
  && animations
  locale anims = {}
  pour chaque a dans MPL.animations
    si a.fig.vue <> nul
      inserer(anims, a)
    finsi
  suivant
  si #anims > 0
    MPL.anims_ecran = anims
    MPL.minut = ui.minuterie(anims[1].intervalle, @MPL_TOP_ANIMATION)
  finsi
  fen:premierplan()
  ui.executer()
  MPL.animations = {}
  CLOSE("all")
retourner

fonction MPL_RENDU_ECRAN(f, vue)
  && PNG temporaire (nom alterné pour forcer le rechargement de l'image)
  vue.n = vue.n + 1
  locale chemin = fichier.joindre(fichier.dossiertemp(), "matplotlexis_" + f.num + "_" + mod(vue.n, 2) + ".png")
  MPL.echelle_texte = f.dpi / 72
  publication.png(MPL_SVG_FIGURE(f, vrai, nul), chemin, arrondi(f.l * f.dpi))
  MPL.echelle_texte = nul
retourner chemin

procedure MPL_BOUTON_ENREGISTRER(ev)
  locale ui = MPL_UI
  && le bouton cliqué (ev.courant) porte « format:n° de vue » dans son nom
  locale cible = MPL.vues[1]
  si ev.courant <> nul et ev.courant.nom <> nul
    locale k = nombre(decouper(ev.courant.nom, ":")[2])
    si k <> nul et MPL.vues[k + 1] <> nul
      cible = MPL.vues[k + 1]
    finsi
  finsi
  locale p = ui.enregistrerfichier{titre = "Enregistrer la figure", nom = "figure_" + cible.fig.num + "." + cible.ext, ;
                                   filtre = majuscule(cible.ext) + "|*." + cible.ext}
  MPL.fenetre:premierplan()
  si p <> nul
    FIG_SAVEFIG(cible.fig, p, nul)
    cible.fig.vue.info.valeur = "Enregistré : " + p
  finsi
retourner

&& ---------------------------------------------------------------- animations

fonction FUNCANIMATION(fig, maj, frames, o)
  && FuncAnimation(fig, @MAJ, frames = 100 | liste, {interval = 50, init_func = @INIT, repeat = vrai, fargs})
  locale images = frames
  si type(frames) = "nombre"
    images = MPL_SEQUENCE(frames)
  finsi
  si frames = nul
    images = MPL_SEQUENCE(100)
  finsi
  locale a = {fig = fig, maj = maj, images = images, i = 0, intervalle = OPT(o, "interval") ou 200, ;
              init = OPT(o, "init_func"), repeter = OPT(o, "repeat") <> faux, fargs = OPT(o, "fargs")}
  fixermetatable(a, MPL.mt_anim)
  inserer(MPL.animations, a)
  si a.init <> nul
    appeler(a.init)
  finsi
retourner a

procedure MPL_ETAPE_ANIMATION(a)
  locale n = #a.images
  si n = 0
    retourner
  finsi
  si a.i >= n
    si non a.repeter
      retourner
    finsi
    a.i = 0
    si a.init <> nul
      appeler(a.init)
    finsi
  finsi
  a.i += 1
  locale image = a.images[a.i]
  si a.fargs <> nul
    appeler(a.maj, image, a.fargs)
  sinon
    appeler(a.maj, image)
  finsi
retourner

procedure MPL_TOP_ANIMATION(ev)
  pour chaque a dans MPL.anims_ecran
    MPL_ETAPE_ANIMATION(a)
    locale v = a.fig.vue
    v.img.valeur = MPL_RENDU_ECRAN(a.fig, v)
    v.info.valeur = "image " + a.i + " / " + #a.images
  suivant
retourner

fonction ANIM_SAVE(a, chemin, o)
  && enregistre les images : « film.pdf » (une page par image) ou « dossier/image.png » (image_000.png, image_001.png…)
  locale ext = minuscule(fichier.extension(chemin))
  locale pages = {}
  locale fichiers = {}
  a.i = 0
  si a.init <> nul
    appeler(a.init)
  finsi
  pour k = 1 a #a.images
    MPL_ETAPE_ANIMATION(a)
    si ext = ".pdf"
      inserer(pages, MPL_SVG_FIGURE(a.fig, vrai, nul))
    sinon
      locale base = gauche(chemin, #chemin - #ext)
      locale p = base + "_" + droite("000" + chaine(k - 1), 3) + sisinon(ext = ".svg", ".svg", ".png")
      FIG_SAVEFIG(a.fig, p, {dpi = OPT(o, "dpi")})
      inserer(fichiers, p)
    finsi
  suivant
  si ext = ".pdf"
    publication.pdfsvg(chemin, pages, {titre = "Animation"})
    retourner {chemin}
  finsi
retourner fichiers

procedure ANIM_PAUSE(a)
  a.pause = vrai
retourner

procedure ANIM_RESUME(a)
  a.pause = faux
retourner

fonction MPL_BOITE_MISE_EN_PAGE(fig)
  && {x, y, largeur, hauteur} couvrant les axes, leurs décorations et les textes de la figure (en points)
  locale x0 = nul, y0 = nul, x1 = nul, y1 = nul
  pour chaque ax dans fig.axes
    si ax.box <> nul et ax.visible <> faux
      locale d = MPL_DECO(ax)
      locale b = ax.box
      locale ax0 = b.x - d.g, ay0 = b.y - d.h, ax1 = b.x + b.w + d.d, ay1 = b.y + b.h + d.b
      x0 = sisinon(x0 = nul, ax0, min(x0, ax0))
      y0 = sisinon(y0 = nul, ay0, min(y0, ay0))
      x1 = sisinon(x1 = nul, ax1, max(x1, ax1))
      y1 = sisinon(y1 = nul, ay1, max(y1, ay1))
    finsi
  suivant
  si x0 = nul
    retourner nul
  finsi
  locale fs = MPL_NUM(MPL.rc["font.size"])
  si fig.suptitre <> nul
    y0 = min(y0, 0.02 * fig.hpt)
  finsi
  si fig.supx <> nul
    y1 = max(y1, fig.hpt - 0.02 * fig.hpt)
  finsi
  si fig.supy <> nul
    x0 = min(x0, 0.02 * fig.wpt)
  finsi
  x0 = max(0, x0 - 0.2 * fs)
  y0 = max(0, y0 - 0.2 * fs)
  x1 = min(fig.wpt, x1 + 0.2 * fs)
  y1 = min(fig.hpt, y1 + 0.2 * fs)
retourner {x = x0, y = y0, largeur = x1 - x0, hauteur = y1 - y0}
