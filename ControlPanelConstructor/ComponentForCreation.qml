import QtQuick 2.15
import QtQml.Models 2.1
import QtQuick.Layouts 1.3
import QtQuick.Controls 2.15


Image {
    id: componentForObjectCreation
    property string my_id : "Empty ID"
    property string my_type;
    property string my_subtype;
    property var my_x;
    property var my_y;
    property var my_steps;
    property bool dragActive: Drag.active
    property int new_x
    property int new_y
    property bool select_visible
    property bool select_mode
    property bool mode_visible

    property string source_name
    property var propertyObj

    source: ""
    sourceSize.height: height
    sourceSize.width: width
    Drag.active: dragArea.drag.active
    Drag.hotSpot.x: 0
    Drag.hotSpot.y: 0
    fillMode: Image.PreserveAspectFit
    Component.onCompleted:  {
        if(z <= 0)
            z = 0
        if(z >= 10)
            z = 10
    }
    onOpacityChanged: {
        console.log("opacity objects = " , opacity)
    }



    Rectangle {
        id: selector_id
        anchors.fill: parent
        color: "#5000FF00"
        visible: select_visible
    }

    Rectangle {
        id: save_selector_id
        anchors.fill: parent
        color: "#50FF00FF"
        visible: mode_visible
    }

    Popup {
        id: info_object
        width: 150
        height: 150
        modal: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        ColumnLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: 100
            RowLayout {
                Text {
                    Layout.maximumWidth: 100
                    text: "Вкл"
                }
                TextField {
                    Layout.maximumWidth: 50
                }
            }
            RowLayout {
                height: 50
                Text {
                    Layout.maximumWidth: 100
                    text: "Выкл"
                }
                TextField {
                    Layout.maximumWidth: 50
                }
            }
            Button {
                text: "Save"
                onClicked: {
                    console.log("Данные сохранены")
                    info_object.close();
                }
            }
        }
    }

    Popup {
        id: set_angles
        width: 200
        height: 120
        modal: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        Text {
            id: txt_ang
            anchors.top: parent.top
            anchors.left: parent.left
            width: parent.width
            height: 30
            wrapMode: "WordWrap"
            text: "Введите значение углов для объекта через запятую"
        }
        Rectangle {
            id: area_rect
            border.color: "black"
            border.width: 1
            anchors.top: txt_ang.bottom
            anchors.left: parent.left
            height: 30
            width: parent.width
            TextField {
                id: area_text
                anchors.fill: parent
                placeholderText: qsTr("Введите углы")
            }

        }
        Button {
            anchors.top: area_rect.bottom
            anchors.left: parent.left
            width: parent.width
            anchors.bottom: parent.bottom
            text: "Сохранить"
            onClicked: {
                set_angles.close()
                console.log("area_text = " , area_text.text)
                my_steps = area_text.text.split(",")
                console.log("my_steps = " , my_steps[3])
            }
        }

    }



    Rectangle {
        id: hightligh_rect
        anchors.fill: parent
        border.color: "red"
        border.width: 2
        color: "#00000000"
        visible: false
    }

    MouseArea {
        id: dragArea
        anchors.fill: parent
        drag.target: parent
        acceptedButtons: Qt.AllButtons
        onPressed: {
            if(select_mode)
            {
                console.log("select_mode active")
                mode_visible = !mode_visible
            }
            else
                parent.focus = true
        }
        onClicked: (mouse) => {
                       if(mouse.button == Qt.RightButton)
                       info_object.open()
                   }
        onWheel: {
            if(wheel.angleDelta.y > 0)
            {
                parent.rotation -= 5
            }
            else if (wheel.angleDelta.y < 0)
            {
                parent.rotation += 5
            }
        }
    }



    Text {
        anchors.bottom: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        horizontalAlignment: Qt.AlignHCenter
        font.bold: true
    }

    onActiveFocusChanged: {
        if(focus)
        {
            parent.Drag.active = dragArea.drag.active

            hightligh_rect.visible = true
        }
        else
            hightligh_rect.visible = false
    }

    Keys.onPressed: {
        switch(event.key) {
        case Qt.Key_Left: focus ? componentForObjectCreation.x -= 1 : ""
            break;
        case Qt.Key_Right: focus ? componentForObjectCreation.x += 1 : ""
            break;
        case Qt.Key_Up: focus ? componentForObjectCreation.y -= 1 : ""
            break;
        case Qt.Key_Down: focus ? componentForObjectCreation.y += 1 : ""
            break;
        case Qt.Key_Z: set_angles.open()
            break;
        case Qt.Key_A: opacity -= 0.1
            break;
        case Qt.Key_D: opacity += 0.1
            break;
        case Qt.Key_Delete: {
            for(var i = 0; i < workbench.children.length; i++)
            {
                if(workbench.children[i].focus == true)
                {
                    workbench.children[i].destroy();
                }
            }
        }
        break;
        case Qt.Key_H: { sourceSize.height -=20 , sourceSize.width -= 20;}
        break;
        case Qt.Key_J: { sourceSize.width += 20 , sourceSize.height += 20;}
        break;
        case Qt.Key_C: {
            for(var j = 0; j < workbench.children.length; j++)
            {

                workbench.children[j].focus = true
                workbench.children[j].activeFocus = true
                workbench.children[j].focus = false
                workbench.children[j].activeFocus = false
            }
        }
        break;


        }
    }
}
