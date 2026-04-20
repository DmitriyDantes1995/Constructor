import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_6.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток контроля напряжения и систем"
    }


    CustomRoundSwitch {
        id: switch_control
        x: 46
        y: 62
        width: 76
        height: 82
        qId: "KAB1_tbl_acdc_test"
    }

    CustomPanelText {
        x: 120
        y: 5
        width: 169
        height: 26
        size_text: 14
        some_text: "К О Н Т Р О Л Ь"
    }

    CustomPanelText {
        x: 242
        y: 27
        width: 44
        height: 20
        size_text: 8
        some_text: "ДИСС"
    }

    CustomPanelText {
        x: 183
        y: 215
        width: 34
        height: 14
        size_text: 10
        some_text: "ССП"
    }

    CustomPanelText {
        x: 154
        y: 218
        width: 29
        height: 12
        size_text: 8
        some_text: "ЛЕВ."
    }

    CustomTumbler_Blue_2pos {
        x: 98
        y: 240
        width: 27
        height: 79
        qId: "KAB1_tbl_damp_test"
    }

    CustomPanelText {
        x: 91
        y: 213
        width: 49
        height: 17
        size_text: 8
        some_text: "ДЕМПФ."
    }

    CustomTumbler_Blue_2pos {
        x: 161
        y: 240
        width: 27
        height: 79
        qId: "KAB1_tbl_ssp_left"
    }

    CustomTumbler_Blue_2pos {
        x: 210
        y: 240
        width: 27
        height: 79
        qId: "KAB1_tbl_ssp_right"
    }

    CustomPanelText {
        x: 217
        y: 218
        width: 38
        height: 12
        size_text: 8
        some_text: "ПРАВ."
    }

    Custom_button_red {
        x: 262
        y: 240
        width: 40
        height: 40
        qId: "KAB1_btn_svs_test"
    }

    CustomPanelText {
        x: 265
        y: 217
        width: 33
        height: 12
        size_text: 8
        some_text: "СВС"
    }

    CustomTumbler_lid_red {
        x: 244
        y: 55
        width: 45
        height: 105
        qId: "KAB1_tbl_diss_test"
    }

    CustomPanelText {
        x: 8
        y: 45
        width: 32
        height: 12
        YellowPad {
            x: 100
            y: 100
            anchors.fill: parent
            onMySignal: {
                switch_control.m_angle = -50
            }
        }
        size_text: 8
        some_text: "ЛЕВ."
    }

    CustomPanelText {
        x: 52
        y: 27
        width: 35
        height: 12
        YellowPad {
            x: 100
            y: 100
            anchors.fill: parent
            onMySignal: {
                switch_control.m_angle = -15
            }
        }
        size_text: 8
        some_text: "АВАР."
    }

    CustomPanelText {
        x: 102
        y: 37
        width: 38
        height: 12
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                switch_control.m_angle = 25
            }
        }
        size_text: 8
        some_text: "ПРАВ."
    }

    Pin {
        x: 343
        y: 9
        rotation: 131.406
    }

    Pin {
        x: 343
        y: 202
        rotation: 176.566
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:1.33}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}D{i:12}D{i:13}D{i:14}D{i:16}D{i:15}D{i:18}D{i:17}D{i:20}D{i:19}D{i:21}D{i:22}
}
##^##*/
