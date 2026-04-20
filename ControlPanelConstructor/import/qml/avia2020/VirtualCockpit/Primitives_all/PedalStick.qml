import QtQuick 2.0
import QtQuick 2.2


Image {
    id: rect
    property string qId_Z
    property var qData_Z : qubit.getData(qId_Z)
    property var buff_qData_Z: qData_Z.data
    property bool invers: false
    property int m_delta: 190
    source: "../images/CStick/shape31.png"
    width: 100
    height: 100

    onBuff_qData_ZChanged: {
        console.log("buff_qData_Z = " , buff_qData_Z)
        if(invers)
            rect.y = buff_qData_Z / 304 + m_delta
        else
            rect.y =(215 - (buff_qData_Z / 304)) + m_delta
    }

    MouseArea {
        anchors.fill: parent
        drag.target: rect
        drag.axis: Drag.YAxis
        drag.minimumY: 0 + m_delta
        drag.maximumY: 215 + m_delta

    }
}
