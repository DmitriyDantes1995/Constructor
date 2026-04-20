import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
        id: mSwitch
        property int m_angle: 0
        property int buff_value: 0
        property string qId
        property var qData : qubit.getData(qId)
        property var buffqData: qData.data
        source: "images/Round_tumbler_round_arrow.png"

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
            x: parent.width
            width: 50
            height: 150
            modal: true
            focus: true
            visible: false
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
            ColumnLayout {
                anchors.fill: parent
                ScrollBar {
                    id: scrollIndicator
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    onPositionChanged: {
                        qData.data = position * 360
                        m_angle = qData.data
                        buff_value = position * 10 + 15
                        console.log("m_angle = " , mSwitch.m_angle)
                    }
                }
                Text {
                    id: down_text
                    Layout.alignment: Qt.AlignHCenter
                    text: buff_value
                }
            }


        }
}
