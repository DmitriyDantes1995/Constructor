import QtQuick 2.0

Image {
    id: root 
    property string qId
    property var qData : qubit.getData(qId)
    fillMode: Image.PreserveAspectFit
    source: {
        if(qData.data == 1)
            return "images/Green_lb_on.svg"
        else
            return "images/Green_lb_off.svg"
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
