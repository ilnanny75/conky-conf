#!/bin/bash
#============================================================================
# Script di Setup e Avvio Diretto (XFCE Native) - 2026
#============================================================================

REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CONF_DIR=~/.config/conky

echo "🚀 Configurazione Conky per XFCE..."

# 1. Cartelle e Copia
mkdir -p "$CONF_DIR"
cp "$REPO_DIR/conky.conf" "$CONF_DIR/conky.conf"

# 2. Pulizia
pkill -9 conky
sleep 1

# 3. Avvio (Senza Picom, usiamo il compositore di XFCE)
echo "✨ Avvio Conky..."
conky -c "$CONF_DIR/conky.conf" &> /dev/null &

# 4. Refresh forzato
sleep 2
xfdesktop --reload

echo "✅ Completato! Se non vedi trasparenza, controlla:"
echo "Impostazioni -> Regolatore del gestore delle finestre -> Compositore"
exit
