import QtQuick 2.0

Image {
    id: arr_black
    property string qId
    property var qData : qubit.getData(qId)

    property var buff_qData: qData.data
    property int m_angle: 0

    transform: Rotation {
        angle: m_angle
        origin.x: arr_black.width / 2
        origin.y: arr_black.height
    }

    onBuff_qDataChanged:  {
        console.log("m_angle arrow black = " , m_angle);
        console.log("buff_data = " , buff_qData);
    m_angle = (buff_qData / 936) - 35

    }

source: "../images/CStick/ArrowBlck.png"
}
