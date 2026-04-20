import QtQuick 2.0
Item {
    z: 3
    Image {
        id: door
        anchors.fill: parent
        source: "images/CntPanel/FireLeftDoor.png"

    }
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
            door.source = "images/CntPanel/FireLeftDoor.png"
            pad1.visible = true
            pad2.visible = false
        }
    }


}
/*##^##
Designer {
    D{i:0;formeditorZoom:3;height:149;width:115}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}
}
##^##*/
