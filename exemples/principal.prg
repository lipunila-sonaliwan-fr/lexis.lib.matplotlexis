&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& Galerie MatplotLexis : 56 exemples de la bibliothèque matplotlexis (portage de matplotlib en Lexis+).
&&
&&   interface : liste des exemples, figure rendue, code source, enregistrement PNG / SVG / PDF, animation
&&   console   : wdlexisrt principal.prg --generer <dossier>   → une image PNG par exemple (+ index.html)
&&               wdlexisrt principal.prg --generer <dossier> EX_LIGNES EX_POLAIRE   → seulement ceux-là
&&               wdlexisrt principal.prg --catalogue [dossier]   → regénère catalogue.prg depuis les ex_*.prg

plt = paquet("matplotlexis")
np = plt.numpy()
ANIMATION_COURANTE = nul
EXEMPLES = CATALOGUE()
GAL = {}

si #système.args >= 2 et système.args[1] = "--generer"
  GENERER(système.args[2])
sinonsi #système.args >= 1 et système.args[1] = "--catalogue"
  locale dossier_cat = sisinon(#système.args >= 2, système.args[2], système.dossierprogramme())
  locale gen = GENERER_CATALOGUE(dossier_cat)
  ? gen.n, "exemples →", fichier.joindre(dossier_cat, "catalogue.prg")
sinon
  GALERIE()
finsi

&& ---------------------------------------------------------------- exécution d'un exemple

fonction EXECUTER_EXEMPLE(ex)
  && exécute un exemple dans un état propre ; renvoie la figure produite (ou lève l'erreur)
  plt.close("all")
  globale ANIMATION_COURANTE
  plt.rcdefaults()
  ANIMATION_COURANTE = nul
  ex.proc()
  locale fig = plt.gcf()
retourner fig

procedure APRES_EXEMPLE
  plt.rcdefaults()
retourner

procedure GENERER(dossier)
  fichier.creerdossier(dossier)
  locale filtre = {}, filtre_actif = faux
  pour i = 3 a #système.args
    filtre[majuscule(système.args[i])] = vrai
    filtre_actif = vrai
  suivant
  locale page_html = "<!doctype html><meta charset=utf-8><title>Galerie MatplotLexis</title>" + ;
                "<style>body{font-family:sans-serif;margin:24px;background:#f6f7f9}figure{display:inline-block;margin:8px;padding:8px;background:#fff;border:1px solid #ddd;vertical-align:top}img{width:420px}figcaption{font-size:13px;max-width:420px}</style>" + ;
                "<h1>Galerie MatplotLexis</h1>"
  locale ok = 0, ko = 0
  pour chaque ex dans EXEMPLES
    si non filtre_actif ou filtre[ex.nom] = vrai
      locale nomf = minuscule(ex.nom) + ".png"
      locale t0 = système.horloge()
      essayer
        locale fig = EXECUTER_EXEMPLE(ex)
        fig:savefig(fichier.joindre(dossier, nomf), {dpi = 100})
        ok += 1
        ? "ok   ", ex.nom, chaine((système.horloge() - t0), 1, 2) + " s"
        page_html += "<figure><img src='" + nomf + "'><figcaption><b>" + ex.categorie + "</b> — " + ex.titre + " <code>" + ex.nom + "</code></figcaption></figure>"
      capturer e
        ko += 1
        ? "ERREUR", ex.nom, ":", e
      finessayer
      APRES_EXEMPLE()
    finsi
  suivant
  fichier.ecrire(fichier.joindre(dossier, "index.html"), page_html)
  ? ok, "image(s),", ko, "erreur(s) →", dossier
retourner

&& ---------------------------------------------------------------- interface graphique

procedure GALERIE
  globale ui
  ui = paquet("interface")
  ui.icone("galerie.png")
  locale fen = ui.fenetre{titre = "Galerie MatplotLexis " + plt.version(), largeur = 1360, hauteur = 860, disposition = "bordure", densite = "compacte"}
  GAL.fen = fen
  && barre d'outils
  locale barre = fen:ajouter(ui.rangee())
  barre.ancrage = "haut"
  barre.espacement = 4
  GAL.titre = barre:ajouter(ui.etiquette(""))
  GAL.titre.poids = 1
  GAL.animer = barre:ajouter(ui.bouton("▶ Animer", {plat = vrai}))
  GAL.animer.surclic = @ANIMER
  GAL.animer.visible = faux
  locale bPNG = barre:ajouter(ui.bouton("Enregistrer PNG…", {plat = vrai}))
  bPNG.surclic = @ENREGISTRER_PNG
  locale bSVG = barre:ajouter(ui.bouton("Enregistrer SVG…", {plat = vrai}))
  bSVG.surclic = @ENREGISTRER_SVG
  locale bPDF = barre:ajouter(ui.bouton("Enregistrer PDF…", {plat = vrai}))
  bPDF.surclic = @ENREGISTRER_PDF
  locale bt = barre:ajouter(ui.bouton("Exporter toute la galerie…", {plat = vrai}))
  bt.surclic = @EXPORTER_TOUT
  locale bc = barre:ajouter(ui.bouton("Générer le catalogue", {plat = vrai}))
  bc.surclic = @BOUTON_CATALOGUE
  && liste à gauche, figure + code à droite
  locale sep = fen:ajouter(ui.separateur{vertical = vrai, position = 0.24})
  sep.ancrage = "centre"
  locale gauche_ = sep:ajouter(ui.colonne())
  GAL.recherche = gauche_:ajouter(ui.saisie{indication = "Filtrer (plot, hist, 3d…)"})
  GAL.recherche.sursaisie = @FILTRER
  GAL.recherche.survalidation = @FILTRER_VALIDER
  GAL.liste = gauche_:ajouter(ui.liste())
  GAL.liste.poids = 1
  GAL.liste.surselection = @CHOISIR
  locale droite_ = sep:ajouter(ui.separateur{vertical = faux, position = 0.72})
  locale haut_ = droite_:ajouter(ui.panneau{disposition = "vertical", defilement = "automatique"})
  GAL.image = haut_:ajouter(ui.image(""))
  GAL.image.ancrage = "centre"
  locale bas_ = droite_:ajouter(ui.colonne())
  GAL.info = bas_:ajouter(ui.etiquette(""))
  GAL.info.couleur = "#6B7280"
  GAL.code = bas_:ajouter(ui.editeur{onglets = faux, minicarte = faux, numeros = "simples"})
  GAL.code.poids = 1
  GAL.code:nouveau("exemple.prg")
  GAL.code:langage("lexis")
  GAL.visibles = {}
  REMPLIR_LISTE("")
  GAL.liste:selectionner(2)
  AFFICHER(GAL.visibles[2])
  fen:premierplan()
  ui.executer()
retourner

procedure REMPLIR_LISTE(filtre)
  GAL.liste:vider()
  GAL.visibles = {}
  locale f = minuscule(filtre)
  locale cat = ""
  pour chaque ex dans EXEMPLES
    si f = "" ou position(f, minuscule(ex.titre + " " + ex.nom + " " + ex.categorie + " " + ex.code)) > 0
      si ex.categorie <> cat
        && intitulé de catégorie (non sélectionnable)
        cat = ex.categorie
        GAL.liste:ajouter("▸ " + majuscule(cat))
        inserer(GAL.visibles, faux)
      finsi
      GAL.liste:ajouter("    " + ex.titre)
      inserer(GAL.visibles, ex)
    finsi
  suivant
retourner

procedure FILTRER(ev)
  && à chaque frappe : la liste tout de suite, le rendu 0,6 s après la dernière frappe
  REMPLIR_LISTE(GAL.recherche.valeur)
  si GAL.attente <> nul
    GAL.attente:arreter()
  finsi
  GAL.attente = ui.minuterie(600, @FILTRER_VALIDER, faux)
retourner

procedure FILTRER_VALIDER(ev)
  si GAL.attente <> nul
    GAL.attente:arreter()
    GAL.attente = nul
  finsi
  REMPLIR_LISTE(GAL.recherche.valeur)
  si #GAL.visibles > 1
    GAL.liste:selectionner(2)
    AFFICHER(GAL.visibles[2])
  finsi
retourner

procedure CHOISIR(ev)
  locale i = GAL.liste:selection()
  si i <> nul et i >= 1 et i <= #GAL.visibles
    si GAL.visibles[i] = faux
      && intitulé : on passe au premier exemple de la catégorie
      si i < #GAL.visibles
        GAL.liste:selectionner(i + 1)
        AFFICHER(GAL.visibles[i + 1])
      finsi
    sinon
      AFFICHER(GAL.visibles[i])
    finsi
  finsi
retourner

procedure AFFICHER(ex)
  si ex = nul
    retourner
  finsi
  ARRETER_ANIMATION()
  GAL.courant = ex
  GAL.titre.valeur = ex.categorie + " — " + sisinon(#ex.titre > 60, gauche(ex.titre, 58) + "…", ex.titre)
  GAL.code:fixertexte(ex.code, nul, vrai)
  locale t0 = système.horloge()
  essayer
    GAL.fig = EXECUTER_EXEMPLE(ex)
    GAL.anim = ANIMATION_COURANTE
    RENDRE_ECRAN()
    GAL.info.valeur = ex.nom + " · rendu en " + chaine(système.horloge() - t0, 1, 2) + " s · " + ;
                      arrondi(GAL.fig.l * 100) + " × " + arrondi(GAL.fig.h * 100) + " px"
  capturer e
    GAL.fig = nul
    GAL.anim = nul
    GAL.info.valeur = "Erreur : " + e
  finessayer
  APRES_EXEMPLE()
  GAL.animer.visible = GAL.anim <> nul
  GAL.animer.valeur = "▶ Animer"
retourner

procedure RENDRE_ECRAN
  GAL.n = (GAL.n ou 0) + 1
  locale chemin = fichier.joindre(fichier.dossiertemp(), "galerie_mpl_" + mod(GAL.n, 2) + ".png")
  GAL.fig:savefig(chemin, {dpi = 100})
  GAL.image.valeur = chemin
  GAL.image.largeurfixe = arrondi(GAL.fig.l * 100)
  GAL.image.hauteurfixe = arrondi(GAL.fig.h * 100)
retourner

procedure ANIMER(ev)
  si GAL.minut <> nul
    ARRETER_ANIMATION()
    retourner
  finsi
  si GAL.anim = nul
    retourner
  finsi
  GAL.animer.valeur = "■ Arrêter"
  GAL.minut = ui.minuterie(GAL.anim.intervalle, @TOP_ANIMATION)
retourner

procedure TOP_ANIMATION(ev)
  si GAL.anim = nul
    retourner
  finsi
  plt.mpl_etape_animation(GAL.anim)
  RENDRE_ECRAN()
  GAL.info.valeur = GAL.courant.nom + " · image " + GAL.anim.i + " / " + #GAL.anim.images
retourner

procedure ARRETER_ANIMATION
  si GAL.minut <> nul
    GAL.minut:arreter()
    GAL.minut = nul
  finsi
  si GAL.animer <> nul
    GAL.animer.valeur = "▶ Animer"
  finsi
retourner

procedure ENREGISTRER_PNG(ev)
  ENREGISTRER("png")
retourner

procedure ENREGISTRER_SVG(ev)
  ENREGISTRER("svg")
retourner

procedure ENREGISTRER_PDF(ev)
  ENREGISTRER("pdf")
retourner

procedure ENREGISTRER(ext)
  si GAL.fig = nul
    retourner
  finsi
  locale p = ui.enregistrerfichier{titre = "Enregistrer la figure", nom = minuscule(GAL.courant.nom) + "." + ext, filtre = majuscule(ext) + "|*." + ext}
  GAL.fen:premierplan()
  si p <> nul
    GAL.fig:savefig(p, {dpi = 150})
    GAL.info.valeur = "Enregistré : " + p
  finsi
retourner

procedure EXPORTER_TOUT(ev)
  locale p = ui.enregistrerfichier{titre = "Dossier de la galerie (index.html)", nom = "index.html", filtre = "HTML|*.html"}
  GAL.fen:premierplan()
  si p = nul
    retourner
  finsi
  locale dossier = fichier.dossier(p)
  GAL.info.valeur = "Export en cours…"
  GENERER(dossier)
  GAL.info.valeur = "Galerie exportée dans " + dossier
  AFFICHER(GAL.courant)
retourner

procedure BOUTON_CATALOGUE(ev)
  && regénère catalogue.prg à partir des ex_*.prg du dossier du programme
  locale dossier = système.dossierprogramme()
  essayer
    locale gen = GENERER_CATALOGUE(dossier)
    locale nouveaux = ACTUALISER_EXEMPLES(gen)
    REMPLIR_LISTE(GAL.recherche.valeur)
    si GAL.courant <> nul
      GAL.code:fixertexte(GAL.courant.code, nul, vrai)
      GAL.titre.valeur = GAL.courant.categorie + " — " + sisinon(#GAL.courant.titre > 60, gauche(GAL.courant.titre, 58) + "…", GAL.courant.titre)
      pour k = 1 a #GAL.visibles
        si GAL.visibles[k] = GAL.courant
          GAL.liste:selectionner(k)
        finsi
      suivant
    finsi
    locale msg = "Catalogue regénéré : " + gen.n + " exemples → " + fichier.joindre(dossier, "catalogue.prg")
    si #nouveaux > 0
      msg = msg + " · nouveaux (relancer la galerie) : " + joindre(nouveaux, ", ")
    finsi
    GAL.info.valeur = msg
  capturer e
    GAL.info.valeur = "Catalogue non généré : " + e
  finessayer
retourner
