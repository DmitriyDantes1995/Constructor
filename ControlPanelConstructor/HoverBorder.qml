import QtQuick 2.15

Rectangle {
    anchors.fill: parent
    color: "transparent"
    border.color: "#ff9800"
    border.width: 1
    visible: false
    z: 999

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: parent.visible = true
        onExited: parent.visible = false
    }
}