/* SAUBerry9 OE9SAU - nonmodal GTK3 popup, GPL-2.0-or-later */
#include "atu_popup.h"
#include <stdio.h>

static GtkWidget *window, *status_label, *measure, *detail, *button;
static bool cancelled, active;

static const char *message(AtuResult r) {
    switch (r) {
        case AR_WAIT: return "Warte auf HF …";
        case AR_TUNING: return "Stimme ab …";
        case AR_DONE: return "Abstimmung erfolgreich";
        case AR_ABORT: return "Am ATU abgebrochen";
        case AR_TX_LOST: return "HF verloren";
        case AR_MATCH_FAILED: return "SWR-Ziel nicht erreicht";
        case AR_RF_TIMEOUT: return "Keine ausreichende HF";
        case AR_LINK: return "I²C-Verbindung unterbrochen";
        case AR_LIMIT: return "Zeitlimit erreicht (30 s)";
        case AR_RADIO_BUSY: return "TX belegt / nicht freigegeben";
        case AR_RADIO_CHANGED: return "TX-Einstellung geändert / TUNE beendet";
        case AR_CANCEL: return "Abgebrochen";
        case AR_EVENT_CHANGED: return "ATU-Vorgang geändert";
        case AR_NOT_READY: return "ATU nicht bereit";
        default: return "";
    }
}

static void clicked(GtkButton *b, gpointer data) {
    (void)b; (void)data;
    if (active) cancelled = true;
    else atu_popup_hide();
}
static gboolean closed(GtkWidget *w, GdkEvent *e, gpointer data) {
    (void)w; (void)e; (void)data;
    if (active) cancelled = true;
    else atu_popup_hide();
    return TRUE;
}
static void create(GtkWindow *parent) {
    window = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(window), "SAUBerry9 – ATU-100");
    gtk_window_set_transient_for(GTK_WINDOW(window), parent);
    gtk_window_set_destroy_with_parent(GTK_WINDOW(window), TRUE);
    gtk_window_set_modal(GTK_WINDOW(window), FALSE);
    gtk_window_set_keep_above(GTK_WINDOW(window), TRUE);
    gtk_window_set_resizable(GTK_WINDOW(window), FALSE);
    gtk_window_set_position(GTK_WINDOW(window), GTK_WIN_POS_CENTER_ON_PARENT);
    gtk_container_set_border_width(GTK_CONTAINER(window), 16);
    GtkWidget *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 12);
    gtk_container_add(GTK_CONTAINER(window), box);
    status_label = gtk_label_new("");
    measure = gtk_label_new("");
    detail = gtk_label_new("");
    button = gtk_button_new_with_label("Abbrechen");
    gtk_box_pack_start(GTK_BOX(box), status_label, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(box), measure, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(box), detail, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(box), button, FALSE, FALSE, 0);
    g_signal_connect(button, "clicked", G_CALLBACK(clicked), NULL);
    g_signal_connect(window, "delete-event", G_CALLBACK(closed), NULL);
}
void atu_popup_update(GtkWindow *parent, const AtuLogic *s, bool monitor,
                      unsigned long ok, unsigned long errors) {
    if (!window) create(parent);
    active = s->active;
    char line[256];
    snprintf(line, sizeof(line), "<b>%s</b>%s", message(s->result),
             monitor ? " (Monitor)" : "");
    gtk_label_set_markup(GTK_LABEL(status_label), line);
    const AtuFrame *f = &s->frame;
    bool last = (s->result == AR_DONE || s->result == AR_MATCH_FAILED) &&
                (atu_flags(f) & ATU_LAST_VALID) && f->bytes[24] == atu_status(f);
    bool live = active && (atu_flags(f) & ATU_RF);
    if (last || live) {
        snprintf(line, sizeof(line), "<span size=\"x-large\"><b>SWR %.2f   %.1f W</b></span>",
                 atu_u16(f, last ? 14 : 3)/100.0,
                 atu_u16(f, last ? 19 : 11)/10.0);
    } else {
        snprintf(line, sizeof(line), "<span size=\"x-large\">SWR —   — W</span>");
    }
    gtk_label_set_markup(GTK_LABEL(measure), line);
    if (last || live)
        snprintf(line, sizeof(line), "L=%u   C=%u   LC=%u    |    I²C %lu OK / %lu ERR",
                 f->bytes[last ? 21 : 5], f->bytes[last ? 22 : 6],
                 f->bytes[last ? 23 : 7], ok, errors);
    else
        snprintf(line, sizeof(line), "I²C %lu OK / %lu ERR", ok, errors);
    gtk_label_set_text(GTK_LABEL(detail), line);
    gtk_button_set_label(GTK_BUTTON(button), active ? "Abbrechen" : "Schließen");
    if (!gtk_widget_get_visible(window)) gtk_widget_show_all(window);
}
bool atu_popup_cancelled(void) {
    bool answer = cancelled;
    cancelled = false;
    return answer;
}
void atu_popup_hide(void) {
    if (window) gtk_widget_hide(window);
    active = cancelled = false;
}
void atu_popup_destroy(void) {
    if (window) gtk_widget_destroy(window);
    window = status_label = measure = detail = button = NULL;
    active = cancelled = false;
}
