/* SAUBerry9 OE9SAU - nonmodal GTK3 popup, GPL-2.0-or-later */
#ifndef SAUBERRY9_ATU_POPUP_H
#define SAUBERRY9_ATU_POPUP_H
#include <gtk/gtk.h>
#include "atu_logic.h"
GtkWidget *atu_popup_wrap(GtkWidget *content);
bool atu_popup_available(void);
void atu_popup_update(GtkWindow *parent, const AtuLogic *s, bool monitor,
                      unsigned long ok, unsigned long errors);
bool atu_popup_cancelled(void);
void atu_popup_hide(void);
void atu_popup_destroy(void);
#endif
