// Vista previa de la pantalla de instalación, sin instalar nada.
import QtQuick
import QtQuick.Window

Window {
    width: 600
    height: 450
    visible: true
    title: "Vista previa: show.qml"

    Loader {
        anchors.fill: parent
        source: "corelinux/show.qml"
    }
}
