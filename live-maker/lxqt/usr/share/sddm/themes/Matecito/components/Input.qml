import QtQuick
import QtQuick.Controls as QQC2

QQC2.TextField {
    id: control

    placeholderTextColor: config.on_surface_variant
    color: config.on_surface
    font.pointSize: Number(config.fontSize)
    font.family: config.font

    background: Rectangle {
        color: config.surface_container
        border.color: control.focus ? config.primary : config.outline_variant
        border.width: 1
        radius: 10
        width: control.width
        height: width / 9
        opacity: 0.85
        anchors.centerIn: control
    }
}
