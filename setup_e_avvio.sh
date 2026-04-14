#!/bin/bash
#============================================================================
# Script di Setup e Avvio Diretto (Universale) - 2026
#============================================================================

# 1. Definizione percorsi usando la variabile HOME
REPO_DIR=~/conkyconf
CONF_DIR=~/.config/conky

echo "🚀 Inizio configurazione di Conky per l'utente: $USER"

# 2. Creazione cartella di destinazione
if [ ! -d "$CONF_DIR" ]; then
    echo "📂 Creazione cartella $CONF_DIR..."
    mkdir -p "$CONF_DIR"
fi

# 3. Copia del file (Copia fisica per Git)
if [ -f "$REPO_DIR/conky.conf" ]; then
    echo "💾 Copia di conky.conf in $CONF_DIR..."
    cp "$REPO_DIR/conky.conf" "$CONF_DIR/conky.conf"
else
    echo "⚠️ Errore: Assicurati di aver clonato il repo in ~/conkyconf"
    exit 1
fi

# 4. Pulizia e Avvio Picom
pkill -9 conky
if ! pgrep -x "picom" > /dev/null; then
    picom -b &
    sleep 1
fi

# 5. Avvio Conky
echo "✨ Avvio Conky..."
conky -c "$CONF_DIR/conky.conf" &> /dev/null &

# 6. Refresh Desktop
sleep 2
xfdesktop --reload

echo "✅ Completato correttamente!"
exit
