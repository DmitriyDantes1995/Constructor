import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15
import QtQml.Models 2.1

ListView {
    id: listView
    property int pr_model: 0
    clip: true
    model: elementModel_sub
    spacing: 15

    delegate:  Rectangle {
        id: rectObject
        width: parent.width
        height: 200
        radius: 5
        color: "#6e6e6e"
        Image {
            id: subImage
            width: parent.width
            source: my_path
            fillMode: Image.PreserveAspectFit
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.right: parent.right
            height:  130
            anchors.margins: 15

            MouseArea {
                anchors.fill: parent
                onDoubleClicked:  {
                    component = Qt.createComponent("ComponentForCreation.qml");
                    if( component.status != Component.Ready )
                    {
                        if( component.status == Component.Error )
                            console.debug("Error:"+ component.errorString() );
                        return;
                    }
                    sprite = component.createObject(workbench, { my_path: subImage.source, my_properties: properties, my_type: listView.model.type});
                }
            }
        }
        //        Rectangle {
        //            anchors.bottom: parent.bottom
        //            id: addButton
        //            height: 50
        //            width: parent.width
        //            border.width: 2
        //            border.color: "black"
        //            radius: 5
        //            color: "#454b4d"
        //            Text {
        //                anchors.fill: parent
        //                horizontalAlignment: Qt.AlignHCenter
        //                verticalAlignment: Qt.AlignVCenter
        //                text: "Add Object"
        //                color: "white"
        //                font.pointSize: 15

        //            }
        //            MouseArea {
        //                anchors.fill: parent
        //                onClicked:  {
        //                    component = Qt.createComponent("ComponentForCreation.qml");
        //                    if( component.status != Component.Ready )
        //                    {
        //                        if( component.status == Component.Error )
        //                            console.debug("Error:"+ component.errorString() );
        //                        return;
        //                    }
        //                    sprite = component.createObject(workbench, { my_path: subImage.source, my_properties: properties, my_type: listView.model.type});
        //                }
        //            }
        //        }
    }

    ScrollBar.vertical: ScrollBar {
        active: true
        policy: ScrollBar.AlwaysOff
        //        anchors.leftMargin: 100
    }



    ListModel {
        id: elementModel_sub
        property var type: "_podlozka"
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort001_new.svg"
            properties: "_rb1"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort002_new.svg"
            properties: "_rb2"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort003_new.svg"
            properties: "_rb3"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort003_Shitok_Dvigateli_new.svg"
            properties: "_rb4"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort004_Pitanie_new.svg"
            properties: "_rb5"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort006_Control_Napryazh_System_new.svg"
            properties: "_rb6"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort007_Raspred_Ystroistva_new.svg"
            properties: "_rb7"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort011_Obogrev_new.svg"
            properties: "_rb8"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/RightBort001_new_100.svg"
            properties: "_rb9"
        }
        ListElement {
            my_path: "qrc:/Images/Substrates/su27_background.svg"
            properties: "_rb10"
        }
    }

}
