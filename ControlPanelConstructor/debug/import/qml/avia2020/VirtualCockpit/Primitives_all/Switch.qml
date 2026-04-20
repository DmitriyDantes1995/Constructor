import QtQuick 2.0

Image {
    id: root
    property bool isOn: false
    source: "../images/CStick/SwitchUp.png"
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/SwitchUp.png"
        onReleased: root.source = "../images/CStick/SwitchDwn.png"
    }
}
