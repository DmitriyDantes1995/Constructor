import QtQuick 2.0

Image {

    property string qId
    property var qData : qubit.getData(qId)


    source: {
        if(qData.data == 1)
            return "images/CntPanel/StartButton.png"
        else
            return "images/CntPanel/StartButton.png"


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
