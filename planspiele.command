#!/bin/zsh
# Planspiele (Team-iPad-Seiten) -> docs/ mit EIGENEM Passwort, eigenes GitHub-Projekt.
# Quelle: Vault, 00 Fachbereiche/03 Politik-Wirtschaft/Planspiele/<Spiel>/*-team.html
# Passwort wird verdeckt abgefragt – nicht gespeichert, nicht in der Shell-History.
cd "$(dirname "$0")"
Q="/Users/zb/AI Helper/GSGB/00 Fachbereiche/03 Politik-Wirtschaft/Planspiele"
fertig(){ read -k1 "?Taste drücken …"; exit ${1:-0}; }

rm -rf originale && mkdir originale
cp "$Q/Silberbucht/9-10_PoWi_2026-12-02_silberbucht-team.html" originale/silberbucht.html || { echo "Silberbucht-Team-Seite fehlt."; fertig 1; }
cp "$Q/Plenum/9-10_PoWi_2026-12-02_plenum-team.html" originale/plenum.html || { echo "Plenum-Team-Seite fehlt."; fertig 1; }
cp index_vorlage.html originale/index.html
ls originale | sed 's/^/  /'; echo

read -s "PW?Passwort für die Planspiele (anders als das Trainer-Passwort): "; echo
read -s "PW2?Passwort wiederholen: "; echo
[[ "$PW" != "$PW2" ]] && { echo "Passwörter stimmen nicht überein."; fertig 1; }
[[ -z "$PW" ]] && { echo "Leeres Passwort."; fertig 1; }

find docs -mindepth 1 -maxdepth 1 ! -name .gitkeep -exec rm -rf {} +
cd originale
STATICRYPT_PASSWORD="$PW" npx --prefix .. staticrypt * -d ../docs --remember 30 \
  --config ../.staticrypt.json \
  -t ../vorlage_planspiele.html \
  --template-title "Planspiele" \
  --template-instructions "Das Planspiel-Passwort bekommst du von deiner Lehrkraft." \
  --template-button "Öffnen" \
  --template-placeholder "Passwort" \
  --template-remember "Passwort 30 Tage merken" \
  --template-error "Falsches Passwort – bitte noch einmal." \
  --template-toggle-show "Passwort anzeigen" \
  --template-toggle-hide "Passwort verbergen"
rc=$?
unset PW PW2
cd ..
(( rc == 0 )) || { echo "StatiCrypt-Fehler (Code $rc)."; fertig 1; }
rm -rf originale
echo "Fertig: $(ls docs/*.html | wc -l | tr -d ' ') verschlüsselte Dateien in docs/."
echo "Adresse: https://gsg-lt.github.io/planspiele/"
git status --short docs
echo; echo "Hochladen mit:  git add -A docs && git commit -m 'Planspiele' && git push"
fertig
