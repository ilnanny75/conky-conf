# 🚀 Modern Universal Conky (ilnanny edition)

Configurazione Conky svecchiata e ottimizzata per schermi moderni. Funziona su Arch, Debian e Void.

## 🛠️ Requisiti
- **Pacchetti**: `conky-all`, `psmisc`, `smartmontools`, `picom`, `git`.
- **Font**: FiraCode Nerd Font.

## 🔧 Configurazione SSD
Per la salute del disco senza password, usa `sudo visudo` e aggiungi:
`ilnanny ALL=(ALL) NOPASSWD: /usr/sbin/smartctl`

## 🚀 Esecuzione
Lancia lo script dalla cartella:
`./start_conky.sh`
