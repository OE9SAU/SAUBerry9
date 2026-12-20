/* SAUBerry9 OE9SAU - movable in-window GTK3 ATU popup v0.4, GPL-2.0-or-later.
 * Overlay is inside the main application, not a separately positioned
 * top-level window: works with Wayland and X11 window managers. */
#include "atu_popup.h"
#include "atu_popup_position.h"
#include "atu_popup_values.h"
#include <stdio.h>
#include <string.h>
#include <math.h>

#define POSITION_FILE "atu_popup_position.ini"

static GtkWidget *host, *panel, *status_box, *status_label, *swr_label, *power_label, *detail, *button;
static GtkGesture *drag;
static GtkCssProvider *style;
static GdkScreen *style_screen;
static bool cancelled, active;
static bool have_position, dirty, dragging, have_drag_root;
static int pos_x, pos_y, actual_x, actual_y, drag_x, drag_y;
static double root_x, root_y;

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

static const char *status_class(AtuResult r) {
    if (r == AR_WAIT || r == AR_TUNING) return "atu-wait";
    if (r == AR_DONE) return "atu-done";
    if (r == AR_NONE) return "atu-none";
    return "atu-error";
}

static void load_position(void) {
    GKeyFile *key = g_key_file_new();
    GError *error = NULL;
    have_position = dirty = false;
    pos_x = pos_y = 0;
    if (g_key_file_load_from_file(key, POSITION_FILE, G_KEY_FILE_NONE, NULL)) {
        int x = g_key_file_get_integer(key, "Popup", "X", &error);
        if (!error) {
            int y = g_key_file_get_integer(key, "Popup", "Y", &error);
            if (!error && x >= 0 && y >= 0) {
                pos_x = x;
                pos_y = y;
                have_position = true;
            }
        }
        g_clear_error(&error);
    }
    g_key_file_unref(key);
}

static void save_position(void) {
    if (!have_position || !dirty) return;
    GKeyFile *key = g_key_file_new();
    g_key_file_set_integer(key, "Popup", "X", pos_x);
    g_key_file_set_integer(key, "Popup", "Y", pos_y);
    gsize length = 0;
    gchar *contents = g_key_file_to_data(key, &length, NULL);
    GError *error = NULL;
    if (g_file_set_contents(POSITION_FILE, contents, length, &error)) {
        dirty = false;
    } else {
        g_warning("SAUBerry9 ATU: Popup-Position nicht gespeichert: %s", error->message);
        g_clear_error(&error);
    }
    g_free(contents);
    g_key_file_unref(key);
}

/* GtkOverlay positions the child relative to its main content, independent
 * of the window manager. Clamp on every layout to handle smaller screens. */
static gboolean child_position(GtkOverlay *overlay, GtkWidget *child,
                               GdkRectangle *allocation, gpointer unused) {
    (void)unused;
    if (child != panel) return FALSE;
    GtkRequisition natural;
    gtk_widget_get_preferred_size(child, NULL, &natural);
    int w = MAX(1, gtk_widget_get_allocated_width(GTK_WIDGET(overlay)));
    int h = MAX(1, gtk_widget_get_allocated_height(GTK_WIDGET(overlay)));
    int pw = MIN(w, natural.width);
    int ph = MIN(h, natural.height);
    actual_x = have_position ? atu_position_clamp(pos_x, w, pw) : atu_position_center(w, pw);
    actual_y = have_position ? atu_position_clamp(pos_y, h, ph) : atu_position_center(h, ph);
    *allocation = (GdkRectangle){actual_x, actual_y, pw, ph};
    return TRUE;
}

static void host_destroyed(GtkWidget *widget, gpointer unused) {
    (void)widget; (void)unused;
    host = NULL;
}

GtkWidget *atu_popup_wrap(GtkWidget *content) {
    const char *mode = g_getenv("SAUBERRY9_ATU");
    if (!mode || (strcmp(mode, "monitor") && strcmp(mode, "1"))) return content;
    host = gtk_overlay_new();
    gtk_container_add(GTK_CONTAINER(host), content);
    g_signal_connect(host, "get-child-position", G_CALLBACK(child_position), NULL);
    g_signal_connect(host, "destroy", G_CALLBACK(host_destroyed), NULL);
    load_position();
    return host;
}

bool atu_popup_available(void) { return host != NULL; }

static bool drag_root(GtkGestureDrag *gesture, double *x, double *y) {
    GdkEventSequence *seq = gtk_gesture_single_get_current_sequence(GTK_GESTURE_SINGLE(gesture));
    const GdkEvent *e = gtk_gesture_get_last_event(GTK_GESTURE(gesture), seq);
    return e && gdk_event_get_root_coords(e, x, y);
}

static void drag_begin(GtkGestureDrag *gesture, double x, double y, gpointer unused) {
    (void)x; (void)y; (void)unused;
    if (!host || !panel) return;
    dragging = true;
    drag_x = actual_x;
    drag_y = actual_y;
    have_drag_root = drag_root(gesture, &root_x, &root_y);
    gtk_gesture_set_state(GTK_GESTURE(gesture), GTK_EVENT_SEQUENCE_CLAIMED);
}
static void drag_update(GtkGestureDrag *gesture, double dx, double dy, gpointer unused) {
    (void)unused;
    if (!dragging || !host || !panel) return;
    double x, y;
    if (have_drag_root && drag_root(gesture, &x, &y)) {
        dx = x - root_x;
        dy = y - root_y;
    }
    int w = gtk_widget_get_allocated_width(host), h = gtk_widget_get_allocated_height(host);
    int pw = gtk_widget_get_allocated_width(panel), ph = gtk_widget_get_allocated_height(panel);
    int nx = atu_position_clamp(drag_x + (int)lround(dx), w, pw);
    int ny = atu_position_clamp(drag_y + (int)lround(dy), h, ph);
    if (nx != actual_x || ny != actual_y || have_position) {
        if (!have_position || nx != pos_x || ny != pos_y) {
            have_position = dirty = true;
            pos_x = nx; pos_y = ny;
            gtk_widget_queue_allocate(host);
        }
    }
}
static void drag_end(GtkGestureDrag *gesture, double dx, double dy, gpointer unused) {
    drag_update(gesture, dx, dy, unused);
    dragging = false;
    /* Avoid a synchronous file write while the ATU owns a carrier.
       The usual hide/stop path will persist a position changed during TUNE. */
    if (!active) save_position();
}

static void clicked(GtkButton *b, gpointer data) {
    (void)b; (void)data;
    if (active) cancelled = true;
    else atu_popup_hide();
}

static void panel_destroyed(GtkWidget *w, gpointer unused) {
    (void)w; (void)unused;
    if (style && style_screen)
        gtk_style_context_remove_provider_for_screen(style_screen, GTK_STYLE_PROVIDER(style));
    g_clear_object(&style);
    g_clear_object(&style_screen);
    g_clear_object(&drag);
    panel = status_box = status_label = swr_label = power_label = detail = button = NULL;
    dragging = false;
}

static GtkWidget *measurement(GtkWidget *row, const char *label, GtkWidget **value) {
    GtkWidget *col = gtk_box_new(GTK_ORIENTATION_VERTICAL, 2);
    GtkWidget *title = gtk_label_new(label);
    gtk_widget_set_name(title, "sb9-atu-caption");
    *value = gtk_label_new("—");
    gtk_box_pack_start(GTK_BOX(col), title, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(col), *value, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(row), col, TRUE, TRUE, 0);
    return col;
}

static void create(void) {
    panel = gtk_event_box_new();
    gtk_widget_set_name(panel, "sb9-atu-panel");
    gtk_event_box_set_visible_window(GTK_EVENT_BOX(panel), TRUE);
    gtk_widget_set_size_request(panel, 290, -1);
    GtkWidget *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 8);
    gtk_container_set_border_width(GTK_CONTAINER(box), 12);
    gtk_container_add(GTK_CONTAINER(panel), box);
    GtkWidget *header = gtk_event_box_new();
    gtk_widget_set_name(header, "sb9-atu-drag");
    GtkWidget *title = gtk_label_new("SAUBerry9 ATU");
    gtk_widget_set_margin_top(title, 6);
    gtk_widget_set_margin_bottom(title, 6);
    gtk_container_add(GTK_CONTAINER(header), title);
    gtk_widget_set_tooltip_text(header, "Popup verschieben");
    gtk_box_pack_start(GTK_BOX(box), header, FALSE, FALSE, 0);
    drag = gtk_gesture_drag_new(header);
    gtk_gesture_single_set_button(GTK_GESTURE_SINGLE(drag), GDK_BUTTON_PRIMARY);
    gtk_gesture_single_set_touch_only(GTK_GESTURE_SINGLE(drag), FALSE);
    g_signal_connect(drag, "drag-begin", G_CALLBACK(drag_begin), NULL);
    g_signal_connect(drag, "drag-update", G_CALLBACK(drag_update), NULL);
    g_signal_connect(drag, "drag-end", G_CALLBACK(drag_end), NULL);

    status_box = gtk_event_box_new();
    gtk_widget_set_name(status_box, "sb9-atu-status");
    status_label = gtk_label_new("");
    gtk_label_set_line_wrap(GTK_LABEL(status_label), TRUE);
    gtk_label_set_max_width_chars(GTK_LABEL(status_label), 30);
    gtk_label_set_justify(GTK_LABEL(status_label), GTK_JUSTIFY_CENTER);
    gtk_widget_set_margin_top(status_label, 5);
    gtk_widget_set_margin_bottom(status_label, 5);
    gtk_container_add(GTK_CONTAINER(status_box), status_label);
    gtk_box_pack_start(GTK_BOX(box), status_box, FALSE, FALSE, 0);

    GtkWidget *row = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 12);
    measurement(row, "SWR", &swr_label);
    measurement(row, "Leistung", &power_label);
    gtk_box_pack_start(GTK_BOX(box), row, FALSE, FALSE, 0);
    detail = gtk_label_new("L: — µH   C: — pF   —");
    gtk_label_set_line_wrap(GTK_LABEL(detail), TRUE);
    gtk_label_set_justify(GTK_LABEL(detail), GTK_JUSTIFY_CENTER);
    gtk_box_pack_start(GTK_BOX(box), gtk_separator_new(GTK_ORIENTATION_HORIZONTAL), FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(box), detail, FALSE, FALSE, 0);
    button = gtk_button_new_with_label("Abbrechen");
    gtk_widget_set_size_request(button, -1, 38);
    gtk_box_pack_start(GTK_BOX(box), button, FALSE, FALSE, 0);
    g_signal_connect(button, "clicked", G_CALLBACK(clicked), NULL);
    g_signal_connect(panel, "destroy", G_CALLBACK(panel_destroyed), NULL);

    /* Use the GTK theme's neutral menu/window palette and native buttons.
       Status badges retain fixed, contrasting color pairs in any theme. */
    static const char *css =
        "#sb9-atu-panel { background-color: @theme_bg_color; border: 1px solid shade(@theme_bg_color, 0.72); border-radius: 6px; }"
        "#sb9-atu-panel label { color: @theme_fg_color; }"
        "#sb9-atu-drag { background-color: shade(@theme_bg_color, 0.94); border-radius: 3px; }"
        "#sb9-atu-drag label { font-weight: bold; }"
        "#sb9-atu-status { border-radius: 3px; }"
        "#sb9-atu-status.atu-wait { background-color: #F6CE69; }"
        "#sb9-atu-status.atu-wait label { color: #573A00; }"
        "#sb9-atu-status.atu-done { background-color: #C1DFBC; }"
        "#sb9-atu-status.atu-done label { color: #236723; }"
        "#sb9-atu-status.atu-error { background-color: #FFD1D1; }"
        "#sb9-atu-status.atu-error label { color: #8B1717; }";
    style = gtk_css_provider_new();
    gtk_css_provider_load_from_data(style, css, -1, NULL);
    style_screen = g_object_ref(gtk_widget_get_screen(host));
    gtk_style_context_add_provider_for_screen(style_screen, GTK_STYLE_PROVIDER(style),
                                               GTK_STYLE_PROVIDER_PRIORITY_APPLICATION + 1);

    gtk_widget_show_all(box);
    gtk_widget_set_no_show_all(panel, TRUE);
    gtk_overlay_add_overlay(GTK_OVERLAY(host), panel);
    gtk_overlay_set_overlay_pass_through(GTK_OVERLAY(host), panel, FALSE);
}

void atu_popup_update(GtkWindow *parent, const AtuLogic *s, bool monitor,
                      unsigned long ok, unsigned long errors) {
    (void)parent; (void)ok; (void)errors; /* diagnostics stay in the controller */
    if (!host) { cancelled = true; return; }
    if (!panel) create();
    active = s->active;
    char line[256];
    GtkStyleContext *ctx = gtk_widget_get_style_context(status_box);
    const char *classes[] = {"atu-wait", "atu-done", "atu-none", "atu-error"};
    const char *current = status_class(s->result);
    for (unsigned i = 0; i < G_N_ELEMENTS(classes); ++i) {
        if (strcmp(classes[i], current) == 0) gtk_style_context_add_class(ctx, classes[i]);
        else gtk_style_context_remove_class(ctx, classes[i]);
    }
    snprintf(line, sizeof(line), "<span weight=\"bold\">%s%s</span>",
             message(s->result), monitor ? " (Monitor)" : "");
    gtk_label_set_markup(GTK_LABEL(status_label), line);
    const AtuFrame *f = &s->frame;
    bool last = (s->result == AR_DONE || s->result == AR_MATCH_FAILED) &&
                (atu_flags(f) & ATU_LAST_VALID) && f->bytes[24] == atu_status(f);
    bool live = active && (atu_flags(f) & ATU_RF);
    if (last || live) {
        snprintf(line, sizeof(line), "<span size=\"xx-large\" weight=\"bold\">%.2f</span>", atu_u16(f, last ? 14 : 3)/100.0);
        gtk_label_set_markup(GTK_LABEL(swr_label), line);
        snprintf(line, sizeof(line), "<span size=\"xx-large\" weight=\"bold\">%.1f W</span>",
                 atu_u16(f, last ? 19 : 11)/10.0);
        gtk_label_set_markup(GTK_LABEL(power_label), line);
        atu_format_components(line, sizeof(line), f, last);
    } else {
        gtk_label_set_markup(GTK_LABEL(swr_label), "<span size=\"xx-large\">—</span>");
        gtk_label_set_markup(GTK_LABEL(power_label), "<span size=\"xx-large\">— W</span>");
        snprintf(line, sizeof(line), "L: — µH   C: — pF   —");
    }
    gtk_label_set_text(GTK_LABEL(detail), line);
    gtk_button_set_label(GTK_BUTTON(button), active ? "Abbrechen" : "Schließen");
    if (!gtk_widget_get_visible(panel)) gtk_widget_show(panel);
}

bool atu_popup_cancelled(void) {
    bool answer = cancelled;
    cancelled = false;
    return answer;
}
void atu_popup_hide(void) {
    if (panel) gtk_widget_hide(panel);
    dragging = false;
    save_position();
    active = cancelled = false;
}
void atu_popup_destroy(void) {
    atu_popup_hide();
    if (panel) gtk_widget_destroy(panel);
}
