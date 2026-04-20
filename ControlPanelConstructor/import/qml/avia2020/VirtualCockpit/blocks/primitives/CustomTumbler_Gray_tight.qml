import QtQuick 2.0
Image {
    id: root
    property bool m_orient_horiz: false
    property string qId
    property var qData : qubit.getData(qId)
    property var buff_qData: qData.data
    fillMode: Image.PreserveAspectFit

    onBuff_qDataChanged: {
        console.log("qData.id = " , qId , "qData.data = "  , qData.data);
    }

    source: {
        if(qData.data == 1)
            return "images/Gray_tight_tumbler_up.svg"
        else
            return "images/Gray_tight_tumbler_dawn.svg"
    }
    z: 1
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
        anchors.top: pad1.bottom
        anchors.left: parent.left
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

