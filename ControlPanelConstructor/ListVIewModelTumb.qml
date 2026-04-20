import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15
import QtQuick.Window 2.2
import Qt.labs.folderlistmodel 2.2

ListView {
    id: listView
    property int pr_model: 0;
    property string properties: "";
    property string select_model;
    property var component;
    property var sprite;
    property int index_type: 0
    clip: true
    function slice_mask_type(folder) {
        var index = folder.toString().lastIndexOf("/")
        var str = folder.toString().slice(index + 1,folder.toString().length)
        return str;
    }
    model:elementModel_tumbl
    FolderListModel {
        id: elementModel_tumbl
        nameFilters: ["*.svg"]
        folder: "file:///"+currentDir+"/Images/Tumblers"
    }
    delegate:  Rectangle {
        id: rectObject
        height: 200
        width: parent.width
        border.width: 2
        color: "#6e6e6e"
        Popup {
            id: popup
            width: 300
            height: 100
            modal: true
            focus: true
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
            Text {
                id: create_obj
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                height: 30
                horizontalAlignment: Qt.AlignHCenter
                font.pointSize: 15
                text: qsTr("Создание нового объекта") + elementModel_tumbl.count
            }
            RowLayout {
                anchors.top: create_obj.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                Button {
                    id: btn_ok
                    Layout.maximumHeight: 30
                    Layout.maximumWidth: 30
                    text: "Ok"
                    onClicked: {
                        var type = slice_mask_type(elementModel_tumbl.folder)
                        console.log("type = " , type)
                        console.log("sub_type = " , fileBaseName)
                        component = Qt.createComponent("ComponentForCreation.qml");
                        sprite = component.createObject(workbench, { source: subImage.source, my_type: type, my_subtype: fileBaseName, z: 1,  my_id: area_id.displayText, propertyObj: "Default"})
                        index_type++
                        popup.close()
                    }
                }
                Rectangle {
                    Layout.preferredWidth: parent.width - btn_ok.width
                    Layout.preferredHeight: 50
                    border.width: 1
                    TextField {
                        id: area_id
                        anchors.fill: parent
                       text: "tbl_type00" + index_type
                    }
                }
            }
        }
        Image {
            id: subImage
            height: 150
            width: parent.width
            fillMode: Image.PreserveAspectFit
            horizontalAlignment: Image.AlignHCenter
            verticalAlignment: Image.AlignVCenter
            source: fileURL
            MouseArea {
                anchors.fill: parent
                onDoubleClicked:  {
                        popup.open()
                }
            }
        }
    }

    ScrollBar.vertical: ScrollBar {
        active: true
        policy: ScrollBar.AlwaysOn
    }

}



