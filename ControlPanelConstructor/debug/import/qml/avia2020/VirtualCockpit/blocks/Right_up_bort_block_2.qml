import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_2.svg"

    Custom_button_red {
        x: 144
        y: 82
        width: 60
        height: 60
        qId: "KAB1_btn_contr"

    }

    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток - Помеха, АСО (автомат системы отстрела)"
    }
    CustomGreen_lb {
        x: 83
        y: 181
        width: 70
        height: 70
        qId: "KAB1_lmp_back"
        rotation: 0
    }

    CustomLamp_Red_lb {
        x: 219
        y: 76
        width: 60
        height: 60
        qId: "KAB1_lmp_obluch"
    }

    CustomTumbler_Yellow_2pos {
        x: 155
        y: 158
    }

    CustomTumbler_Yellow_2pos {
        x: 210
        y: 159
    }

    CustomTumbler_Yellow_2pos {
        x: 257
        y: 160
    }

    CustomGreen_lb {
        x: 15
        y: 113
        width: 70
        height: 70
        qId: "KAB1_lmp_hight"
    }

    CustomPanelText {
        x: 19
        y: 87
        width: 62
        height: 14
        size_text: 10
        some_text: "ВЫСОК"
    }

    CustomPanelText {
        x: 149
        y: 139
        width: 50
        height: 13
        size_text: 8
        some_text: "ВПЕРЕД"
    }

    CustomPanelText {
        x: 200
        y: 138
        width: 56
        height: 14
        size_text: 8
        some_text: "ПЕРЕДАЧ"
    }

    CustomPanelText {
        x: 256
        y: 138
        width: 61
        height: 14
        size_text: 8
        some_text: "ПРОГРАМ"
    }

    CustomPanelText {
        x: 144
        y: 68
        width: 59
        height: 13
        size_text: 10
        some_text: "КОНТР."
    }

    CustomPanelText {
        x: 219
        y: 67
        width: 60
        height: 14
        size_text: 10
        some_text: "ОБЛУЧ."
    }

    CustomPanelText {
        x: 184
        y: 47
        width: 109
        height: 23
        size_text: 16
        some_text: "ПОМЕХА"
    }

    CustomTumbler_Yellow_2pos {
        x: 310
        y: 137
        width: 37
        height: 72
        qId: "KAB1_tbl_sps_prog4"
    }

    CustomPanelText {
        x: 299
        y: 117
        width: 60
        height: 14
        size_text: 8
        some_text: "ПРОГРАМ"
    }

    CustomPanelText {
        x: 295
        y: 172
        width: 8
        height: 12
        size_text: 8
        some_text: "1"
    }

    CustomPanelText {
        x: 295
        y: 151
        width: 11
        height: 14
        size_text: 8
        some_text: "2"
    }

    Rectangle {

        CustomPanelText {
            x: 365
            y: 267
            width: 13
            height: 17
            size_text: 8
            some_text: "2"
        }

        CustomPanelText {
            x: 365
            y: 233
            width: 42
            height: 19
            size_text: 14
            some_text: "АСО"
        }

        CustomPanelText {
            x: 407
            y: 253
            width: 40
            height: 12
            size_text: 8
            some_text: "ПИТАН"
        }

        CustomPanelText {
            x: 349
            y: 252
            width: 46
            height: 13
            size_text: 8
            some_text: "ИНТЕРВ"
        }

        CustomPanelText {
            x: 310
            y: 252
            width: 39
            height: 13
            size_text: 8
            some_text: "СЕРИЯ"
        }

        CustomTumbler_Yellow_2pos {
            x: 330
            y: 267
            width: 36
            height: 70
            qId: "KAB1_tbl_aso_mode"
        }

        CustomTumbler_Yellow_2pos {
            x: 409
            y: 267
            width: 36
            height: 70
            qId: "KAB1_tbl_aso_power"
        }

        CustomPanelText {
            x: 365
            y: 291
            width: 13
            height: 17
            size_text: 8
            some_text: "2"
        }

        CustomPanelText {
            x: 365
            y: 314
            width: 13
            height: 17
            size_text: 8
            some_text: "4"
        }

        CustomPanelText {
            x: 310
            y: 268
            width: 18
            height: 17
            size_text: 8
            some_text: "16"
        }

        CustomPanelText {
            x: 313
            y: 291
            width: 13
            height: 17
            size_text: 8
            some_text: "4"
        }

        CustomPanelText {
            x: 311
            y: 314
            width: 18
            height: 17
            size_text: 8
            some_text: "16"
        }
    }

    Pin {
        x: 335
        y: 11
        rotation: 63.789
    }

    Pin {
        x: 430
        y: 200
        rotation: 0
    }

    CustomGreen_lb {
        x: 295
        y: 39
        width: 70
        height: 70
        qId: "KAB1_lmp_hight"
    }

}


/*##^##
Designer {
    D{i:0;formeditorZoom:1.66}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}D{i:12}D{i:13}D{i:14}D{i:15}D{i:16}D{i:17}D{i:18}D{i:19}D{i:21}D{i:22}D{i:23}
D{i:24}D{i:25}D{i:26}D{i:27}D{i:28}D{i:29}D{i:30}D{i:31}D{i:32}D{i:20}D{i:33}D{i:34}
D{i:35}
}
##^##*/
