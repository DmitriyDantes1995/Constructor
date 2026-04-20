import QtQuick 2.0

Image {
    id: root
    property bool isOn: false

    property string qId
    property var qData : qubit.getData(qId)

    source: {
        "images/Black_btn_push.png"
        if(qData.data == 1)
            return "images/Black_btn_pushOut.png"
        else
            return "images/Black_btn_push.png"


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
            onPressed: qData.data = 1
            onReleased: qData.data = 0
        }
    }
}
