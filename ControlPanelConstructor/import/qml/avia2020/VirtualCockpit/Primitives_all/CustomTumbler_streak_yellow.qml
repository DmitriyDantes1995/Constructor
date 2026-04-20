import QtQuick 2.0
Image {
    id: root
    property bool m_orient_horiz: false
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 1)
            return "images/zebra_tumbler_up.png"
        else
            return "images/zebra_tumbler_down.png"
    }
    z: 1
    YellowPad{
        id: pad1
        width: root.width / 2
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        onMySignal: {
            qubit.getData(qId).data = 1
        }
    }
    YellowPad {
        id: pad2
        anchors.top: parent.top
        anchors.left: pad1.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom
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
