import QtQuick
import Qt5Compat.GraphicalEffects

import org.kde.kirigami as Kirigami

Item {
    id: wrapper

    // If we're using software rendering, draw outlines instead of shadows
    // See https://bugs.kde.org/show_bug.cgi?id=398317
    readonly property bool softwareRendering: GraphicsInfo.api === GraphicsInfo.Software

    property bool isCurrent: true

    readonly property var m: model
    property string name
    property string userName
    property string avatarPath
    property string iconSource
    property bool constrainText: true
    property alias nameFontSize: usernameDelegate.font.pointSize
    property int fontSize: Number(config.fontSize) - 1
    signal clicked()

    property real faceSize: Math.min(width, height - usernameDelegate.height - Kirigami.Units.smallSpacing)

    opacity: isCurrent ? 1.0 : 0.7

    Behavior on opacity {
        OpacityAnimator {
            duration: Kirigami.Units.longDuration
        }
    }

    // Draw a translucent background circle under the user picture
    Rectangle {
        anchors.centerIn: imageSource
        width: imageSource.width + 4
        height: width
        radius: width / 2
        color: config.surface_container
    }
    Rectangle {
        anchors.centerIn: imageSource
        width: imageSource.width + 10
        height: width
        radius: width / 2
        color: config.primary
        opacity: 0.6
        z: -1
    }

    Item {
        id: imageSource
        anchors {
            bottom: usernameDelegate.top
            bottomMargin: Kirigami.Units.largeSpacing
            horizontalCenter: parent.horizontalCenter
        }
        Behavior on width {
            PropertyAnimation {
                from: faceSize
                duration: Kirigami.Units.longDuration * 2;
            }
        }
        width: isCurrent ? faceSize : faceSize - Kirigami.Units.largeSpacing
        height: width

        Item {
            id: avatarClip
            anchors.fill: parent
            layer.enabled: true
            layer.effect: OpacityMask {
                maskSource: Item {
                    width: avatarClip.width
                    height: avatarClip.height
                    Rectangle {
                        anchors.fill: parent
                        radius: width / 2
                    }
                }
            }

            //Image takes priority, taking a full path to a file, if that doesn't exist we show an icon
            Image {
                id: face
                source: wrapper.avatarPath || ""
                sourceSize: Qt.size(wrapper.faceSize, wrapper.faceSize)
                fillMode: Image.PreserveAspectCrop
                anchors.fill: parent
            }

            Kirigami.Icon {
                id: faceIcon
                source: wrapper.iconSource || "user-identity"
                visible: face.status === Image.Error || face.status === Image.Null
                anchors.fill: parent
                anchors.margins: Kirigami.Units.gridUnit * 0.5 // because mockup says so...
            }
        }
    }

    Text {
        id: usernameDelegate
        font.pointSize: Math.max(fontSize + 2, Kirigami.Theme.defaultFont.pointSize + 2)
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
        }
        width: constrainText ? parent.width : implicitWidth
        text: wrapper.name
        style: wrapper.softwareRendering ? Text.Outline : Text.Normal
        styleColor: wrapper.softwareRendering ? Kirigami.Theme.backgroundColor : "transparent" //no outline, doesn't matter
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
        color: config.on_surface
        //make an indication that this has active focus, this only happens when reached with keyboard navigation
        font.underline: wrapper.activeFocus
        font.family: config.font
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true

        onClicked: wrapper.clicked()
    }

    Accessible.name: name
    Accessible.role: Accessible.Button
    function accessiblePressAction() { wrapper.clicked() }
}
