import QtQuick
import QtQuick.Layouts

import org.kde.kirigami as Kirigami

RowLayout {
    id: root

    readonly property bool softwareRendering: GraphicsInfo.api === GraphicsInfo.Software
    property date now: new Date()

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.now = new Date()
    }

    Text {
        text: Qt.formatDate(root.now, Qt.DefaultLocaleLongDate)
        color: config.on_surface
        style: root.softwareRendering ? Text.Outline : Text.Normal
        styleColor: root.softwareRendering ? Kirigami.Theme.backgroundColor : "transparent" //no outline, doesn't matter
        font.pointSize: Number(config.fontSize)
        Layout.alignment: Qt.AlignHCenter
        font.family: config.font
    }
    Text {
        text: Qt.formatTime(root.now)
        color: config.on_surface
        style: root.softwareRendering ? Text.Outline : Text.Normal
        styleColor: root.softwareRendering ? Kirigami.Theme.backgroundColor : "transparent" //no outline, doesn't matter
        font.pointSize: Number(config.fontSize)
        Layout.alignment: Qt.AlignHCenter
        font.family: config.font
    }
}
