import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/images/Temperature_indicator.png"

    property int m_angle: 0
     property int buff_value: 0
    width: 77
    height: 77
    Image {
        id: mSwitch
        x: 24
        y: 22
        width: 28
        height: 34
        source: "images/Round_DefaultTumbler.png"
        rotation: 30.984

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
                        m_angle = position * 300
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

}

/*##^##
Designer {
    D{i:0;formeditorZoom:3}D{i:3}D{i:4}D{i:1}
}
##^##*/
