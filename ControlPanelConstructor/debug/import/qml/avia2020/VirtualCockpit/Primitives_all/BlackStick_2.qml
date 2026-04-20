import QtQuick 2.0

Item {
    id: root
    property string qId
    property var qData : qubit.getData(qId)
    width: 64; height: 64

    MouseArea {
        id: mouseArea

        width: 64; height: 64
        //anchors.centerIn: parent

        drag.target: tile

        //onReleased: parent = tile.Drag.target !== null ? tile.Drag.target : root
        drag.maximumX: 20
        drag.maximumY: 20
        drag.minimumX: -20
        drag.minimumY: -20
        Image {
            id: tile
            x: 0
            y: 0
            source: "../images/CStick/BlackStick_2.png"
            width: 52
            height: 52

            states: State {
                when: mouseArea.drag.active
                ParentChange { target: tile; parent: root }
                AnchorChanges { target: tile; anchors.verticalCenter: undefined; anchors.horizontalCenter: undefined }
            }

        }
    }
}
