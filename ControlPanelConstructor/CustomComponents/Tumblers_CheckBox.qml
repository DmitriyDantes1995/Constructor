import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.0

Item {
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    height: 60
    property var getChoosenBut: buttonGroup.checkedButton.text
    ButtonGroup {
        id: buttonGroup
    }
    RowLayout {
        id: row1
        //        anchors.fill: parent
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 40

        spacing: 0
        //    orientation: ListView.Horizontal
        //    model: ["2pos", "3pos", "5pos"]
        //    delegate: RadioButton {
        //        text: modelData
        //        ButtonGroup.group: buttonGroup
        //    }
        RadioButton {
            text: "2pos"
            ButtonGroup.group: buttonGroup
            Layout.alignment: Qt.AlignTop
        }
        RadioButton {
            text: "3pos"
            ButtonGroup.group: buttonGroup
            Layout.alignment: Qt.AlignTop
        }
        RadioButton {
            text: "5pos"
            ButtonGroup.group: buttonGroup
            Layout.alignment: Qt.AlignTop
        }
    }
}


