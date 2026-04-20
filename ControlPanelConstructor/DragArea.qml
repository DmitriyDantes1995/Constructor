import QtQuick 2.15

MouseArea {
    anchors.fill: parent
    drag.target: parent
    drag.axis: Drag.XAndYAxis
    cursorShape: Qt.DragMoveCursor
    hoverEnabled: true
    z: 1000
}