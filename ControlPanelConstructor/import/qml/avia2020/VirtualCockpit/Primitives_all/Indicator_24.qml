import QtQuick 2.0

Image {
    width: 97
    height: 147
    source: "images/CntPanel/Indicator_24.png"


    Image {
        id: pointer_1
        x: 21
        y: 124
        width: 16
        height: 7
        source: "images/CntPanel/RedPointer.png"
        MouseArea {
            anchors.fill: parent
            drag.target: pointer_1
            drag.axis: Drag.YAxis
            drag.minimumY: 20
            drag.maximumY: 120

        }
    }

    Image {
        id: pointer_2
        x: 61
        y: 124
        width: 16
        height: 7
        source: "images/CntPanel/RedPointer2.png"
        MouseArea {
            anchors.fill: parent
            drag.target: pointer_2
            drag.axis: Drag.YAxis
            drag.minimumY: 20
            drag.maximumY: 120

        }
    }



}

/*##^##
Designer {
    D{i:0;formeditorZoom:1.66}D{i:2}D{i:1}D{i:4}D{i:3}
}
##^##*/
