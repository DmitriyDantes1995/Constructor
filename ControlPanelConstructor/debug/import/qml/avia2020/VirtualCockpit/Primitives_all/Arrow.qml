import QtQuick 2.0
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.0
Image {
    id: m_arrow
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/images/Arrow.png"
    property int m_angle: 0
    transform: Rotation {
        angle: m_angle
        origin.x: m_arrow.width / 2
        origin.y: m_arrow.height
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
                    m_arrow.m_angle = position * 300
//                    buff_value = position * 25
                    console.log("m_angle = " , m_arrow.m_angle)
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
