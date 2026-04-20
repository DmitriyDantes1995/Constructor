import QtQuick 2.0

Image {
    id: blackroad_id
    property string qId
    property var qData : qubit.getData(qId)
    source: "images/BlackRoad.png"
    width: 273
    height: 61
    Image {
        id: lever_id
        x: -7
        y: -18
        width: 61
        height: 98
        source: "qrc:/qml/modules/Avia2020/VirtualCockpit/images/RedLever.png"
        MouseArea {
            anchors.fill: parent
            anchors.rightMargin: 0
            anchors.bottomMargin: 0
            anchors.leftMargin: 0
            anchors.topMargin: 0
            drag.target: parent
            drag.axis: Drag.XAxis
            drag.minimumX: 0
            drag.maximumX: blackroad_id.width - parent.width

            onPositionChanged: {
                qData.data = lever_id.x;
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:1.75}D{i:2}D{i:1}
}
##^##*/
