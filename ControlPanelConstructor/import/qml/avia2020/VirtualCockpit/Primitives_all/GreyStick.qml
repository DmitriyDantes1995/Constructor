import QtQuick 2.0
Item {
    id:rec
    property string qId_X
    property string qId_Y
    property var qData_X : qubit.getData(qId_X)
    property var qData_Y : qubit.getData(qId_Y)
    property var buff_qData_X: qData_X.data
    property var buff_qData_Y: qData_Y.data

    onBuff_qData_XChanged: {
//        console.log("buff_qData_X = " , buff_qData_X)
        obj.x = buff_qData_X / 160
    }

    onBuff_qData_YChanged:  {
//        console.log("buff_qData_Y = " , buff_qData_Y)
        obj.y = buff_qData_Y / 160
    }

    Image {
        source: "../images/CStick/GreyStick.png"

        id: obj
        x: 0
        y: 0
        width: 90
        height: 90


        MouseArea {

            anchors.fill: obj
            drag.target: obj

            drag.maximumX: 520 - obj.width
            drag.maximumY: 520 - obj.height
            drag.minimumX: 0
            drag.minimumY: 0

        }
    }


}


