import QtQuick 2.0
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.0
Image {
    id: blck
    source: "images/RegulatorBlck.png"
    property int m_angle: 0
    property int buff_value: 0
    property string qId
    property var qData : qubit.getData(qId)
    property var buffqData: qData.data
    transform: Rotation {
        angle: m_angle
        origin.x: blck.width / 2
        origin.y: blck.height / 2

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
            Text {
                id: up_text
                Layout.alignment: Qt.AlignHCenter
                text: "15"
            }
            ScrollBar {
                id: scrollIndicator
                Layout.fillHeight: true
                Layout.fillWidth: true
                onPositionChanged: {

                    qData.data = position * 360
                    m_angle = qData.data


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
