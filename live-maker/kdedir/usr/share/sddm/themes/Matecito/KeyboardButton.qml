import QtQuick

import org.kde.plasma.components as PlasmaComponents3

PlasmaComponents3.ToolButton {
    id: root

    property int currentIndex: keyboard.currentLayout

    text: {
        const layout = keyboard.layouts[currentIndex]
        return layout ? qsTr("Keyboard Layout: %1").arg(layout.longName) : qsTr("Keyboard Layout")
    }
    visible: keyboard.layouts.length > 1

    font.pointSize: Number(config.fontSize)
    font.family: config.font

    checkable: true
    checked: menu.opened
    onToggled: {
        if (checked) {
            menu.popup(root, 0, 0)
        } else {
            menu.dismiss()
        }
    }

    PlasmaComponents3.Menu {
        id: menu
        background: Rectangle {
            color: config.surface_container
            border.color: config.outline_variant
            border.width: 1
        }

        Instantiator {
            id: instantiator
            model: keyboard.layouts
            onObjectAdded: (index, object) => menu.insertItem(index, object)
            onObjectRemoved: (index, object) => menu.removeItem(object)
            delegate: PlasmaComponents3.MenuItem {
                text: modelData.longName
                background: Rectangle {
                    color: parent.highlighted ? config.hover : "transparent"
                }
                contentItem: Text {
                    text: parent.text
                    color: config.on_surface
                    font.pointSize: Number(config.fontSize)
                    font.family: config.font
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                    rightPadding: 10
                }
                onTriggered: {
                    keyboard.currentLayout = keyboard.layouts.indexOf(modelData)
                }
            }
        }
    }
}
