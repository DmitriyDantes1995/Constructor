import QtQuick 2.0


Image {
    id: root_pad
   signal mySignal()
    source: "../images/YellowPad2.png"
    opacity: 0
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            root_pad.opacity = 0.2
        }
        onExited: root_pad.opacity = 0
        onPressed:
        {
            root_pad.mySignal()
        }
    }
}
