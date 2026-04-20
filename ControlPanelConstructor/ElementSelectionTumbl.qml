import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15
import QtQuick.Window 2.2

ListView {
    id: listView
    property int pr_model: 0;
    property string properties: "";
    clip: true
    model: elementModel_tumbl

    delegate:  Rectangle {
        id: rectObject
        width: parent.width
        height: 200
        color: "#6e6e6e"
        Popup {
            id: popup
            width: 300
            height: 70
            modal: true
            focus: true
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
            Text {
                anchors.fill: parent
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                font.pointSize: 15
                text: qsTr("Введите пожалуйста ID объекта")
            }
        }
        Image {
            id: subImage
            height: 150
            width: parent.width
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
            Text {
                anchors.top: field.bottom
                text: "Позиции: " + properties
            }
            MouseArea {
                anchors.top: field.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                onDoubleClicked:  {
                    if(field.text) {
                        component = Qt.createComponent("ComponentForCreation.qml");
                        sprite = component.createObject(workbench, { my_path: subImage.source, my_properties: properties,  my_type: listView.model.type, my_name: field.displayText});
                    }
                    else
                    {
                        popup.open()
                    }

                }
            }
        }
    }

    ScrollBar.vertical: ScrollBar {
        active: true
        policy: ScrollBar.AlwaysOn
    }

    ListModel {
        id: elementModel_tumbl
        property var type: "_tumbl"
        ListElement {
            my_path: "qrc:/Images/Tumblers/Blue_Tumbler_Down_100.svg"
            properties: "_2posBlue"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/Gray_Tumbler_Down_100.svg"
            properties: "_2posGray"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/Yellow_Tumbler_Down_100.svg"
            properties: "_2posYellow"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/Red_TumblerWithLid_open_closed_100.svg"
            properties: "_2posLid"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/close_cap.svg"
            properties: "_2posLid"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/open_cap.svg"
            properties: "_2posLid"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/tumbler_001_down.svg"
            properties: "_2posLid"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/tumbler_001_up.svg"
            properties: "_2posLid"
        }
        ListElement {
            my_path: "qrc:/Images/Tumblers/1.svg"
            properties: "_3pos"
        }
    }

}
