import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_5.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток режимов ИКВ и Питания РС-1, РС-2"
    }

        CustomGreen_lb {
            x: 253
            y: 82
            width: 37
            height: 37
            qId: "KAB1_lmp_ikv_ready"
        }

        CustomPanelText {
            x: 63
            y: 42
            width: 54
            height: 19
            size_text: 8
            some_text: "ОБОГР."
        }

        CustomPanelText {
            x: 111
            y: 42
            width: 68
            height: 19
            size_text: 8
            some_text: "КОРРЕКЦ"
        }

        CustomPanelText {
            x: 177
            y: 42
            width: 48
            height: 19
            size_text: 8
            some_text: "РАБОТА"
        }

        CustomPanelText {
            x: 111
            y: 25
            width: 74
            height: 18
            size_text: 8
            some_text: "РАДИАЛЬН."
        }

        CustomPanelText {
            x: 127
            y: 10
            width: 48
            height: 16
            size_text: 11
            some_text: "И К В"
        }

        CustomPanelText {
            x: 268
            y: 14
            width: 102
            height: 29
            size_text: 14
            some_text: "ПИТАНИЕ"
        }

        CustomPanelText {
            x: 237
            y: 42
            width: 82
            height: 19
            size_text: 8
            some_text: "ИКВ ГОТОВА"
        }

        CustomPanelText {
            x: 319
            y: 42
            width: 42
            height: 19
            size_text: 8
            some_text: "РС-1"
        }

        CustomPanelText {
            x: 377
            y: 42
            width: 41
            height: 19
            size_text: 8
            some_text: "РС-2"
        }

        CustomTumbler_wall_2pos {
            x: 65
            y: 66
            width: 45
            height: 79
            qId: "KAB1_tbl_ikv_heating"
        }

        CustomTumbler_wall_2pos {
            x: 121
            y: 66
            width: 45
            height: 79
            qId: "KAB1_tbl_ikv_corr"
        }

        CustomTumbler_wall_2pos {
            x: 181
            y: 67
            width: 45
            height: 79
            qId: "KAB1_tbl_ikv_work"
        }

        CustomTumbler_wall_2pos {
            x: 316
            y: 67
            width: 45
            height: 79
            qId: "KAB1_tbl_r862_power"
        }

        CustomTumbler_wall_2pos {
            x: 373
            y: 67
            width: 45
            height: 79
            qId: "KAB1_tbl_r828_power"
        }

}
