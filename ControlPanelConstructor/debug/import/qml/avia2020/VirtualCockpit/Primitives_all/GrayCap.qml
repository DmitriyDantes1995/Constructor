import QtQuick 2.0

Image {
    id: root
    property bool isOn: false
    source: "images/CntPanel/GrayCap.png"
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "images/CntPanel/GrayCapOpen.png"
        onReleased: root.source = "images/CntPanel/GrayCap.png"
    }
}
