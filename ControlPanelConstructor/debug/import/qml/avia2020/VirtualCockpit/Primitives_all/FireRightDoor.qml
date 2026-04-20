import QtQuick 2.0

Image {
    id: door
source: "images/CntPanel/FireRightDoor.png"
z: 3
YellowPad {
    id: pad1
    anchors.fill: parent
    onMySignal: {

        door.source = "images/CntPanel/FireDoorOpen.png"
        pad1.visible = false
        pad2.visible = true
    }
}
YellowPad {
    id: pad2
    x: 0
    y: 100
    width: 115
    height: 50
    visible: false
    onMySignal: {
        door.source = "images/CntPanel/FireRightDoor.png"
        pad1.visible = true
        pad2.visible = false
    }
}
}
