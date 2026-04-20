import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_10.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток отказ насосов"
    }


    CustomGreen_lb {
        x: 6
        y: 52
        width: 37
        height: 37
        qId: "KAB1_lmp_left_pump_fail"
    }

    CustomGreen_lb {
        x: 52
        y: 54
        width: 37
        height: 37
        qId: "KAB1_lmp_right_pump_fail"
    }

    CustomGreen_lb {
        x: 108
        y: 53
        width: 37
        height: 37
        qId: "KAB1_lmp_pump"
    }

    CustomPanelText {
        x: 25
        y: 8
        width: 106
        height: 16
        size_text: 8
        some_text: "ОТКАЗ НАСОСОВ"
    }

    CustomPanelText {
        x: 17
        y: 24
        width: 77
        height: 12
        size_text: 8
        some_text: "КРЫЛЬЕВЫХ"
    }

    CustomPanelText {
        x: 21
        y: 36
        width: 23
        height: 12
        size_text: 8
        some_text: "ЛЕВ"
    }

    CustomPanelText {
        x: 50
        y: 36
        width: 39
        height: 12
        size_text: 8
        some_text: "ПРАВ."
    }

    CustomPanelText {
        x: 94
        y: 23
        width: 54
        height: 15
        size_text: 8
        some_text: "ПОДКАЧ"

    }
}
