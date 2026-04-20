import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {

id: arrowWhite
source: "images/CntPanel/ArrowWhite.png"
property int m_angle: 0
    property int buff_value: 0
visible: true
transform: Rotation {
    angle: m_angle
    origin.x: arrowWhite.width / 2
    origin.y: arrowWhite.height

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
                arrowWhite.m_angle = position * 220 - 108
                buff_value = position * 100 + 20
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

/*##^##
Designer {
    D{i:0;autoSize:true;height:0;width:11}D{i:2}D{i:3}
}
##^##*/
