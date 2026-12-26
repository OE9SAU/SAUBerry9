# Radioberry-Erstinstallation auf sauberry9

> **Aktueller Stand 26.12.2026:** [SAUBerry9 CW UI v0.2 – vollständige Patchkette, DATA/VBAN, Desktop/Autostart und RBC v2.4.7](piHPSDR/current/README.md). Dieser Leitfaden beschreibt die frühere Basisinstallation (RBC 2.4.2, ursprünglicher Autostart). Für die aktuelle Version die verlinkte Anleitung verwenden; nicht beide Auto­start-Methoden gleichzeitig aktivieren.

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
| Radioberry Console | [OE9SAU v2.4.2](../Radioberry_Console/Software/Application_v2.4.2) mit Pico an `/dev/ttyACM0` | Der Dienst startet `rbc_comm` als Benutzer `pi`, sobald Pico und CAT-Port bereit sind. |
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

Der [Quellcode von OE9SAU v2.4.2](../Radioberry_Console/Software/Application_v2.4.2/rbc_comm.c#L41) liegt in `Application_v2.4.2`. Für die Erstinstallation als Benutzer `pi` den Checkout aus [Installationsdateien aus Git holen](#installationsdateien-aus-git-holen) verwenden. Der folgende Block ergänzt den Quellordner bei einem Sparse-Checkout und funktioniert auch mit einem vollständigen Checkout.

```bash
cd "$HOME/SAUBerry9" &&
(
  set -e
  src=Radioberry_Console/Software/Application_v2.4.2
  if [ "$(git config --bool core.sparseCheckout)" = true ]; then
    git sparse-checkout add "$src"
  fi
  cd "$src"
  make -B
  ./rbc_comm -v
)
```

Erst fortfahren, wenn `rbc_comm Version 2.4.2 by OE9SAU` erscheint. Für den RF-Abgleich zwischen Touch und Encoder gibt es die [piHPSDR-Korrektur mit Sicherung und Neukompilierung](piHPSDR/README.md).

Die [Dienstvorlage](rbc-comm.service) verwendet noch den früheren Programmpfad. Der folgende Block setzt beim Installieren das Arbeitsverzeichnis auf den gerade gebauten Stand und sichert eine vorhandene Dienstdatei.

```bash
(
  set -e
  cd /home/pi/SAUBerry9
  app="$PWD/Radioberry_Console/Software/Application_v2.4.2"
  "$app/rbc_comm" -v | grep -F 'Version 2.4.2 by OE9SAU'
  unit=/etc/systemd/system/rbc-comm.service
  if [ -f "$unit" ]; then
    sudo cp -a "$unit" "$unit.bak_$(date +%Y%m%d_%H%M%S)"
  fi
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  sed "s|^WorkingDirectory=.*|WorkingDirectory=$app|" how-to-install/rbc-comm.service > "$tmp"
  sudo install -m 644 "$tmp" "$unit"
  sudo systemctl daemon-reload
  sudo systemctl enable rbc-comm.service
  sudo systemctl restart rbc-comm.service
  systemctl status rbc-comm.service --no-pager -l
)
```

Beim Warten ist die Shell der Hauptprozess. Sobald Pico und CAT-Port bereit sind, übernimmt `rbc_comm`. Im Journal prüfen, ob der erwartete Build **2.4.2** startet.

## 5. Bluetooth abschalten, GPIO-Ausschalter, Latch und sichtbare Bootmeldungen

**Vorher Bluetooth-Tastatur und -Maus durch USB-Geräte ersetzen oder per SSH arbeiten.** Der Installer stoppt und maskiert `bluetooth.service` und `hciuart.service` sofort. Das Overlay `disable-bt` deaktiviert beim Neustart den integrierten Bluetooth-Adapter des Pi 4. WLAN bleibt aktiv. Die Dienstsperre betrifft auch USB-Bluetooth-Adapter.

GPIO14 und GPIO15 werden für Taster und Latch benötigt. Bei aktivierter serieller Konsole oder UART zuerst über `sudo raspi-config` unter **Interface Options → Serial Port** beide Fragen mit **No** beantworten. Vorher die Bootdateien sichern. Der Installer protokolliert den bisherigen Dienstestatus unter `/root/bluetooth-*`.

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

Die Bluetooth- und GPIO-Zeilen in `/boot/firmware/config.txt`:

```ini
dtoverlay=disable-bt
enable_uart=0
dtoverlay=gpio-shutdown,gpio_pin=14,active_low=1,gpio_pull=up
gpio=15=op,dl
dtoverlay=gpio-poweroff,gpiopin=15
```

Danach einmal neu starten. Den Ausschalter erst testen, wenn der Pi vollständig gebootet hat. Das HDMI-Bild bleibt bis zum endgültigen Abschalten abhängig vom Display verfügbar.

## 6. Neue Installation prüfen

Nach dem Neustart sollten beide Dienste jeweils `masked` und `inactive` melden. Ohne externen Bluetooth-Adapter sollte kein HCI-Gerät erscheinen.

```bash
systemctl is-enabled bluetooth.service hciuart.service
systemctl is-active bluetooth.service hciuart.service
ls -d /sys/class/bluetooth/hci* 2>/dev/null || echo "Kein Bluetooth-Adapter erkannt"
```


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

## Änderungsindex

15.12.2026 | OE9SAU | Bluetooth-Dienste und integrierten Adapter abschalten, GPIO14/15 für die Console freihalten.

15.12.2026 | OE9SAU | Erstinstallation, Versionsprüfung und Dienstpfad für RBC 2.4.2 ergänzt.
