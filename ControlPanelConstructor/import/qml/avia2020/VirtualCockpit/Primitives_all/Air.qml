import QtQuick 2.0

Image {
    source: "images/CntPanel/Air.png"
    property string qId_left_up
    property string qId_right_up
    property string qId_left_down_1
    property string qId_left_down_2
    property string qId_right_down_1
    property string qId_right_down_2
    property string qId_bottom_1
    property string qId_bottom_2
    property string qId_bottom_3
    property var qData_left_up : qubit.getData(qId_left_up)
    property var qData_right_up : qubit.getData(qId_right_up)
    property var qData_left_down_1 : qubit.getData(qId_left_down_1)
    property var qData_left_down_2 : qubit.getData(qId_left_down_2)
    property var qData_right_down_1 : qubit.getData(qId_right_down_1)
    property var qData_right_down_2 : qubit.getData(qId_right_down_2)
    property var qData_bottom_1 : qubit.getData(qId_bottom_1)
    property var qData_bottom_2 : qubit.getData(qId_bottom_2)
    property var qData_bottom_3 : qubit.getData(qId_bottom_3)

    width: 154
    height: 155
    Rectangle {
        id: rec_1
        x: 8
        y: 29
        width: 14
        height: 49
        color: {
            if (qData_left_up.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }
    Rectangle {
        id: rec_2
        x: 132
        y: 29
        width: 14
        height: 49
        color: {
            if (qData_right_up.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }
    Rectangle {
        id: rec_3
        x: 8
        y: 84
        width: 43
        height: 9
        color: {
            if (qData_left_down_1.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "black"
        border.width: 2
    }



    Rectangle {
        id: rec_7
        x: 54
        y: 118
        width: 7
        height: 18
        color: {
            if (qData_bottom_1.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

    Rectangle {
        id: rec_8
        x: 74
        y: 108
        width: 7
        height: 18
        color: {
            if (qData_bottom_2.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

    Rectangle {
        id: rec_9
        x: 93
        y: 118
        width: 7
        height: 18
        color: {
            if (qData_bottom_3.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

    Rectangle {
        id: rec_4
        x: 8
        y: 93
        width: 43
        height: 9
        color: {
            if (qData_left_down_2.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

    Rectangle {
        id: rec_5
        x: 103
        y: 84
        width: 43
        height: 9
        color: {
            if (qData_right_down_1.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

    Rectangle {
        id: rec_6
        x: 103
        y: 93
        width: 43
        height: 9
        color: {
            if (qData_right_down_2.data == 1)
                return "green"
            else
                return "grey"
        }
        border.color: "#000000"
        border.width: 2
    }

}

/*##^##
Designer {
    D{i:0;height:155;width:154}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}
}
##^##*/
