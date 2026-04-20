import QtQuick 2.0
import QtQuick.Layouts 1.3
Rectangle {
   anchors.fill: parent.fill
   color: "black"
    RowLayout {
        anchors.fill: parent
        ColumnLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Rectangle {
                id: upPosition
                Layout.fillHeight: true
                Layout.fillWidth: true
                color: "blue"
            }
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                color: "green"
            }
        }
        ColumnLayout {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                color: "purple"
            }
        }
    }
}
