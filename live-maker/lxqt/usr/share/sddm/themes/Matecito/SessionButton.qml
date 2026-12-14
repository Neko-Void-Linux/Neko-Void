import QtQuick

import org.kde.plasma.components as PlasmaComponents3

PlasmaComponents3.ToolButton {
    id: root

    property int currentIndex: -1

    text: {
        const item = instantiator.objectAt(currentIndex)
        return item ? qsTr("Desktop Session: %1").arg(item.text) : qsTr("Desktop Session")
    }
    visible: menu.count > 1

    font.pointSize: Number(config.fontSize)
    font.family: config.font

    Component.onCompleted: {
        currentIndex = sessionModel.lastIndex
    }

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
            model: sessionModel
            onObjectAdded: (index, object) => menu.insertItem(index, object)
            onObjectRemoved: (index, object) => menu.removeItem(object)
            delegate: PlasmaComponents3.MenuItem {
                text: model.name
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
                    root.currentIndex = model.index
                }
            }
        }
    }
}
