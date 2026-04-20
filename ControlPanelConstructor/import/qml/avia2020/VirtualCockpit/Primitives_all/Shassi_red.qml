import QtQuick 2.0

Image {

    id: root
    property string qId
    property var qData : qubit.getData(qId)
    property var buffqData: qData.data
    source: "images/CntPanel/Shassis_1.png"

    onBuffqDataChanged: {
        if(buffqData == 1)
            root.source = "images/CntPanel/Shassis_1.png"
        if(buffqData == 2)
             root.source = "images/CntPanel/Shassis_2.png"
        if(buffqData == 3)
             root.source = "images/CntPanel/Shassis_3.png"
    }

    Item {
        YellowPad {
            x: 38
            width: 265
            height: 56
            y: 177
            onMySignal: qData.data = 2
        }
        YellowPad {
            x: 0
            y:105
            width: 239
            height: 66
            onMySignal: qData.data = 1
        }

        YellowPad {
            x: 245
            y:8
            width: 58
            height: 220
            onMySignal: qData.data = 3
        }
    }
}

/*##^##
Designer {
    D{i:0;height:235;width:304}D{i:2}D{i:3}D{i:4}D{i:1}
}
##^##*/
