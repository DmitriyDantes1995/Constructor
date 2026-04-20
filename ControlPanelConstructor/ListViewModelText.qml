import QtQuick 2.0
import Qt.labs.folderlistmodel 2.2
import QtQuick.Controls 1.0
ListView  {
    id: listView
    property string properties: "";
    property string select_model;
    property var component;
    property var sprite;
    clip: true

    function slice_mask_type(folder) {
        var index = folder.toString().lastIndexOf("/")
        var str = folder.toString().slice(index + 1,folder.toString().length)
        return str;
    }
    model: folderModel
    delegate:        Rectangle {
        height: 200
        width: parent.width
        border.width: 2
        color: "#6e6e6e"
        Image {
            id: subImage
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            horizontalAlignment: Image.AlignHCenter
            verticalAlignment: Image.AlignVCenter
            source: fileURL
            MouseArea {
                anchors.fill: parent
                onDoubleClicked:  {
//                    var sub_type = slice_mask_subtype(fileBaseName)
                    var type = slice_mask_type(folderModel.folder)
                    console.log("type = " , type)
                    console.log("sub_type = " , fileBaseName)
                    component = Qt.createComponent("ComponentForCreation.qml");
                    sprite = component.createObject(workbench, { source: subImage.source, my_type: type, my_subtype: fileBaseName, z: 1 });
                }
            }
        }
    }

    FolderListModel {
        id: folderModel
        nameFilters: ["*.svg"]
        folder: "file:///"+currentDir+"/Images/Texts"
    }
}
