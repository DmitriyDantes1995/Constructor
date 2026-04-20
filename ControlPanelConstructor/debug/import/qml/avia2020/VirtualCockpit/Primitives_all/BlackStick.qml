import QtQuick 2.0
Image{
    id:root
    source:"../images/CStick/BlackStick.png"
    width: 70
    height:70
    opacity: 1

    property string qId_up
    property string qId_left
    property string qId_right
    property string qId_down
    property var qData_up : qubit.getData(qId_up)
    property var qData_left : qubit.getData(qId_left)
    property var qData_right : qubit.getData(qId_right)
    property var qData_down : qubit.getData(qId_down)

    property var buff_qData_up: qData_up.data
    property var buff_qData_left: qData_left.data
    property var buff_qData_right: qData_right.data
    property var buff_qData_down: qData_down.data

    onBuff_qData_upChanged: {
        if(buff_qData_up)
            root.source = "../images/CStick/BlackStickUp.png"
        else
            root.source = "../images/CStick/BlackStick.png"
    }
    onBuff_qData_leftChanged: {
        if(buff_qData_left)
            root.source = "../images/CStick/BlackStickLeft.png"
        else
            root.source = "../images/CStick/BlackStick.png"
    }
    onBuff_qData_rightChanged: {
        if(buff_qData_right)
            root.source = "../images/CStick/BlackStickRight.png"
        else
            root.source = "../images/CStick/BlackStick.png"
    }
    onBuff_qData_downChanged: {
        if(buff_qData_down)
            root.source = "../images/CStick/BlackStickDwn.png"
        else
            root.source = "../images/CStick/BlackStick.png"
    }

YellowPad2{
id: up_pad
    x: 19
    y: -3

    width: 32
    height: 32
    visible: true
    rotation: -135
    opacity:0
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/BlackStickUp.png"
        onReleased: root.source = "../images/CStick/BlackStick.png"
    }
}
YellowPad2 {
    x: -3
    y: 19

    width: 32
    height: 32
    rotation: -226.736
    opacity: 0
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/BlackStickLeft.png"
        onReleased: root.source = "../images/CStick/BlackStick.png"
    }
}
YellowPad2 {
    x: 42
    y: 19
       width: 32
       height: 32
       rotation: -46.701
       opacity:0
       MouseArea {
           anchors.fill: parent
           onPressed: root.source = "../images/CStick/BlackStickRight.png"
           onReleased: root.source = "../images/CStick/BlackStick.png"
       }


   }
YellowPad2 {
    x: 19
    y: 43
    width: 32;
    height: 32;
    rotation: 44.409
    opacity:0
    onMySignal: root.source = "../images/CStick/BlackStickDwn.png"
    MouseArea {
        anchors.fill: parent
        onPressed: root.source = "../images/CStick/BlackStickDwn.png"
        onReleased: root.source = "../images/CStick/BlackStick.png"
    }


}


}

/*##^##
Designer {
    D{i:0;formeditorZoom:2}D{i:1}D{i:2}D{i:3}D{i:4}
}
##^##*/
