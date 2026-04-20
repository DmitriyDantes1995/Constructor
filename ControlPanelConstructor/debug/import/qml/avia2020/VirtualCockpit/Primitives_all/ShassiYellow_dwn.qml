import QtQuick 2.0


Image {
    property string qId
    property var qData : qubit.getData(qId)
    id: root
    source: "images/CntPanel/ShassiYellow_dwn.png"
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
           qData.data = 1
        }
    }
    YellowPad {
        id: pad2
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 1
        anchors.bottomMargin: 0
        anchors.top: pad1.bottom
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        onMySignal: {
           qData.data = 0
        }
    }
}
