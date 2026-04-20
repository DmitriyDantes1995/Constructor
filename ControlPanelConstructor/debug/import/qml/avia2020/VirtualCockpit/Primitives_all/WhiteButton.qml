import QtQuick 2.0

Image {
    id: root
    property string qId
    property var qData : qubit.getData(qId)


    source: {
        "../images/CStick/WhiteButton.png"
        if(qData.data == 1)
            return "../images/CStick/WhiteButtonOn.png"
        else
            return "../images/CStick/WhiteButton.png"


    }
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/WhiteButtonOn.png"
        onReleased: root.source = "../images/CStick/WhiteButton.png"
    }

}


/*##^##
Designer {
    D{i:0;autoSize:true;formeditorZoom:0.75;height:480;width:640}D{i:1}
}
##^##*/
