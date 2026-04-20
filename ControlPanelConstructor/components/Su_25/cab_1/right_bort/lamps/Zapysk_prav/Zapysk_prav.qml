// Пример Zapysk_prav.qml
import QtQuick 2.15

Image {
    id: root

    property int swtch: 0
    source: (swtch == 0) ? "Zapysk_prav_off.svg" : "Zapysk_prav_on.svg"

    Shortcut {
            sequence: "A"
            context: Qt.WindowShortcut
            onActivated: {
                swtch = !swtch
            }
        }

    // MouseArea для перетаскивания и выделения
    MouseArea {
        id: dragArea
        anchors.fill: parent
        drag.target: parent
        drag.axis: Drag.XAndYAxis
        cursorShape: Qt.DragMoveCursor
        hoverEnabled: true
        
        onPressed: function(event) {
            event.accepted = true
        }
        
        onClicked: function(event) {
            event.accepted = true
            selectItem(parent)

        }
        
        onDoubleClicked: function(event) {
            event.accepted = true
            parent.destroy()
        }
    }
    
    // Рамка при наведении
    Rectangle {
        anchors.fill: parent
        color: "transparent"
        border.color: "#ff9800"
        border.width: 1
        visible: false
        
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: parent.visible = true
            onExited: parent.visible = false
        }
    }
    
    // Рамка выделения (создается динамически из main.qml)
    property var selectionBorder: null
}