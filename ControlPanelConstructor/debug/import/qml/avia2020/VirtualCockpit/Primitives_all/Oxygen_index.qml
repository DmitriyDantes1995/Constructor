import QtQuick 2.0

Image {
    id: root
    width: 80
    height: 80
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/images/Oxygen_indicator.png"
    property string qId
    property var qData : qubit.getData(qId)
    property int m_angle: qData.data
    Image {
        id: m_arrow
        x: 37
        y: 9
        width: 7
        height: 35
        source: "images/CntPanel/Arrow.png"

        transform: Rotation {
            angle: m_angle
            origin.x: m_arrow.width / 2
            origin.y: m_arrow.height
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:3}D{i:1}
}
##^##*/
