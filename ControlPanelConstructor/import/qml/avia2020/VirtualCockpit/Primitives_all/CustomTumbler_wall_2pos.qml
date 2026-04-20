import QtQuick 2.0
Image {
    id: root
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 1)
            return "images/tumbler_with_wall_up.png"
        else
            return "images/tumbler_with_wall_down.png"
    }
    YellowPad{
        id: pad1
        height: root.height / 2
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        onMySignal: {
            qubit.getData(qId).data = 1
        }
    }
    YellowPad {
        id: pad2
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 1
        anchors.top: pad1.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 0
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        onMySignal: {
            qubit.getData(qId).data = 2
        }
    }
}
