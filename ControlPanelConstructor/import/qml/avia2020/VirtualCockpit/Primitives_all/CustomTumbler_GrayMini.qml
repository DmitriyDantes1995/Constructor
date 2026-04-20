import QtQuick 2.0
Image {
    id: root
    property bool m_orient_horiz: false
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 1)
            return "images/Gray_MiniTumbler_up.png"
        else
            return "images/Gray_MiniTumbler_down.png"
    }
    width: 30
    height: 56
    z: 1
    YellowPad{
        id: pad1
        height: 28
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

    transform: Rotation {
        angle: {
            if(m_orient_horiz)
                return -90
            else return 0
        }
    }
}
