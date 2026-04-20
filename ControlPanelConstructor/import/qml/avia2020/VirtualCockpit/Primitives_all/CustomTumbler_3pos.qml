import QtQuick 2.0

Image {
    id: root
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 0)
            return "images/tumbler_down.png"
        if(qData.data == 1)
            return "images/tumbler_center.png"
        if(qData.data == 2)
            return "images/tumbler_left.png"

            return "images/tumbler_down.png"
    }
    YellowPad{
        id: pad1
        height: root.height / 3
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        onMySignal: {
            qubit.getData(qId).data = 2
        }
    }
        YellowPad{
            id: pad2
            anchors.top: pad1.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: root.height / 3
            onMySignal: {
               qubit.getData(qId).data = 1
            }
        }

       YellowPad {
           id: pad3
           anchors.top: pad2.bottom
           anchors.left: parent.left
           anchors.bottom: parent.bottom
           anchors.right: parent.right
           onMySignal: {
              qubit.getData(qId).data = 0
           }
       }
}
