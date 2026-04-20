import QtQuick 2.0

Image {
    id: root
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == 0)
            return "images/block_tumbler_close.png"
        if(qData.data == 1)
            return "images/block_tumbler_open_up.png"
        if(qData.data == 2)
            return "images/block_tumbler_open_down.png"
    }

    Image {
        id: yell_pad_down
        opacity: 0
        visible: true
        source: "images/yellow_pad.png"
        x: 0
        y: 41
        width: 59
        height: 39
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: parent.opacity = 0.6
            onExited: parent.opacity = 0.2
            onPressed: qubit.getData(qId).data  = 2
        }
    }
    Image {
        id: yell_pad_up
        opacity: 0
        visible: true
        source: "images/yellow_pad.png"
        x: 0
        y: 0
        width: 59
        height: 40
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: parent.opacity = 0.6
            onExited: parent.opacity = 0.2
            onPressed: qubit.getData(qId).data = 1
        }
    }
    Image {
        id: yell_pad_close
        opacity: 0.2
        source: "images/yellow_pad.png"
        x: 0
        y: 80
        width: 59
        height: 20
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: parent.opacity = 0.6
            onExited: parent.opacity = 0.2
            onPressed:
            {
                if(qData.data == 2)
                {
                    yell_pad_down.visible = false
                    yell_pad_up.visible = false
                    return qData.data = 0
                }
                if(qData.data == 0)
                {
                    yell_pad_down.visible = true
                    yell_pad_up.visible = true
                    return qData.data = 1
                }

            }
        }
    }
}
