import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15
import QtQml.Models 2.1

ListView {
    id: listView
    property int pr_model: 0;
    clip: true
    model: ""

    delegate:  Rectangle {
        id: rectObject
        width: parent.width
        height: 200
        radius: 5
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
            width: parent.width
            height: 150
            source: my_path
            fillMode: Image.PreserveAspectFit
            horizontalAlignment: Image.AlignHCenter
            verticalAlignment: Image.AlignVCenter

            TextField {
                id: field
                placeholderText: qsTr("Enter ID")
                width: parent.width
                height: 30
            }
            Text {
                anchors.top: field.bottom
                text: "Позиции: "
            }
            MouseArea {
                anchors.top: field.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                onDoubleClicked:  {
                    if(field.text) {
                        component = Qt.createComponent("ComponentForCreation.qml");
                        if( component.status != Component.Ready )
                        {
                            if( component.status == Component.Error )
                                console.debug("Error:"+ component.errorString() );
                            return;
                        }
                        sprite = component.createObject(workbench, { my_path: subImage.source, my_properties: properties,  my_type: listView.model.type, my_name: field.displayText, z: 2});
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
         policy: ScrollBar.AlwaysOff
    }

    ListModel {

    }

}
