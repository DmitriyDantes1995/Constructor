import QtQuick 2.0

Image {
    id: root
    property string qId
    property var qData : qubit.getData(qId)

    property bool isClose: false
    source: "images/button_cap_close.PNG"

    onIsCloseChanged: {
        if(isClose)
        {
            source = "images/button_cap_open.PNG"
             root.y -= root.height
        }
        else
        {
            source = "images/button_cap_close.PNG"
             root.y += root.height
        }
    }

    Image {
        id: root_pad
        anchors.fill: parent
        source: "images/yellow_pad.png"
        opacity: 0.2
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                root_pad.opacity = 0.6
            }
            onExited: root_pad.opacity = 0.2
            onPressed: {
               isClose = !isClose
            }
        }
    }


}

/*##^##
Designer {
    D{i:0;autoSize:true;height:50;width:50}D{i:2}D{i:1}
}
##^##*/
