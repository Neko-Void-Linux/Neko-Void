import QtQuick
import QtQuick.Layouts

import org.kde.plasma.components as PlasmaComponents3
import org.kde.plasma.workspace.components as PW
import org.kde.plasma.private.battery
import org.kde.kirigami as Kirigami

RowLayout {
    id: root

    BatteryControlModel {
        id: batteryControl
    }

    spacing: Kirigami.Units.smallSpacing
    visible: batteryControl.hasInternalBatteries

    PW.BatteryIcon {
        id: battery
        pluggedIn: batteryControl.pluggedIn
        hasBattery: batteryControl.hasCumulative
        percent: batteryControl.percent

        Layout.preferredHeight: Math.max(Kirigami.Units.iconSizes.medium, batteryLabel.implicitHeight)
        Layout.preferredWidth: Layout.preferredHeight
        Layout.alignment: Qt.AlignVCenter
    }

    PlasmaComponents3.Label {
        id: batteryLabel
        font.pointSize: Number(config.fontSize)
        font.family: config.font
        color: config.on_surface
        text: qsTr("%1%").arg(batteryControl.percent)
        textFormat: Text.PlainText
        Accessible.name: qsTr("Battery at %1%").arg(batteryControl.percent)
        Layout.alignment: Qt.AlignVCenter
    }
}
