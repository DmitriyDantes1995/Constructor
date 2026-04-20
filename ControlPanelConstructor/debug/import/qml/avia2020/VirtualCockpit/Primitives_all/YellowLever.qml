import QtQuick 2.0

Image {
    id: lever_1
property string qId
property var qData : qubit.getData(qId)
source: {
    if(qData.data == 1)
        return "images/Lever_up.png"
    else
        return "images/Lever_down.png"
}
YellowPad {
    id: yl_1
    width: lever_1.width / 2
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    onMySignal: {
       qubit.getData(qId).data = 1
    }
}
YellowPad {
    width: lever_1.width / 2
    anchors.top: parent.top
    anchors.left: yl_1.right
    anchors.bottom: parent.bottom
    onMySignal: {
       qubit.getData(qId).data = 0
    }
}

}
