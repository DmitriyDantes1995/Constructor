import QtQuick 2.0

Image {
    id: btn
    property string qId
    property var qData : qubit.getData(qId)

    source: {
        if(qData.data == 1)
            return "images/RedBtnPsh.png"
        else
            return "images/RedBtn.png"
    }


    YellowPad {
        anchors.fill: parent
        onMySignal: {
            if(qData.data == 1)
                qData.data = 0
            else
                qData.data = 1

        }
    }
}

/*##^##
Designer {
    D{i:0;height:33;width:33}D{i:1}
}
##^##*/
