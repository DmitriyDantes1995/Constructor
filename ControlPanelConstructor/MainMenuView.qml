import QtQuick 2.0
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQml.Models 2.1
import QtQuick.Layouts 1.3

Rectangle {
    border.color: "black"
    border.width: 1
    color: "#6e6e6e"
    Row {
        spacing: 10
        anchors{
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }
        Rectangle
        {
            id: dwnl_btn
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
                text: "OPEN FILE"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                 hoverEnabled: true
                onClicked: {
                    console.log("open data clicked")
                    fileDialog.open()
                }
                onEntered: {
                    text_id_open.color = "lightGreen"
                    text_id_open.font.underline = true
                }
                onExited: {
                    text_id_open.color = "white"
                    text_id_open.font.underline = false
                }
            }
        }
        Rectangle
        {
            id: clear_btn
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
                text: "clear obj"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                 hoverEnabled: true
                onClicked: {
                    clearArea();
                }
                onEntered: {
                    text_id_clear.color = "lightGreen"
                    text_id_clear.font.underline = true
                }
                onExited: {
                    text_id_clear.color = "white"
                    text_id_clear.font.underline = false
                }
            }
        }

        Rectangle
        {
            id: mode
            width: 200
            height: 50
            border.width: 1
            color: "#282828"
            radius: 10
            Text {
                id: text_id_mode
                anchors.fill: parent
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                font.pointSize: 12
                text: "mode"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                 hoverEnabled: true
                onClicked: {
                    mode_set();
                }
                onEntered: {
                    text_id_mode.color = "lightGreen"
                    text_id_mode.font.underline = true
                }
                onExited: {
                    text_id_mode.color = "white"
                    text_id_mode.font.underline = false
                }
            }
        }


        Rectangle
        {
            id: exit
            width: 200
            height: 50
            border.width: 1
            color: "#282828"
            radius: 10
            Text {
                id: text_id_exit
                anchors.fill: parent
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                font.pointSize: 12
                text: "EXIT"
                color: "white"
            }
            MouseArea {
                anchors.fill: parent
                 hoverEnabled: true
                onClicked: {
                    root.close()
                }
                onEntered: {
                    text_id_exit.color = "lightGreen"
                    text_id_exit.font.underline = true
                }
                onExited: {
                    text_id_exit.color = "white"
                    text_id_exit.font.underline = false
                }
            }
        }

    }
}
