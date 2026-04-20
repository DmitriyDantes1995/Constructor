import QtQuick 2.0
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15
import QtQuick.Window 2.2
import Qt.labs.folderlistmodel 2.2

ListView  {
    id: listView
    property string properties: "";
    property string select_model;
    property var component;
    property var sprite;
    clip: true
//    function slice_mask_subtype(fileBaseName) {
//        var index = fileBaseName.search("_");
//        var str = fileBaseName.slice(0,index)
//        return str;
//    }

    function slice_mask_type(folder) {
        var index = folder.toString().lastIndexOf("/")
        var str = folder.toString().slice(index + 1,folder.toString().length)
        return str;
    }
    model: folderModel
    delegate:        Rectangle {
        height: 150
        width: parent.width
        border.width: 2
        color: "#00000000"
        border.color: "black"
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
                    sprite = component.createObject(workbench, { source: subImage.source, my_type: type, my_subtype: fileBaseName, z: 0 });
                }
            }
        }
    }

    FolderListModel {
        id: folderModel
        nameFilters: ["*.svg"]
        folder:"file:///"+currentDir+"/Images/Substrates"
    }
}
