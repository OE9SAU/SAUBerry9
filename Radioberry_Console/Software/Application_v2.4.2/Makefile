# Änderungsindex | 14.12.2026 | OE9SAU
# - Abhängigkeiten für Quellen und Header ergänzt. Mit -O2, -Wall,
#   -Wextra und -pthread übersetzt. Abhängigkeit von wiringPi entfernt.

CFLAGS ?= -O2 -Wall -Wextra
rbc_comm: rbc_comm.c button.c button.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -pthread rbc_comm.c button.c $(LDFLAGS) -o $@
.PHONY: clean
clean:
	rm -f rbc_comm rbc_comm.o button.o
