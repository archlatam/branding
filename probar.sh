#!/usr/bin/env bash
# Uso:
#   ./probar.sh          copia el branding y abre Calamares (sudo calamares -d)
#   ./probar.sh slides   muestra solo la pantalla de instalación (show.qml)
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [[ ${1:-} == slides ]]; then
    exec /usr/lib/qt6/bin/qml -I /usr/share/calamares/qml vista.qml
fi

# Calamares mira primero /etc y después /usr/share
destino=/usr/share/calamares/branding/corelinux
[[ -d /etc/calamares/branding/corelinux ]] && destino=/etc/calamares/branding/corelinux

sudo mkdir -p "$destino"
sudo cp -r corelinux/. "$destino/"
echo "Branding copiado en $destino"
exec sudo calamares -d
