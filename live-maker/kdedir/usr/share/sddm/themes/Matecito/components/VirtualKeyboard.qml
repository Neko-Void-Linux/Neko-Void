import QtQuick
import QtQuick.VirtualKeyboard

InputPanel {
    id: inputPanel
    property bool activated: false
    active: activated && InputMethod.visible
    visible: activated
    width: parent.width
}
