import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_8.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток Энергосистем"
    }


    CustomPanelText {
        x: 32
        y: 4
        width: 39
        height: 14
        size_text: 8
        some_text: "АКК. 1"
    }

    CustomPanelText {
        x: 23
        y: 17
        width: 63
        height: 12
        size_text: 8
        some_text: "АЭР.ПИТ."
    }

    CustomPanelText {
        x: 77
        y: 17
        width: 50
        height: 12
        size_text: 8
        some_text: "АКК.2"
    }

    CustomPanelText {
        x: 133
        y: 0
        width: 141
        height: 22
        size_text: 14
        some_text: "ГЕНЕРАТОРЫ"
    }

    CustomPanelText {
        x: 131
        y: 22
        width: 37
        height: 12
        size_text: 8
        some_text: "=ЛЕВ."
    }

    CustomPanelText {
        x: 169
        y: 22
        width: 47
        height: 12
        size_text: 8
        some_text: "=ПРАВ."
    }

    CustomPanelText {
        x: 213
        y: 22
        width: 46
        height: 12
        size_text: 8
        some_text: "~ЛЕВ."
    }

    CustomPanelText {
        x: 208
        y: 182
        width: 102
        height: 19
        size_text: 8
        some_text: "ПРЕОБРАЗОВАТ."
    }

    CustomPanelText {
        x: 208
        y: 197
        width: 44
        height: 16
        size_text: 8
        some_text: "ПТО-1"
    }

    CustomPanelText {
        x: 271
        y: 196
        width: 39
        height: 17
        size_text: 8
        some_text: "ПТО-2"
    }

    CustomPanelText {
        x: 265
        y: 20
        width: 62
        height: 12
        size_text: 8
        some_text: "АЭР. ПИТ."
    }

    CustomTumbler_wall_2pos {
        x: 207
        y: 221
        width: 45
        height: 79
        qId: "KAB1_tbl_pto1"
    }

    CustomTumbler_wall_2pos {
        x: 265
        y: 221
        width: 45
        height: 79
        qId: "KAB1_tbl_pto2"
    }

    CustomTumbler_wall_2pos {
        x: 29
        y: 50
        width: 45
        height: 79
        qId: "KAB1_tbl_akk1"
    }

    CustomTumbler_wall_2pos {
        x: 81
        y: 48
        width: 45
        height: 79
        qId: "KAB1_tbl_akk2"
    }

    CustomTumbler_wall_2pos {
        x: 128
        y: 48
        width: 45
        height: 79
        qId: "KAB1_tbl_gen_dc_lh"
    }

    CustomTumbler_wall_2pos {
        x: 174
        y: 48
        width: 45
        height: 79
        qId: "KAB1_tbl_gen_dc_rh"
    }

    CustomTumbler_wall_2pos {
        x: 222
        y: 48
        width: 45
        height: 79
        qId: "KAB1_tbl_gen_ac_lh"
    }

    CustomPanelText {
        x: 281
        y: 8
        width: 46
        height: 12
        size_text: 8
        some_text: "~ПРАВ."
    }

    CustomTumbler_wall_2pos {
        x: 279
        y: 48
        width: 45
        height: 79
        qId: "KAB1_tbl_gen_ac_rh"
    }

}

/*##^##
Designer {
    D{i:0;formeditorZoom:4}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}D{i:12}D{i:13}D{i:14}D{i:15}D{i:16}D{i:17}D{i:18}D{i:19}D{i:20}D{i:21}
}
##^##*/
