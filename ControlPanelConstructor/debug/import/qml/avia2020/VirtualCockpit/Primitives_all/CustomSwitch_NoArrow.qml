import QtQuick 2.0
import QtQuick.Controls 2.0

Item {
    property int m_angle: qData.data * 51
    property string qId
    property double size_text: 8
    property int m_value: 0
    property var qData : qubit.getData(qId)

    property var buff_data: qData.data
    width: 45
    height: 30

    onBuff_dataChanged: {
        console.log("qData.data = " , qData.data);
//        m_angle = buff_data * 51
        m_value = buff_data
    }



    Rectangle {
        x: 0
        y: 10
        width: 11
        height: 11
        color: "black"
        Text {
            id: text1
            anchors.fill: parent
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            text: m_value
            font.pointSize: size_text
            color: "white"
            rotation: -90
        }
    }
    Image {
        id: mSwitch
        x: 14
        y: 0
        width: 30
        height: 30
        source: "images/Switch_No_Arrow.png"
        transform: Rotation {
            angle: m_angle
            origin.x: mSwitch.width / 2
            origin.y: mSwitch.height / 2
        }  
        MouseArea {
            anchors.fill: parent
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
                        qData.data -= 1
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
                        qData.data += 1
                    }
                }
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:8}D{i:2}D{i:1}D{i:5}D{i:6}D{i:3}
}
##^##*/
