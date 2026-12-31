# branding

Branding de CoreOS Linux para Calamares, separado para probar cambios sin compilar.

## Probar en la ISO live

    git clone https://github.com/archlatam/branding
    cd branding
    ./probar.sh slides   # solo la pantalla de instalación
    ./probar.sh          # Calamares completo

Después de un `git pull`, cerrá Calamares y volvé a ejecutar el script.

## Pasar los cambios al paquete

    cp -r corelinux/. ~/calamares/src/branding/corelinux/

Luego commit y push en `calamares`, y compilar el paquete.

## Probar el branding archlatam

    ./probar-archlatam.sh slides   # solo la pantalla de instalación
    ./probar-archlatam.sh          # Calamares completo

[archlatam_v1]
SigLevel = Optional TrustAll
Server = https://raw.githubusercontent.com/archlatam/archlatam_v1/main/x86_64
