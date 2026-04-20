import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_1.svg"
    CustomPanelText {
        x: 75
        y: 66
        width: 48
        height: 23
        some_text: "СРО"
        size_text: 15
    }
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        anchors.rightMargin: 0
        anchors.bottomMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        font.pointSize: 15
    }
    CustomRoundSwitch {
        id: rd_switch1
        x: 130
        y: 227
        width: 83
        height: 83
        qId: "KAB1_tbl_sro_code"
        onBuffqDataChanged: {
            console.log("qData switch1 changed = " , rd_switch1.qData.data);
            console.log("qubit.getData(KAB1_tbl_sro_code)" , qubit.getData("KAB1_tbl_sro_code").data);

            if(rd_switch1.qData.data == 0)
                rd_switch1.m_angle = -100;
            if(rd_switch1.qData.data == 1)
                rd_switch1.m_angle = -50;
            if(rd_switch1.qData.data == 2)
                rd_switch1.m_angle = -20;
            if(rd_switch1.qData.data == 3)
                rd_switch1.m_angle = 20;
        }
    }

    CustomLamp_Red_lb {
        x: 361
        y: 247
        width: 50
        height: 50
        qId: "KAB1_lmp_sro_reserve"
    }


    CustomGreen_lb {
        id: lb1
        x: 64
        y: 95
        width: 70
        height: 70
        qId: "KAB1_lmp_tbl_sro"

    }

    CustomGreen_lb {
        x: 203
        y: 140
        width: 70
        height: 70
        qId: "KAB1_lmp_kp"
    }

    CustomPanelText {
        x: 360
        y: 204
        width: 52
        height: 30
        some_text: "ВКЛЮЧИ\nЗАПАСН."
        size_text: 8
    }

    CustomPanelText {
        x: 435
        y: 201
        width: 56
        height: 29
        some_text: "КОДЫ\nЗАПАСН."
        size_text: 8
    }

    CustomPanelText {
        x: 290
        y: 212
        width: 37
        height: 14
        some_text: "КО 1"
        size_text: 10
    }

    CustomPanelText {
        x: 439
        y: 314
        width: 48
        height: 14
        some_text: "РАБОЧ."
        size_text: 8
    }


    CustomPanelText {
        x: 104
        y: 232
        width: 26
        height: 12
        some_text: "АВТ"
        size_text: 8

        YellowPad {
            anchors.fill: parent
            anchors.rightMargin: 0
            anchors.bottomMargin: 0
            anchors.leftMargin: 0
            anchors.topMargin: 0
            onMySignal: {
                rd_switch1.qData.data = 0
            }
        }
    }

    CustomPanelText {
        x: 130
        y: 213
        width: 18
        height: 13
        size_text: 8
        some_text: "КД"
        YellowPad {
            anchors.fill: parent
            rotation: 0
            anchors.leftMargin: 0
            anchors.topMargin: 0
            anchors.rightMargin: 0
            anchors.bottomMargin: 0
            onMySignal: {
                rd_switch1.qData.data = 1
            }
        }
    }

    CustomPanelText {
        x: 154
        y: 201
        width: 33
        height: 16
        some_text: "+/-15"
        size_text: 8
        YellowPad {
            anchors.fill: parent
            anchors.rightMargin: 0
            anchors.bottomMargin: 0
            anchors.leftMargin: 0
            anchors.topMargin: 0
            onMySignal: {
                rd_switch1.qData.data = 2
            }
        }
    }

    CustomPanelText {
        x: 193
        y: 201
        width: 20
        height: 16
        size_text: 8
        some_text: "КП"
        YellowPad {
            anchors.topMargin: 0
            anchors.fill: parent
            anchors.rightMargin: 0
            anchors.bottomMargin: 0
            anchors.leftMargin: 0
            onMySignal: {
                rd_switch1.qData.data = 3
            }
        }
    }

    CustomPanelText {
        x: 290
        y: 314
        width: 37
        height: 14
        size_text: 10
        some_text: "КО 2"
    }

    CustomTumbler_Yellow_2pos {
        x: 288
        y: 230
        width: 41
        height: 80
        qId: "KAB1_tbl_sro_ko1"
        m_orient_horiz: false
    }

    CustomTumbler_Yellow_2pos {
        x: 443
        y: 232
        width: 41
        height: 80
        qId: "KAB1_tbl_sro_work"
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:1.75}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:12}D{i:11}D{i:14}D{i:13}D{i:16}D{i:15}D{i:18}D{i:17}D{i:19}D{i:20}D{i:21}D{i:22}
}
##^##*/
