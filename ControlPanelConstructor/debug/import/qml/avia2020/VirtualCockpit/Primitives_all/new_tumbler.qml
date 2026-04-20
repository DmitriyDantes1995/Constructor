import QtQuick 2.0
Image {
    id: root
//    property int pos: 1
    source: "images/new_tumbler.png"
//    signal m_signal(int pos_signal)


    /*YellowPad{
        id: pad1
        height: root.height / 2
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        onMySignal: {
            m_signal(1)
            root.source = "images/tumbler_with_wall_up.png"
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
            m_signal(2)
            root.source = "images/tumbler_with_wall_down.png"
        }
    }*/
}
