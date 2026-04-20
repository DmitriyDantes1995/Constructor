import QtQuick 2.0
Image {
    id: root
    property bool m_orient_horiz: false
    property string qId
    property var qData : qubit.getData(qId)
    fillMode: Image.PreserveAspectFit
    source: {

        if(qData.data == 1)
            return "images/Yellow_tumbler_up.svg"
        else
            return "images/Yellow_tumbler_down.svg"
    }
    width: 36.5
    height: 71.5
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

/*##^##
Designer {
    D{i:0;formeditorZoom:0.5}D{i:1}D{i:2}
}
##^##*/
