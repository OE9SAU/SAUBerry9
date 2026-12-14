// Änderungsindex | 14.12.2026 | OE9SAU
// - cat_get und cat_send deklariert. Die Tastenfunktion übernimmt
//   die Tastennummer als int statt einer Zeichenkette.

#pragma once
int cat_get(const char *prefix, int *value);
int cat_send(const char *command);
void push_button_handler(int key);
