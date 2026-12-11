&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis 1.0 : bibliothèque de graphiques pour Lexis+, sur le modèle de matplotlib.pyplot.
&&
&&   plt = paquet("matplotlexis")         && lib/matplotlexis.lxb
&&   np = plt.numpy()
&&   x = np.linspace(0, 2 * pi(), 100)
&&   plt.plot(x, np.sin(x), "r-", {label = "sinus"})
&&   plt.title("Mon premier graphique")
&&   plt.legend()
&&   plt.savefig("sinus.png")             && .png, .svg ou .pdf
&&   plt.show()                           && fenêtre (une page par figure)
&&
&& Fichiers : etat (figures, axes, rc, styles), artistes (tracés), grilles (images, contours,
&& champs, barres de couleurs), decor (titres, axes, légendes, graduations), echelles,
&& texte (mathtext), geometrie, rendu (SVG), speciaux (polaire, 3D), sortie (savefig,
&& show, animations), couleurs, numpy, methodes (méthodes des objets, pyplot).

MATPLOTLEXIS_VERSION = "1.0"
MPL_INIT()

fonction VERSION()
retourner MATPLOTLEXIS_VERSION
