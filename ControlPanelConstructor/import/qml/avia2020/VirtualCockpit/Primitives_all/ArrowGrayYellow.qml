import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
source: "images/CntPanel/ArrowGrayYellow.png"

id: arrowGrayYellow
property int m_angle: 0
    property int buff_value: 0
transform: Rotation {
    angle: m_angle
    origin.x: arrowGrayYellow.width / 2
    origin.y: arrowGrayYellow.height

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
            text: "0"
        }
        ScrollBar {
            id: scrollIndicator
            Layout.fillHeight: true
            Layout.fillWidth: true
            onPositionChanged: {
                arrowGrayYellow.m_angle = position * 360
                buff_value = position * 100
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
