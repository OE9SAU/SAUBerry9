# Radioberry-Erstinstallation auf sauberry9

## Bekannter Sollstand

| Bereich | Einstellung | Stand auf der früheren Installation |
|---|---|---|
| Raspberry Pi | Pi 4 Model B Rev. 1.4, Raspberry Pi OS Bookworm Desktop, ARM64 | Geprüft |
| Netzwerk und SSH | Hostname `sauberry9`, Benutzer `pi`, WLAN über `wlan0`, SSH über die WLAN-IP | PuTTY funktionierte |
| Radioberry | FPGA `10CL016`, Pi-4-Installer Option `1`, Treibergerät `/dev/radioberry` | FPGA-Gateware geladen und Dienst aktiv |
| piHPSDR | DL1YCF `Rel-2.3`, gebaut mit `GPIO=OFF` | Start bestätigt |
| Desktop-Symbol | `pihpsdr.desktop` aus dem piHPSDR-Installationsskript | Zum manuellen Start vorgesehen |
| Discovery | Nur **Protocol 1**, **Auto start if only one device**, **Radio IP Addr** leer | Genau ein Eintrag auf `wlan0`, Radioberry startete direkt |
| CAT / RIGCTL | TCP-Port `19090` | Console konnte verbinden |
| Radioberry Console | Zielversion **OE9SAU v2.4.2**. Der bisherige Dienst startet `rbc_comm` als Benutzer `pi` mit Pico an `/dev/ttyACM0`. | Autostart auf der früheren Installation bestätigt. Der Bezugslink für v2.4.2 folgt. |
| Ausschalten | GPIO14 schaltet direkt aus, GPIO15 löst den Latch, HDMI-Textkonsole mit 5 Sekunden Pause | Einstellungen und Installer erstellt |

Der damalige Kernel war `6.12.119+rpt-rpi-v8`. Bei einer neuen Installation müssen die Header zum **aktuell laufenden** Kernel passen. **piHPSDR Rel-2.3** und **Console OE9SAU v2.4.2** sind die Versionsnummern unterschiedlicher Programme.

## Installationsdateien aus Git holen

Für die Anleitung und die Vorlagen reicht ein Checkout des Ordners
`how-to-install`. Bei einem vorhandenen Checkout kannst du die Dateien
direkt aus diesem Ordner verwenden.

```bash
clear
git clone --depth 1 --filter=blob:none --sparse https://github.com/OE9SAU/SAUBerry9.git "$HOME/SAUBerry9" &&
git -C "$HOME/SAUBerry9" sparse-checkout set how-to-install
```

## 1. Raspberry Pi OS, WLAN und SSH

Im Raspberry Pi Imager Raspberry Pi OS **64-Bit mit Desktop (Bookworm)** verwenden, Hostname `sauberry9`, Benutzer `pi` und das WLAN einrichten. **SSH aktivieren**. Für die bisherige Anmeldung mit PuTTY **Passwort-Authentifizierung** wählen.

Wenn der Pi schon am Desktop läuft, lässt sich SSH unter **Kontrollzentrum → Schnittstellen → SSH** einschalten. Die IP für PuTTY steht mit `ip -br -4 addr show wlan0` am Pi-Desktop zur Verfügung. Falls PuTTY nur `Server sent: publickey` anbietet und du Passwortanmeldung brauchst, wurde für dieses Setup auf dem Pi in `/etc/ssh/sshd_config.d/01-local.conf` folgende Zeile verwendet:

```text
PasswordAuthentication yes
```

Danach die SSH-Konfiguration prüfen und neu laden:

```bash
clear
sudo sshd -t && sudo systemctl reload ssh
```

Referenz: [Raspberry Pi OS – SSH](https://www.raspberrypi.com/documentation/computers/remote-access.html).

## 2. Radioberry-Treiber und Gateware

Mit der Platine **10CL016** im Pi-4-Installer **Option 1** wählen. Vorher Modell, Architektur und Kernel-Header prüfen:

```bash
clear
tr -d '\0' </proc/device-tree/model
printf '\n'
dpkg --print-architecture
uname -r
ls -ld "/lib/modules/$(uname -r)/build"
```

Falls der `build`-Pfad fehlt, auf dem Raspberry-Pi-Kernel die passenden Header bereitstellen und den Vergleich nach einem gegebenenfalls nötigen Neustart wiederholen. Beim früheren Pi wurden die Header über `linux-headers-rpi-v8` bereitgestellt.

Den auf diesem Pi bereits erfolgreich verwendeten Pi-4-Installer starten:

```bash
clear
cd "$(mktemp -d)" &&
wget https://raw.githubusercontent.com/pa3gsb/Radioberry-2.x/master/SBC/rpi-4/releases/dev/radioberry_install.sh &&
bash radioberry_install.sh
```

Bei Erfolg neu starten. Anschließend müssen `/dev/radioberry`, ein aktiver Dienst `radioberry.service` und im Kernel-Log `gateware upload and activation succeeded` erscheinen. Beim alten Pi-4-Pfad ist das Projekt-Release als veraltet markiert. Die obige Kombination ist die hier bereits getestete Basis. [PA3GSB Radioberry-Releases](https://github.com/pa3gsb/Radioberry-2.x/releases).

## 3. piHPSDR bauen, einstellen und automatisch starten

Auf einer frischen Installation den DL1YCF-Zweig separat im Home-Verzeichnis bauen:

```bash
clear
cd /home/pi &&
git clone --branch Rel-2.3 --depth 1 https://github.com/dl1ycf/pihpsdr.git &&
cd pihpsdr &&
./LINUX/libinstall.sh &&
make -j2 GPIO=OFF
```

Am **Pi-Desktop** aus `/home/pi/pihpsdr` mit `./pihpsdr` starten. Im Discovery-Fenster **Protocol 1** und **Auto start if only one device** aktivieren. Andere Discovery-Protokolle abwählen. Das Feld **Radio IP Addr** leer lassen. Wenn bereits eine IP eingegeben wurde, Feld leeren und piHPSDR vollständig beenden und neu öffnen. Die Discovery-Einstellungen in `Rel-2.3` werden bei jedem neuen Start aus den Dateien im Arbeitsverzeichnis geladen.

Wenn trotz leerem Feld ein zusätzlicher TCP-Eintrag auftaucht, war auf der früheren Installation die gespeicherte Datei `ip.addr` die Ursache. Bei geöffnetem piHPSDR zuerst das tatsächliche Arbeitsverzeichnis bestimmen. Die folgende Kette sichert die Datei durch Umbenennen. Anschließend piHPSDR neu starten:

```bash
clear
pi_pid=$(pgrep -n -x pihpsdr) &&
pi_dir=$(readlink "/proc/$pi_pid/cwd") &&
printf 'piHPSDR-Verzeichnis: %s\n' "$pi_dir" &&
if [ -f "$pi_dir/ip.addr" ]; then
    mv -v -- "$pi_dir/ip.addr" "$pi_dir/ip.addr.vor-wlan-$(date +%Y%m%d-%H%M%S)"
fi
```

Im geöffneten Radio unter **Menu → RIGCTL** den TCP-Server mit **Port 19090** aktivieren und das Menü schließen.

Für den Desktop-Autostart als Benutzer `pi` die Vorlage
[pihpsdr.desktop](pihpsdr.desktop) in den XDG-Autostartordner kopieren.

```bash
clear
install -D -m 644 "$HOME/SAUBerry9/how-to-install/pihpsdr.desktop" "$HOME/.config/autostart/pihpsdr.desktop"
```

Für den direkten Start nach dem Einschalten muss der Pi in den **Desktop mit automatischer Anmeldung** von `pi` booten. Die Option ist im Kontrollzentrum unter **System → Desktop Auto Login** oder über `sudo raspi-config` verfügbar.

### Desktop-Symbol für den manuellen Start

`LINUX/libinstall.sh` erstellt einen Desktop-Starter und einen Menüeintrag. Der Starter verwendet das piHPSDR-Symbol aus dem Projekt und startet piHPSDR im selben Arbeitsverzeichnis wie der Autostart. [piHPSDR-Installationsskript](https://github.com/dl1ycf/pihpsdr/blob/Rel-2.3/LINUX/libinstall.sh#L200-L236).

Falls das Symbol am Desktop fehlt, kopiere den erstellten Starter in den tatsächlich konfigurierten Desktop-Ordner. Ein dort vorhandener Starter bleibt erhalten und wird ausführbar gemacht.

```bash
clear
pi_desktop=$(xdg-user-dir DESKTOP) &&
test -n "$pi_desktop" &&
mkdir -p -- "$pi_desktop" &&
{ test -f "$pi_desktop/pihpsdr.desktop" ||
    cp -- "$HOME/pihpsdr/pihpsdr.desktop" "$pi_desktop/pihpsdr.desktop"; } &&
chmod u+x -- "$pi_desktop/pihpsdr.desktop"
```

Referenzen: [piHPSDR-Build mit GPIO=OFF](https://ncanet.co.uk/projects/radioberry-3.html), [DL1YCF Discovery](https://github.com/dl1ycf/pihpsdr/blob/Rel-2.3/src/discovery.c), [Raspberry Pi Desktop-Autologin](https://www.raspberrypi.com/documentation/computers/configuration.html).

## 4. Console OE9SAU v2.4.2 aus Git installieren und als Dienst starten

**Die Erstinstallation von OE9SAU v2.4.2 braucht noch den passenden Quellstand.** Der [Commit mit dem Titel `rbc_v2.4.2`](https://github.com/OE9SAU/SAUBerry9/commit/80833c76d7737e4b950987978da4b431d518c9ca) fügt den Ordner `Application_v2.3` hinzu. Die dortige [Versionskennung in `rbc_comm.c`](https://github.com/OE9SAU/SAUBerry9/blob/80833c76d7737e4b950987978da4b431d518c9ca/Radioberry_Console/Software/Application_v2.3/rbc_comm.c#L28) lautet `2.3`. Die Clone- und Build-Befehle für v2.4.2 werden beim dazugehörigen Quellstand ergänzt.

[rbc-comm.service](rbc-comm.service) enthält die auf der früheren Installation bestätigte Autostart-Konfiguration. Nach dem Build von v2.4.2 prüfen, in welchem Ordner das ausführbare `rbc_comm` liegt, und den `WorkingDirectory` bei Bedarf in der Dienstdatei anpassen.

```bash
clear
sudo install -m 644 "$HOME/SAUBerry9/how-to-install/rbc-comm.service" /etc/systemd/system/rbc-comm.service
sudo nano /etc/systemd/system/rbc-comm.service
```

Aktivieren:

```bash
clear
sudo systemctl daemon-reload &&
sudo systemctl enable --now rbc-comm.service &&
systemctl status rbc-comm.service --no-pager -l
```

Beim Warten ist die Shell der Hauptprozess. Sobald Pico und CAT-Port bereit sind, übernimmt `rbc_comm`. Im Journal prüfen, ob der erwartete Build **2.4.2** startet.

## 5. GPIO-Ausschalter, Latch und sichtbare Bootmeldungen

Der Installer [install-radioberry-shutdown.sh](install-radioberry-shutdown.sh) richtet diese Einstellungen mit Sicherungen ein. Erst wenn die Verdrahtung der bisherigen Console entspricht, den Installer auf der neuen Installation ausführen.

```bash
clear
sudo bash "$HOME/SAUBerry9/how-to-install/install-radioberry-shutdown.sh" --user pi --delay 5
```

| Einstellung | Wert |
|---|---|
| Taster | GPIO14, Pin 8, gegen GND, Pull-up |
| Ausschalt-Signal zum Latch | GPIO15, Pin 10, beim Booten LOW, beim Ausschalten aktiv HIGH |
| Labwc | `XF86PowerOff` beim Loslassen führt `systemctl poweroff` aus |
| Boot-/Shutdown-Konsole | `console=tty1 plymouth.enable=0 ignore_loglevel systemd.show_status=1`, `quiet` und `splash` entfernt |
| Pause | 5 Sekunden am Ende des Ausschaltens vor der Stromtrennung |

Die GPIO-Zeilen in `/boot/firmware/config.txt`:

```ini
dtoverlay=gpio-shutdown,gpio_pin=14,active_low=1,gpio_pull=up
gpio=15=op,dl
dtoverlay=gpio-poweroff,gpiopin=15
```

Danach einmal neu starten. Den Ausschalter erst testen, wenn der Pi vollständig gebootet hat. Das HDMI-Bild bleibt bis zum endgültigen Abschalten abhängig vom Display verfügbar.

## 6. Neue Installation prüfen

Dieser Block liest den aktuellen Stand. Er ändert keine Einstellungen:

```bash
clear
printf '=== System und WLAN ===\n'
hostname
. /etc/os-release
printf '%s | %s | %s\n' "$PRETTY_NAME" "$(dpkg --print-architecture)" "$(uname -r)"
ip -br -4 addr show wlan0
printf '\n=== Dienste ===\n'
for unit in ssh.service radioberry.service rbc-comm.service; do
    printf '%s: ' "$unit"
    systemctl is-active "$unit"
done
printf '\n=== Geräte und Prozesse ===\n'
ls -l /dev/radioberry /dev/ttyACM0
pgrep -a -x 'pihpsdr|rbc_comm'
printf '\n=== CAT-Port 19090 ===\n'
ss -ltn 'sport = :19090'
printf '\n=== Startprotokoll der Console ===\n'
journalctl -b -u rbc-comm.service -n 12 --no-pager
```

Nach einem Kaltstart sollten piHPSDR und die Console automatisch laufen. Am Gerät prüfen, ob genau eine Radioberry gefunden wird und die Tasten und Drehgeber reagieren.
