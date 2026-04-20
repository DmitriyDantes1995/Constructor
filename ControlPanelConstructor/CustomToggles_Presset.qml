import QtQuick 2.0
import QtQuick.Layouts 1.3

Rectangle {
    width: 300
    height: 100
    RowLayout {
        anchors.fill: parent
        Rectangle {
            id: upPosition
            Layout.preferredHeight: parent.height / 2
            Layout.preferredWidth: parent.width / 2
            color: "purple"
        }
        Rectangle {
            //           anchors.fill: parent
            color: "green"
        }
    }

}
