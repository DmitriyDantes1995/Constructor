import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQml.Models 2.1
import QtQuick.Layouts 1.3
import QtQuick.Dialogs
import Qt.labs.platform 1.1
Window {
    id: root
    width: 1920
    height: 1080
    visible: false
    color: "#282828"
    property double scale_x: 1
    property double scale_y: 1
    property double m_origin_x: 0
    property double m_origin_y: 0

    property var my_obj;
    property string my_str;
    property var list_str: []
    property var component;
    property  var sprite;
    signal signalExit
    function settingObjects() {
        my_obj = settingQml.getObjects();
        for(var f in my_obj)
        {
            console.log(" array = " , my_obj[f].length);
            for(var i=0;i < my_obj[f].length;i++)
            {
                if(f == "Substrates")
                    component = Qt.createComponent("Test_Create_Component.qml");
                if(f == "Texts")
                    component = Qt.createComponent("Test_create_component_text.qml")
                if(f == "Buttons")
                    component = Qt.createComponent("Test_create_component_btn.qml")
//                if(f == "Tumblers")
//                {
//                    var mask_subtype = my_obj[f][i]["subtype"].slice(0, my_obj[f][i]["subtype"].indexOf("_"))
//                    console.log("mask_subtype = " , mask_subtype)
//                        if(mask_subtype == "2pos")
//                            component = Qt.createComponent("Test_create_component_tumb_2pos.qml")
//                        if(mask_subtype == "3pos")
//                            component = Qt.createComponent("Test_create_component_tumb_3pos.qml")
//                }
                if( f == "2pos")
                    component = Qt.createComponent("Test_create_component_tumb_2pos.qml")
                if ( f == "3pos")
                    component = Qt.createComponent("Test_create_component_tumb_3pos.qml")
                if(f == "Toggles")
                    component = Qt.createComponent("Test_create_component_toggle.qml")
                if(f == "Lamps")
                    component = Qt.createComponent("Test_create_component_lamp.qml")
                if (component.status == Component.Ready)
                    finishCreation(i,f);
                else
                {
                    component.statusChanged.connect(finishCreation);
                }
            }
        }
    }
    function clearArea() {
        for(var prop = 0; prop < workBench.children.length; prop++)
        {
            if(workBench.children[prop].deleteprop == 2) {
                workBench.children[prop].destroy();
            }
        }
    }

    function mode_set() {
        for(var prop = 0; prop < workBench.children.length; prop++)
        {
            if(workBench.children[prop].mode_set == 0) {
                workBench.children[prop].mode_set = 1
            }
            else
                workBench.children[prop].mode_set = 0
        }
    }
    function finishCreation(i,f) {
        if (component.status == Component.Ready) {
            console.log("СОЗДАНИЕ ОБЪЕКТА")
            sprite = component.createObject(workBench,{iterator: i,
                                                       "x" : my_obj[f][i]["x"],
                                                       "y" : my_obj[f][i]["y"],
                                                       "z" : my_obj[f][i]["z"],
                                                       "width" : my_obj[f][i]["width"],
                                                       "height" : my_obj[f][i]["height"],
                                                       "rotation" : my_obj[f][i]["rotation"]});
            if (sprite == null) {
                // Error Handling
                console.log("Error creating object");
            }
        } else if (component.status == Component.Error) {
            // Error Handling
            console.log("Error loading component:", component.errorString());
        }
    }

    FileDialog {
        id: fileDialog
        nameFilters: ["Image filters (*json)"]
        onAccepted: {
            console.log("fileDialog = " , fileDialog.currentFile)
            console.log("fileDialog = " , fileDialog.file)
            settingQml.readJson(fileDialog.file)
            settingObjects();
        }
    }
    MainMenuView {
        id: main_menu
        anchors.left: parent.left
        anchors.top: parent.top
        width: parent.width
        height: 100
    }

    Rectangle {
        id: workBench
        anchors.top: main_menu.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.topMargin: 5
        radius: 10
        border.color: "black"
        border.width: 3
    }
}
