import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.0

Rectangle {
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    anchors.bottomMargin: 5
    height: 50
     property var getChoosenBut:[]
    ColumnLayout {
           anchors.fill: parent
        RowLayout {
           id: row1
           Layout.fillHeight: true
           Layout.fillWidth: true
            TextField {
                id: field_angle
                Layout.fillHeight: true
                Layout.fillWidth: true
                placeholderText: qsTr("Конечный угол")
            }
            TextField {
                id: field_value
                Layout.fillHeight: true
                Layout.fillWidth: true
                placeholderText: qsTr("Конечное значение")
            }
        }
        Button {
            Layout.fillHeight: true
            Layout.fillWidth: true
            text: qsTr("Save")
            onClicked: {
                getChoosenBut.push(field_angle.text , field_value.text)
            }
        }
    }
}


