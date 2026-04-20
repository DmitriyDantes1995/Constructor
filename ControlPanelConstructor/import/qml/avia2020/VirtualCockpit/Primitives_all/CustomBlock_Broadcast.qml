import QtQuick 2.0
import QtQuick.Controls 2.0

Item {
    property int m_angle: buff_qData * 51
    property int value_text: buff_qData
    property string qId
    property var qData : qubit.getData(qId)
    property int buff_qData: qData.data = 0
    width: 94
    height: 147
    Rectangle {
        id: broad_cast_text
        x: 32
        y: 8
        width: 30
        height: 32
        color: "black"

        Text {
            id: broad_id_text
            anchors.fill: parent
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            color: "white"
            text: value_text
        }
    }
    Image {
        id: m_Plus
        x: 12
        y: 93
        width: 70
        height: 70
        source: "images/Plus_tumbler.png"
        anchors.bottomMargin: 0
        anchors.bottom: parent.bottom
        horizontalAlignment: Qt.AlignHCenter


        transform: Rotation {
            angle: m_angle
            origin.x: m_Plus.width / 2
            origin.y: m_Plus.height / 2
        }
        MouseArea {
            anchors.fill: parent
            anchors.leftMargin: 0
            anchors.topMargin: 0
            hoverEnabled: true
            onClicked: {
                popup.visible = true
            }
        }
        Popup {
            id: popup
            width: parent.width * 2
            height: 30
            y: -height
            x: -width / 4
            padding: 0
            modal: true
            focus: true
            visible: false
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
            Rectangle
            {
                anchors.fill: parent
                color: "black"
                YellowPad {
                    id: left_arrow
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: parent.width / 2
                    Image {
                        anchors.fill: parent
                        source: "images/strelka.png"
                        rotation: 180
                    }
                    onMySignal: {
                        console.log("qData.data = " , buff_qData)
                        if(buff_qData - 1 >= 0)
                            buff_qData -= 1
                    }
                }
                YellowPad {
                    id: right_arrow
                    anchors.left: left_arrow.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    Image {
                        anchors.fill: parent
                        source: "images/strelka.png"

                    }
                    onMySignal: {
                        console.log("qData.data = " , buff_qData)
                        if(buff_qData + 1 <= 7)
                            buff_qData += 1
                    }
                }
            }

        }
    }
}


/*##^##
Designer {
    D{i:0;formeditorZoom:1.5}D{i:2}D{i:1}D{i:5}D{i:6}D{i:3}
}
##^##*/
