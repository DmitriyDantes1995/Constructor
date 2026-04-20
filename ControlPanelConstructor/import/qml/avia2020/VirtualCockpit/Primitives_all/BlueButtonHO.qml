import QtQuick 2.0

Image {
    id: root
    property bool isOn: false

    property string qId
    property var qData : qubit.getData(qId)
property var buff_qData: qData.data
    onBuff_qDataChanged: {
        console.log("qData.data = " , qData.data);
    }

    source: {
        if(qData.data == 1)
            return "../images/CStick/BlueBottonHo_on.png"
        else
            return "../images/CStick/BlueBottonHo.png"
    }
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/BlueBottonHo_on.png"
        onReleased: root.source = "../images/CStick/BlueBottonHo.png"

        onEntered: {
            console.log("qData buttonHO = ", qData.data);
        }

    }
}
