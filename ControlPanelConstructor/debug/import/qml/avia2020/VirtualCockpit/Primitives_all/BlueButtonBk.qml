import QtQuick 2.0

Image {
    id: root
    property bool isOn: false
    property string qId
    property var qData : qubit.getData(qId)

    source: {
        if(qData.data == 1)
            return "../images/CStick/BlueBottonBk_on.png"
        else
            return "../images/CStick/BlueBottonBk.png"
    }

    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/BlueBottonBk_on.png"
        onReleased: root.source = "../images/CStick/BlueBottonBk.png"
        onEntered: {
            console.log("qData buttonBK = ", qData.data);
        }
    }
    }



