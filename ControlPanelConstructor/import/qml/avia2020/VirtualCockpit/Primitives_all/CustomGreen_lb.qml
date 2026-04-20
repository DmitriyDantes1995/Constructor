import QtQuick 2.0

Image {
    id: root 
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 1)
            return "images/Green_lb_on.png"
        else
            return "images/Green_lb_off.png"
    }

    MouseArea {
        anchors.fill: parent
        onPressed: {
            parent.qData.data = 1;
            console.log("qData.data = " , parent.qData.data);
        }
        onReleased: {
            parent.qData.data = 0;
            console.log("qData.data = " , parent.qData.data);
        }
    }
}
