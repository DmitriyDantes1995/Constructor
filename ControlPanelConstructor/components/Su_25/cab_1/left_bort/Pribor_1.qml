// Пример Pribor_1.qml
import QtQuick 2.15

Image {
    id: root
    width: 212
    height: 220

    source: "Podlogka_pribor_002.svg"
    property int bolshaya_rotation: 0
    property int malaya_rotation: 0

    Image {
        anchors.centerIn: parent
        source: "Strelka_bloshaya_pribor_002.svg"
        rotation: bolshaya_rotation
    }

    Image {
        anchors.centerIn: parent
        source: "Strelka_malaya_pribor_002.svg"
        rotation: malaya_rotation
        anchors.verticalCenterOffset: 55
        anchors.horizontalCenterOffset: 0
    }
    Text {
        anchors.centerIn: parent
        text: "Pribor 1"
        color: "white"
        font.pixelSize: 14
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