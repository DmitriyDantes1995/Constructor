import QtQuick 2.0

Rectangle {
    color: "black"
    property string some_text: "0"
    property double size_text: 8
     property bool m_orient_horiz: false
    
    property string qId
    property var qData : qubit.getData(qId)
    
    Text {
        anchors.fill: parent
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        text: some_text
        font.pointSize: size_text
        color: "white"
    }
    transform: Rotation {
        angle: {
            if(m_orient_horiz)
                return -90
            else return 0
        }
    }
}
