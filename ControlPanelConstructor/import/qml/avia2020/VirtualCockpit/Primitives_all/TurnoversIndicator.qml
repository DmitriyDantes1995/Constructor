import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
    id: image
    property int m_angle: 0
    property int buff_value: 0
    property int min_value: 0
    property int max_value: 110
    source: "images/CntPanel/TurnoversIndicator.png"
    Image {
        id: arrowWhite
        source: "images/CntPanel/ArrowWhite.png"
        rotation: 48
        transformOrigin: Item.Bottom
        x: 97
        y: 27
        width: 9
        height: 77
        visible: true
        transform: Rotation {
            angle: m_angle
            origin.x: arrowWhite.width / 2
            origin.y: arrowWhite.height
        }
    }
    MouseArea {
        anchors.fill: parent
        transformOrigin: Item.Bottom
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
                    image.m_angle = position * 342

//                    buff_value = position * 100 + 20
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
    D{i:0;formeditorZoom:1.66;height:203;width:203}D{i:1}D{i:2}
}
##^##*/
