import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_9.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток запуска двигателей"
    }

    CustomTumbler_wall_2pos {
        x: 31
        y: 190
        width: 45
        height: 79
        qId: "KAB1_tbl_eng_scroll"
    }

    CustomTumbler_Blue_2pos {
        x: 85
        y: 190
        width: 27
        height: 79
        qId: "KAB1_tbl_eng_stop"
    }

    CustomLamp_Red_lb {
        x: 15
        y: 71
        width: 60
        height: 60
        qId: "KAB1_btn_eng_start_lh"
    }

    CustomLamp_Red_lb {
        x: 81
        y: 71
        width: 60
        height: 60
        qId: "KAB1_btn_eng_start_rh"
    }

    CustomPanelText {
        x: 20
        y: 21
        width: 112
        height: 21
        size_text: 12
        some_text: "ДВИГАТЕЛИ"
    }

    CustomPanelText {
        x: 52
        y: 41
        width: 48
        height: 16
        size_text: 8
        some_text: "ЗАПУСК"
    }

    CustomPanelText {
        x: 31
        y: 57
        width: 25
        height: 14
        size_text: 8
        some_text: "ЛЕВ"
    }

    CustomPanelText {
        x: 94
        y: 57
        width: 38
        height: 14
        size_text: 8
        some_text: "ПРАВ."
    }

    CustomPanelText {
        x: 33
        y: 169
        width: 42
        height: 14
        size_text: 8
        some_text: "ПРОКР"
    }

    CustomPanelText {
        x: 81
        y: 170
        width: 33
        height: 13
        size_text: 8
        some_text: "СТОП"
    }

    CustomPanelText {
        x: 124
        y: 170
        width: 52
        height: 13
        size_text: 8
        some_text: "НАСОСЫ"
    }

    CustomTumbler_Blue_2pos {
        x: 128
        y: 190
        width: 27
        height: 79
        qId: "KAB1_tbl_pump"
    }
}

/*##^##
Designer {
    D{i:0;formeditorZoom:3}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}D{i:12}D{i:13}
}
##^##*/
