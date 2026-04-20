import QtQuick 2.0

Image {
    id: root_pad
   signal mySignal()
    source: "images/yellow_pad.png"
    opacity: 0.2

    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root_pad.opacity = 0.6
        }
        onExited: root_pad.opacity = 0.2
        onPressed:
        {
            root_pad.mySignal()
        }
    }
}
