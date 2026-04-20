import QtQuick 2.0

Rectangle {
    transform: Scale {
        origin.x: m_origin_x
        origin.y: m_origin_y
        xScale: scale_x
        yScale: scale_y
    }

    onScaleChanged: {
        console.log("origin_X workbench x = " , Scale.origin.x)
    }

    MouseArea {
        id: area_workbench
        anchors.fill: parent
        acceptedButtons: Qt.AllButtons
        hoverEnabled: true
    }

    onChildrenChanged:  {
        console.log("Добавлен child объект на сцену")
    }
}
