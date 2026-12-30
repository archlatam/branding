#!/usr/bin/env bash
# Prueba el branding archlatam en la ISO live. No modifica el paquete.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [[ ${1:-} == slides ]]; then
    exec /usr/lib/qt6/bin/qml -I /usr/share/calamares/qml vista-archlatam.qml
fi

sudo mkdir -p /etc/calamares/branding/archlatam
sudo cp -r archlatam/. /etc/calamares/branding/archlatam/

ajustes=/etc/calamares/settings.conf
[[ -f $ajustes ]] || sudo cp /usr/share/calamares/settings.conf "$ajustes"
[[ -f $ajustes.orig ]] || sudo cp "$ajustes" "$ajustes.orig"
sudo sed -i 's/^branding:.*/branding: archlatam/' "$ajustes"

echo "Para volver atrás: sudo cp $ajustes.orig $ajustes"
exec sudo calamares -d
