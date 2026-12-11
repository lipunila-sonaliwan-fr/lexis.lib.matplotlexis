&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : méthodes des objets (axes, figure, bords, axes x/y, artistes, cartes, animations)
&& et fonctions pyplot qui travaillent sur l'axe courant (fichier généré).

procedure MPL_METHODES
  && mt_ax
  MPL.mt_ax.add_artist = @AX_ADD_ARTIST
  MPL.mt_ax.twinx = @TWINX
  MPL.mt_ax.twiny = @TWINY
  MPL.mt_ax.add_patch = @AX_ADD_PATCH
  MPL.mt_ax.annotate = @AX_ANNOTATE
  MPL.mt_ax.arrow = @AX_ARROW
  MPL.mt_ax.autoscale_view = @AX_AUTOSCALE_VIEW
  MPL.mt_ax.axhline = @AX_AXHLINE
  MPL.mt_ax.axhspan = @AX_AXHSPAN
  MPL.mt_ax.axis = @AX_AXIS
  MPL.mt_ax.axline = @AX_AXLINE
  MPL.mt_ax.axvline = @AX_AXVLINE
  MPL.mt_ax.axvspan = @AX_AXVSPAN
  MPL.mt_ax.bar = @AX_BAR
  MPL.mt_ax.bar3d = @AX_BAR3D
  MPL.mt_ax.barh = @AX_BARH
  MPL.mt_ax.bar_label = @AX_BAR_LABEL
  MPL.mt_ax.boxplot = @AX_BOXPLOT
  MPL.mt_ax.broken_barh = @AX_BROKEN_BARH
  MPL.mt_ax.cla = @AX_CLA
  MPL.mt_ax.clabel = @AX_CLABEL
  MPL.mt_ax.contour = @AX_CONTOUR
  MPL.mt_ax.contour3d = @AX_CONTOUR3D
  MPL.mt_ax.contourf = @AX_CONTOURF
  MPL.mt_ax.errorbar = @AX_ERRORBAR
  MPL.mt_ax.eventplot = @AX_EVENTPLOT
  MPL.mt_ax.fill = @AX_FILL
  MPL.mt_ax.fill_between = @AX_FILL_BETWEEN
  MPL.mt_ax.fill_betweenx = @AX_FILL_BETWEENX
  MPL.mt_ax.get_figure = @AX_GET_FIGURE
  MPL.mt_ax.get_legend_handles_labels = @AX_GET_LEGEND_HANDLES_LABELS
  MPL.mt_ax.get_title = @AX_GET_TITLE
  MPL.mt_ax.get_xlim = @AX_GET_XLIM
  MPL.mt_ax.get_ylim = @AX_GET_YLIM
  MPL.mt_ax.grid = @AX_GRID
  MPL.mt_ax.hexbin = @AX_HEXBIN
  MPL.mt_ax.hist = @AX_HIST
  MPL.mt_ax.hist2d = @AX_HIST2D
  MPL.mt_ax.hlines = @AX_HLINES
  MPL.mt_ax.imshow = @AX_IMSHOW
  MPL.mt_ax.invert_xaxis = @AX_INVERT_XAXIS
  MPL.mt_ax.invert_yaxis = @AX_INVERT_YAXIS
  MPL.mt_ax.label_outer = @AX_LABEL_OUTER
  MPL.mt_ax.legend = @AX_LEGEND
  MPL.mt_ax.loglog = @AX_LOGLOG
  MPL.mt_ax.margins = @AX_MARGINS
  MPL.mt_ax.matshow = @AX_MATSHOW
  MPL.mt_ax.minorticks_off = @AX_MINORTICKS_OFF
  MPL.mt_ax.minorticks_on = @AX_MINORTICKS_ON
  MPL.mt_ax.pcolor = @AX_PCOLOR
  MPL.mt_ax.pcolormesh = @AX_PCOLORMESH
  MPL.mt_ax.pie = @AX_PIE
  MPL.mt_ax.plot = @AX_PLOT
  MPL.mt_ax.plot3d = @AX_PLOT3D
  MPL.mt_ax.plot_surface = @AX_PLOT_SURFACE
  MPL.mt_ax.plot_wireframe = @AX_PLOT_WIREFRAME
  MPL.mt_ax.quiver = @AX_QUIVER
  MPL.mt_ax.quiverkey = @AX_QUIVERKEY
  MPL.mt_ax.scatter = @AX_SCATTER
  MPL.mt_ax.scatter3d = @AX_SCATTER3D
  MPL.mt_ax.semilogx = @AX_SEMILOGX
  MPL.mt_ax.semilogy = @AX_SEMILOGY
  MPL.mt_ax.set = @AX_SET
  MPL.mt_ax.set_aspect = @AX_SET_ASPECT
  MPL.mt_ax.set_axis_off = @AX_SET_AXIS_OFF
  MPL.mt_ax.set_axis_on = @AX_SET_AXIS_ON
  MPL.mt_ax.set_box_aspect = @AX_SET_BOX_ASPECT
  MPL.mt_ax.set_box_aspect3d = @AX_SET_BOX_ASPECT3
  MPL.mt_ax.set_facecolor = @AX_SET_FACECOLOR
  MPL.mt_ax.set_rlabel_position = @AX_SET_RLABEL_POSITION
  MPL.mt_ax.set_rlim = @AX_SET_RLIM
  MPL.mt_ax.set_rmax = @AX_SET_RMAX
  MPL.mt_ax.set_rticks = @AX_SET_RTICKS
  MPL.mt_ax.set_spines = @AX_SET_SPINES
  MPL.mt_ax.set_thetagrids = @AX_SET_THETAGRIDS
  MPL.mt_ax.set_thetamax = @AX_SET_THETAMAX
  MPL.mt_ax.set_thetamin = @AX_SET_THETAMIN
  MPL.mt_ax.set_theta_direction = @AX_SET_THETA_DIRECTION
  MPL.mt_ax.set_theta_zero_location = @AX_SET_THETA_ZERO_LOCATION
  MPL.mt_ax.set_title = @AX_SET_TITLE
  MPL.mt_ax.set_xlabel = @AX_SET_XLABEL
  MPL.mt_ax.set_xlim = @AX_SET_XLIM
  MPL.mt_ax.set_xscale = @AX_SET_XSCALE
  MPL.mt_ax.set_xticklabels = @AX_SET_XTICKLABELS
  MPL.mt_ax.set_xticks = @AX_SET_XTICKS
  MPL.mt_ax.set_ylabel = @AX_SET_YLABEL
  MPL.mt_ax.set_ylim = @AX_SET_YLIM
  MPL.mt_ax.set_yscale = @AX_SET_YSCALE
  MPL.mt_ax.set_yticklabels = @AX_SET_YTICKLABELS
  MPL.mt_ax.set_yticks = @AX_SET_YTICKS
  MPL.mt_ax.set_zlabel = @AX_SET_ZLABEL
  MPL.mt_ax.set_zlim = @AX_SET_ZLIM
  MPL.mt_ax.set_zticks = @AX_SET_ZTICKS
  MPL.mt_ax.sharex = @AX_SHAREX
  MPL.mt_ax.sharey = @AX_SHAREY
  MPL.mt_ax.stackplot = @AX_STACKPLOT
  MPL.mt_ax.stairs = @AX_STAIRS
  MPL.mt_ax.stem = @AX_STEM
  MPL.mt_ax.step = @AX_STEP
  MPL.mt_ax.streamplot = @AX_STREAMPLOT
  MPL.mt_ax.table = @AX_TABLE
  MPL.mt_ax.text = @AX_TEXT
  MPL.mt_ax.text3d = @AX_TEXT3D
  MPL.mt_ax.tick_params = @AX_TICK_PARAMS
  MPL.mt_ax.view_init = @AX_VIEW_INIT
  MPL.mt_ax.violinplot = @AX_VIOLINPLOT
  MPL.mt_ax.vlines = @AX_VLINES
  MPL.mt_ax.set_label = @CB_SET_LABEL
  MPL.mt_ax.colorbar = @AX_COLORBAR
  MPL.mt_ax.set_ticks = @CB_SET_TICKS
  MPL.mt_ax.set_ticklabels = @CB_SET_TICKLABELS
  && mt_fig
  MPL.mt_fig.add_axes = @FIG_ADD_AXES
  MPL.mt_fig.add_gridspec = @FIG_ADD_GRIDSPEC
  MPL.mt_fig.add_subplot = @FIG_ADD_SUBPLOT
  MPL.mt_fig.add_subplot_spec = @FIG_ADD_SUBPLOT_SPEC
  MPL.mt_fig.colorbar = @FIG_COLORBAR
  MPL.mt_fig.gca = @FIG_GCA
  MPL.mt_fig.get_axes = @FIG_GET_AXES
  MPL.mt_fig.legend = @FIG_LEGEND
  MPL.mt_fig.savefig = @FIG_SAVEFIG
  MPL.mt_fig.set_dpi = @FIG_SET_DPI
  MPL.mt_fig.set_facecolor = @FIG_SET_FACECOLOR
  MPL.mt_fig.set_size_inches = @FIG_SET_SIZE_INCHES
  MPL.mt_fig.subplots = @FIG_SUBPLOTS
  MPL.mt_fig.subplots_adjust = @FIG_SUBPLOTS_ADJUST
  MPL.mt_fig.suptitle = @FIG_SUPTITLE
  MPL.mt_fig.supxlabel = @FIG_SUPXLABEL
  MPL.mt_fig.supylabel = @FIG_SUPYLABEL
  MPL.mt_fig.text = @FIG_TEXT
  MPL.mt_fig.tight_layout = @FIG_TIGHT_LAYOUT
  MPL.mt_fig.to_svg = @FIG_TO_SVG
  && mt_spine
  MPL.mt_spine.set_bounds = @SPINE_SET_BOUNDS
  MPL.mt_spine.set_color = @SPINE_SET_COLOR
  MPL.mt_spine.set_linestyle = @SPINE_SET_LINESTYLE
  MPL.mt_spine.set_linewidth = @SPINE_SET_LINEWIDTH
  MPL.mt_spine.set_position = @SPINE_SET_POSITION
  MPL.mt_spine.set_visible = @SPINE_SET_VISIBLE
  && mt_axis
  MPL.mt_axis.grid = @AXIS_GRID
  MPL.mt_axis.set_inverted = @AXIS_SET_INVERTED
  MPL.mt_axis.set_label_position = @AXIS_SET_LABEL_POSITION
  MPL.mt_axis.set_major_formatter = @AXIS_SET_MAJOR_FORMATTER
  MPL.mt_axis.set_major_locator = @AXIS_SET_MAJOR_LOCATOR
  MPL.mt_axis.set_minor_locator = @AXIS_SET_MINOR_LOCATOR
  MPL.mt_axis.set_ticks_position = @AXIS_SET_TICKS_POSITION
  MPL.mt_axis.set_visible = @AXIS_SET_VISIBLE
  MPL.mt_axis.tick_right = @AXIS_TICK_RIGHT
  MPL.mt_axis.tick_top = @AXIS_TICK_TOP
  && mt_artiste
  MPL.mt_artiste.get_color = @ART_GET_COLOR
  MPL.mt_artiste.get_label = @ART_GET_LABEL
  MPL.mt_artiste.get_xdata = @ART_GET_XDATA
  MPL.mt_artiste.get_ydata = @ART_GET_YDATA
  MPL.mt_artiste.remove = @ART_REMOVE
  MPL.mt_artiste.set_alpha = @ART_SET_ALPHA
  MPL.mt_artiste.set_array = @ART_SET_ARRAY
  MPL.mt_artiste.set_clim = @ART_SET_CLIM
  MPL.mt_artiste.set_cmap = @ART_SET_CMAP
  MPL.mt_artiste.set_color = @ART_SET_COLOR
  MPL.mt_artiste.set_data = @ART_SET_DATA
  MPL.mt_artiste.set_edgecolor = @ART_SET_EDGECOLOR
  MPL.mt_artiste.set_facecolor = @ART_SET_FACECOLOR
  MPL.mt_artiste.set_height = @ART_SET_HEIGHT
  MPL.mt_artiste.set_label = @ART_SET_LABEL
  MPL.mt_artiste.set_linestyle = @ART_SET_LINESTYLE
  MPL.mt_artiste.set_linewidth = @ART_SET_LINEWIDTH
  MPL.mt_artiste.set_marker = @ART_SET_MARKER
  MPL.mt_artiste.set_offsets = @ART_SET_OFFSETS
  MPL.mt_artiste.set_position = @ART_SET_POSITION
  MPL.mt_artiste.set_sizes = @ART_SET_SIZES
  MPL.mt_artiste.set_text = @ART_SET_TEXT
  MPL.mt_artiste.set_visible = @ART_SET_VISIBLE
  MPL.mt_artiste.set_width = @ART_SET_WIDTH
  MPL.mt_artiste.set_xdata = @ART_SET_XDATA
  MPL.mt_artiste.set_ydata = @ART_SET_YDATA
  MPL.mt_artiste.set_zorder = @ART_SET_ZORDER
  && mt_carte
  MPL.mt_carte.couleur = @CARTE_COULEUR
  MPL.mt_carte.resampled = @CARTE_RESAMPLED
  MPL.mt_carte.reversed = @CARTE_REVERSED
  MPL.mt_carte.set_bad = @CARTE_SET_BAD
  MPL.mt_carte.set_over = @CARTE_SET_OVER
  MPL.mt_carte.set_under = @CARTE_SET_UNDER
  && mt_anim
  MPL.mt_anim.pause = @ANIM_PAUSE
  MPL.mt_anim.resume = @ANIM_RESUME
  MPL.mt_anim.save = @ANIM_SAVE
  MPL.mt_carte.__call = @CARTE_APPELER
  MPL.mt_carte.couleur = @CARTE_APPELER
retourner

fonction PLOT(a1, a2, a3, a4, a5, a6, a7)
retourner AX_PLOT(GCA(), a1, a2, a3, a4, a5, a6, a7)

fonction SCATTER(x, y, s, c, o)
retourner AX_SCATTER(GCA(), x, y, s, c, o)

fonction BAR(x, h, larg, bas, o)
retourner AX_BAR(GCA(), x, h, larg, bas, o)

fonction BARH(y, w, haut, gauche_, o)
retourner AX_BARH(GCA(), y, w, haut, gauche_, o)

fonction BAR_LABEL(cont, labels, o)
retourner AX_BAR_LABEL(GCA(), cont, labels, o)

fonction HIST(x, bins, o)
retourner AX_HIST(GCA(), x, bins, o)

fonction HIST2D(x, y, bins, o)
retourner AX_HIST2D(GCA(), x, y, bins, o)

fonction HEXBIN(x, y, o)
retourner AX_HEXBIN(GCA(), x, y, o)

fonction PIE(x, o)
retourner AX_PIE(GCA(), x, o)

fonction BOXPLOT(donnees, o)
retourner AX_BOXPLOT(GCA(), donnees, o)

fonction VIOLINPLOT(donnees, o)
retourner AX_VIOLINPLOT(GCA(), donnees, o)

fonction ERRORBAR(x, y, yerr, xerr, o)
retourner AX_ERRORBAR(GCA(), x, y, yerr, xerr, o)

fonction FILL_BETWEEN(x, y1, y2, o)
retourner AX_FILL_BETWEEN(GCA(), x, y1, y2, o)

fonction FILL_BETWEENX(y, x1, x2, o)
retourner AX_FILL_BETWEENX(GCA(), y, x1, x2, o)

fonction FILL(x, y, couleur, o)
retourner AX_FILL(GCA(), x, y, couleur, o)

fonction STACKPLOT(x, ys, o)
retourner AX_STACKPLOT(GCA(), x, ys, o)

fonction STEP(x, y, fmt, o)
retourner AX_STEP(GCA(), x, y, fmt, o)

fonction STEM(x, y, o)
retourner AX_STEM(GCA(), x, y, o)

fonction STAIRS(valeurs, bords, o)
retourner AX_STAIRS(GCA(), valeurs, bords, o)

fonction HLINES(y, xmin, xmax, o)
retourner AX_HLINES(GCA(), y, xmin, xmax, o)

fonction VLINES(x, ymin, ymax, o)
retourner AX_VLINES(GCA(), x, ymin, ymax, o)

fonction AXHLINE(y, xmin, xmax, o)
retourner AX_AXHLINE(GCA(), y, xmin, xmax, o)

fonction AXVLINE(x, ymin, ymax, o)
retourner AX_AXVLINE(GCA(), x, ymin, ymax, o)

fonction AXHSPAN(y0, y1, xmin, xmax, o)
retourner AX_AXHSPAN(GCA(), y0, y1, xmin, xmax, o)

fonction AXVSPAN(x0, x1, ymin, ymax, o)
retourner AX_AXVSPAN(GCA(), x0, x1, ymin, ymax, o)

fonction AXLINE(p1, p2, o)
retourner AX_AXLINE(GCA(), p1, p2, o)

fonction EVENTPLOT(positions, o)
retourner AX_EVENTPLOT(GCA(), positions, o)

fonction BROKEN_BARH(xranges, yrange, o)
retourner AX_BROKEN_BARH(GCA(), xranges, yrange, o)

fonction LOGLOG(a1, a2, a3, a4)
retourner AX_LOGLOG(GCA(), a1, a2, a3, a4)

fonction SEMILOGX(a1, a2, a3, a4)
retourner AX_SEMILOGX(GCA(), a1, a2, a3, a4)

fonction SEMILOGY(a1, a2, a3, a4)
retourner AX_SEMILOGY(GCA(), a1, a2, a3, a4)

fonction IMSHOW(z, o)
retourner AX_IMSHOW(GCA(), z, o)

fonction MATSHOW(z, o)
retourner AX_MATSHOW(GCA(), z, o)

fonction PCOLORMESH(a1, a2, a3, o)
retourner AX_PCOLORMESH(GCA(), a1, a2, a3, o)

fonction PCOLOR(a1, a2, a3, o)
retourner AX_PCOLOR(GCA(), a1, a2, a3, o)

fonction CONTOUR(a1, a2, a3, a4, a5)
retourner AX_CONTOUR(GCA(), a1, a2, a3, a4, a5)

fonction CONTOURF(a1, a2, a3, a4, a5)
retourner AX_CONTOURF(GCA(), a1, a2, a3, a4, a5)

fonction CLABEL(cs, niveaux, o)
retourner AX_CLABEL(GCA(), cs, niveaux, o)

fonction QUIVER(a1, a2, a3, a4, a5, a6)
retourner AX_QUIVER(GCA(), a1, a2, a3, a4, a5, a6)

fonction QUIVERKEY(q, x, y, u, texte, o)
retourner AX_QUIVERKEY(GCA(), q, x, y, u, texte, o)

fonction STREAMPLOT(x, y, U, V, o)
retourner AX_STREAMPLOT(GCA(), x, y, U, V, o)

fonction TEXT(x, y, s, o)
retourner AX_TEXT(GCA(), x, y, s, o)

fonction ANNOTATE(s, xy, o)
retourner AX_ANNOTATE(GCA(), s, xy, o)

fonction ARROW(x, y, dx, dy, o)
retourner AX_ARROW(GCA(), x, y, dx, dy, o)

fonction TABLE(o)
retourner AX_TABLE(GCA(), o)

