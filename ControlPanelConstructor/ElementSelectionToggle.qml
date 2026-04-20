import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15


ListView {
    id: listView
    property int pr_model: 0
      clip: true
    model: elementModel_lamps
    delegate:  Rectangle {
        id: rectObject
        width: parent.width
        height: 200
                   color: "#6e6e6e"
        Image {
            id: subImage
            height: 150
            width: parent.width
//            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            horizontalAlignment: Image.AlignHCenter
            verticalAlignment: Image.AlignVCenter
            source: my_path
            TextField {
                id: field
                placeholderText: qsTr("Enter ID")
                width: parent.width
                height: 30
            }
            MouseArea {
                anchors.fill: parent
                onDoubleClicked:  {
                    component = Qt.createComponent("ComponentForCreation.qml");
                    sprite = component.createObject(workbench, { my_path: subImage.source, my_properties: properties,  my_type: listView.model.type, my_name: field.displayText});
                }
            }
        }
    }

    ScrollBar.vertical: ScrollBar {
        active: true
        policy: ScrollBar.AlwaysOn
    }

    ListModel {
        id: elementModel_toggle
        property var type: "_toggle"
        ListElement {
            my_path: "qrc:/Images/Toggle/Round_DefaultTumbler_100.svg"
            properties: "_tog1"
        }

        ListElement {
            my_path: "qrc:/Images/Toggle/Pecker_100.svg"
            properties: "_pecker1"
        }
        ListElement {
            my_path: "qrc:/Images/Toggle/Toggle_1.svg"
            properties: "_tog2"
        }
    }

}
