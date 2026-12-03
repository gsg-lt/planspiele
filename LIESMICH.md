# gsgb-planspiele – Team-iPad-Seiten der PoWi-Planspiele

Eigenes GitHub-Projekt mit **eigenem Passwort**, getrennt von den Lerntrainern (`~/gsgb-web`).
Ins Netz geht nur `docs/` (verschlüsselt). Adresse: https://gsg-lt.github.io/planspiele/

| Datei | Zweck |
|---|---|
| `planspiele.command` | Doppelklick: holt die Team-Seiten aus dem Vault (`Planspiele/Silberbucht`, `Planspiele/Plenum`), fragt das Passwort verdeckt ab, verschlüsselt nach `docs/` |
| `index_vorlage.html` | Startseite mit beiden Spielen |
| `vorlage_planspiele.html` | StatiCrypt-Vorlage mit eigenen Merk-Schlüsseln (`…_planspiele`), damit sich gemerkte Passwörter von Trainern, Geschichten und Planspielen auf einem iPad nicht gegenseitig löschen (gleiche Domain gsg-lt.github.io) |
| `.staticrypt.json` | Salt – lokal, nicht ins Repo |

Feste Adressen (für die QR-Codes): `…/planspiele/`, `…/planspiele/silberbucht.html`, `…/planspiele/plenum.html`.
QR-Blatt: `Planspiele/9-10_PoWi_2026-12-03_planspiele-qr.pdf` im Vault.

Einmalig: Repo `planspiele` unter gsg-lt auf github.com anlegen (leer, öffentlich), dann
Settings → Pages → Branch `main`, Ordner `/docs`.
Regeln: keine Schülerdaten, keine Passwortdateien.
