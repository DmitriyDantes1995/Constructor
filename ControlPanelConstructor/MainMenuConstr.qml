import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQml.Models 2.1
import QtQuick.Layouts 1.3
Rectangle {
    id: mainMenuDefault
    width: parent.width
    border.color: "black"
    border.width: 1
    color: "#6e6e6e"
    property bool modeMenuConstrView: false
    property ListModel list_area_id: ListModel {}
    property color list_color
    property bool clear_area
    property bool save_selected_press
    function my_list_id() {
        list_area_id.clear();
        for(var i = 0; i < workbench.children.length; i++)
        {
            if(workbench.children[i].id)
            {
                list_area_id.append({"id" : workbench.children[i].id})
            }
        }
    }
    function select_item(id) {
        for(var i = 0; i < workbench.children.length; i++)
        {
            if(workbench.children[i].id == id)
            {
                console.log("ОКРАШИВАЕМ")
                workbench.children[i].select_visible = true
            }
            else if(workbench.children[i].id != id && workbench.children[i].id != undefined)
                workbench.children[i].select_visible = false
        }
    }

    function select_mode_func(mode) {
        if(mode) {
            select_on_off.text = "Select On"
            bnSelect_on_off.color = "green"
            for(var i = 0; i < workbench.children.length; i++)
            {
                workbench.children[i].select_mode = true
            }

        }
        else {
            for(var j = 0; j < workbench.children.length; j++)
            {
                workbench.children[j].select_mode = false
            }
            select_on_off.text = "Select Off"
            bnSelect_on_off.color = "#282828"
        }
    }
    function zoom_mode_func(zoom_mode)
    {
        if(zoom_mode) {
            zoom_focus.focus = true
            zoomSelect.text = "Zoom On"
            bnZoomActive.color = "green"

        }
        else
        {
            zoom_focus.focus = false
            zoomSelect.text = "Zoom Off"
            bnZoomActive.color = "#282828"
        }
    }

    Item {
        id: zoom_focus
        anchors.fill: parent
        focus: true

        Keys.onPressed: (event)=> {
                            if (event.key == Qt.Key_Minus) {
                                console.log("Minus");
                                event.accepted = true;
                                scale_x /= 1.2
                                scale_y /= 1.2
                            }
                            if (event.key == Qt.Key_Equal) {
                                console.log("Plus");
                                event.accepted = true;
                                scale_x *= 1.2
                                scale_y *= 1.2
                            }
                            if(event.key == Qt.Key_Up)
                            {
                                workbench.y -= 5;
                            }
                            if(event.key == Qt.Key_Down)
                            {
                                workbench.y += 5;
                            }
                            if(event.key == Qt.Key_Left)
                            {
                                workbench.x -= 5;
                            }
                            if(event.key == Qt.Key_Right)
                            {
                                workbench.x += 5;
                            }
                        }
    }
    Rectangle {
        id: bnBottomButtons
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        border.width: 1
        anchors.left: parent.left
        anchors.leftMargin: 5
        color: "#282828"
        radius: 10
        Text {
            id: text_id_saveConf
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "Save Conf File"
            font.bold: true
            color: "white"
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                save_selected_press = false
                saveDialog.open()
            }
            onEntered: {
                text_id_saveConf.color = "lightGreen"
                text_id_saveConf.font.underline = true
            }
            onExited: {
                text_id_saveConf.color = "white"
                text_id_saveConf.font.underline = false
            }
        }
    }
    Popup {
        id: list_id
        width: 200
        height: 500
        x: btn_list_id.x
        y: btn_list_id.y
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        Text {
            id: id_text
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.right: parent.right
            horizontalAlignment: Qt.AlignHCenter
            font.pointSize: 15
            wrapMode: Text.WordWrap
            text: qsTr("List id")
        }
        Rectangle {
            anchors.top: id_text.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            border.color: "black"
            border.width: 1
            ListView {
                id: listView_area_id
                anchors.fill: parent
                model: list_area_id
                highlight: highlight

                delegate: Item {
                    id: item_list_view
                    width: listView_area_id.width
                    height: 30
                    Text {
                        anchors.fill: parent
                        horizontalAlignment: Qt.AlignHCenter
                        verticalAlignment: Qt.AlignVCenter
                        text: model.id
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            listView_area_id.currentIndex = index
                            select_item(model.id)
                        }
                    }
                }
            }
            Component {
                id: highlight
                Rectangle {
                    width: listView_area_id.width; height: 30
                    color: "lightsteelblue"; radius: 5
                    border.color: "black"
                    border.width: 1

                }
            }
        }
    }

    Popup {
        id: double_popup
        width: parent.width
        height: parent.height
        modal: true
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        Text {
            anchors.fill: parent
            horizontalAlignment: Qt.AlignHCenter
            verticalAlignment: Qt.AlignVCenter
            font.pointSize: 15
            text: qsTr("На поле есть одинаковые ID")
        }
    }

    Rectangle {
        id: bnOnOffGrid
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnBottomButtons.right
        anchors.leftMargin: 25
        color: "#282828"

        border.width: 1
        radius: 10
        Text {
            id: text_id_on_off_grid
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "On/Off grid"
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                if(workbench_grid.visible)
                    workbench_grid.visible = false
                else
                    workbench_grid.visible = true
            }
            onEntered: {
                text_id_on_off_grid.color = "lightGreen"
                text_id_on_off_grid.font.underline = true
            }
            onExited: {
                text_id_on_off_grid.color = "white"
                text_id_on_off_grid.font.underline = false
            }
        }
    }

    Rectangle {
        id: bnSelectWall
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnOnOffGrid.right
        anchors.leftMargin: 25
        color: "#282828"
        border.width: 1
        radius: 10
        Text {
            id: text_id_open
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "Open Image"
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                fileDialog.open()
            }
            onEntered: {
                text_id_open.color = "lightGreen"
                text_id_open.font.underline = true
            }
            onExited: {
                text_id_open.color = "white"
                text_id_open.font.underline = false
            }
        }
    }
    Rectangle {
        id: bntextEdit
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnSelectWall.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10
        visible: false
        Text {
            id: text_Edit
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "Text Edit"
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked:  {
                svgEdit.openEdit();
            }
            onEntered: {
                text_Edit.color = "lightGreen"
                text_Edit.font.underline = true
            }
            onExited: {
                text_Edit.color = "white"
                text_Edit.font.underline = false
            }
        }
    }

    Rectangle {
        id: bnScaleWizard
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bntextEdit.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10
        visible: false
        Text {
            id: text_scaleWizard
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "Scale Wizard"
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked:  {
                scaleWizard.openScaleWiz();
            }
            onEntered: {
                text_scaleWizard.color = "lightGreen"
                text_scaleWizard.font.underline = true
            }
            onExited: {
                text_scaleWizard.color = "white"
                text_scaleWizard.font.underline = false
            }
        }
    }

    Rectangle {
        id: bnLoadScene
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnScaleWizard.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10
        Text {
            id: load_Scene
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: qsTr("Load Scene")
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked:  {
                clear_area = true
                loadDialog.open()
            }
            onEntered: {
                load_Scene.color = "lightGreen"
                load_Scene.font.underline = true
            }
            onExited: {
                load_Scene.color = "white"
                load_Scene.font.underline = false
            }
        }
    }
    Rectangle {
        id: bnAddObj
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnLoadScene.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10
        Text {
            id: add_obj
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: qsTr("Add Obj")
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked:  {
                clear_area = false
                loadDialog.open()

            }
            onEntered: {
                add_obj.color = "lightGreen"
                add_obj.font.underline = true
            }
            onExited: {
                add_obj.color = "white"
                add_obj.font.underline = false
            }
        }
    }

    Rectangle {
        id: bnSelect_on_off
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnAddObj.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10

        Text {
            id: select_on_off
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: qsTr("Select Off")
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            property bool select_mode : false;
            onClicked:  {
                select_mode = !select_mode
                select_mode_func(select_mode);

            }
            onEntered: {
                select_on_off.color = "lightGreen"
                select_on_off.font.underline = true
            }
            onExited: {
                select_on_off.color = "white"
                select_on_off.font.underline = false
            }
        }
    }

    Rectangle {
        id: bnSaveSelected
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnSelect_on_off.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10

        Text {
            id: saveSelect
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: qsTr("Save Selected")
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked:  {
                save_selected_press = true
                saveDialog.open()
            }
            onEntered: {
                saveSelect.color = "lightGreen"
                saveSelect.font.underline = true
            }
            onExited: {
                saveSelect.color = "white"
                saveSelect.font.underline = false
            }
        }
    }


    Slider {
        id: slider_opacity
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: bnSaveSelected.right
        anchors.leftMargin: 25
        from: 1
        to: 0
        onPositionChanged: {
            wallworkbench.opacity = position
        }
    }

    ColumnLayout {
        anchors.left: slider_opacity.right
        anchors.leftMargin: 25
        anchors.verticalCenter: parent.verticalCenter
        Switch {
            id: lang_switch
            text: qsTr("RU-EN")
            onClicked: {
                if(position)
                {
                    translator.setTranslation("ru_RU");
                    console.log("RU перевод")
                }
                else
                {
                    translator.setTranslation("en_EN");
                    console.log("EN перевод")
                }
            }
        }
    }

    Button {
        id: btn_list_id
        anchors.right: help_btn.left
        anchors.bottom: parent.bottom
        anchors.top: parent.top
        anchors.rightMargin: 300
        anchors.topMargin: 10
        anchors.bottomMargin: 10
        width: 100
        Text {
            anchors.fill: parent
            horizontalAlignment: Qt.AlignHCenter
            verticalAlignment: Qt.AlignVCenter
            font.pointSize: 15
            text: "List ID"
        }
        onClicked: {
            my_list_id()
            list_id.open()
        }
    }

    Rectangle {
        id: bnZoomActive
        height: parent.height - 30
        width: 100
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: btn_list_id.right
        anchors.leftMargin: 25
        border.width: 1
        color: "#282828"
        radius: 10

        Text {
            id: zoomSelect
            anchors.fill: parent
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: qsTr("Zoom Off")
            color: "white"
            font.bold: true
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            property bool zoom_mode : false;
            onClicked:  {
                zoom_mode = !zoom_mode
                zoom_mode_func(zoom_mode);

            }
            onEntered: {
                zoomSelect.color = "lightGreen"
                zoomSelect.font.underline = true
            }
            onExited: {
                zoomSelect.color = "white"
                zoomSelect.font.underline = false
            }
        }
    }

    Button {
        id: help_btn
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.top: parent.top
        anchors.rightMargin: 100
        anchors.topMargin: 10
        anchors.bottomMargin: 10
        width: 50
        Text {
            anchors.fill: parent
            horizontalAlignment: Qt.AlignHCenter
            verticalAlignment: Qt.AlignVCenter
            font.pointSize: 15
            text: "Help"
        }
    }


    MainView {
        id: mainVieww
    }
}
