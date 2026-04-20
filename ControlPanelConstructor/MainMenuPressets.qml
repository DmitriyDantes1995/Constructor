import QtQuick 2.0
import QtQuick.Layouts 1.3
Rectangle {
    border.color: "black"
    border.width: 1
    color: "#6e6e6e"
    signal buttons_click
    signal toggle_click
    RowLayout {
        spacing: 10
        anchors{
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }
        Rectangle
        {
            id: presset_button
            width: 200
            height: 50
            border.width: 1
            color: "#282828"
            radius: 10
            Text {
                id: text_id_open
                anchors.fill: parent
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                font.pointSize: 12
                text: "BUTTONS"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked:  {
                    buttons_click();
                }
            }
        }
        Rectangle
        {
            id: presset_toggle
            width: 200
            height: 50
            border.width: 1
            color: "#282828"
            radius: 10
            Text {
                id: text_id_clear
                anchors.fill: parent
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                font.pointSize: 12
                text: "Toggles"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    toggle_click();
                }
            }
        }
    }
}

