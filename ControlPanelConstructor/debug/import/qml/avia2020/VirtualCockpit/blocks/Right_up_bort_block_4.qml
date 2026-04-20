import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_4.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток - АНО\n(аэронавигационные огни)"
    }


    CustomPanelText {
        x: 51
        y: 63
        width: 13
        height: 17
        size_text: 8
        some_text: "2"
    }

    CustomPanelText {
        x: 51
        y: 29
        width: 42
        height: 19
        size_text: 14
        some_text: "АСО"
    }

    CustomPanelText {
        x: 81
        y: 49
        width: 40
        height: 12
        size_text: 8
        some_text: "ПИТАН"
    }

    CustomPanelText {
        x: 35
        y: 48
        width: 46
        height: 13
        size_text: 8
        some_text: "ИНТЕРВ"
    }

    CustomPanelText {
        x: -4
        y: 48
        width: 39
        height: 13
        size_text: 8
        some_text: "СЕРИЯ"
    }

    CustomTumbler_Yellow_2pos {
        x: 24
        y: 71
        width: 24
        height: 47
        qId: "KAB1_tbl_aso_mode"
    }

    CustomTumbler_Yellow_2pos {
        x: 89
        y: 71
        width: 24
        height: 47
        qId: "KAB1_tbl_aso_power"
    }

    CustomPanelText {
        x: 51
        y: 87
        width: 13
        height: 17
        size_text: 8
        some_text: "2"
    }

    CustomPanelText {
        x: 51
        y: 110
        width: 13
        height: 17
        size_text: 8
        some_text: "4"
    }

    CustomPanelText {
        x: 5
        y: 63
        width: 18
        height: 17
        size_text: 8
        some_text: "16"
    }

    CustomPanelText {
        x: 8
        y: 87
        width: 13
        height: 17
        size_text: 8
        some_text: "4"
    }

    CustomPanelText {
        x: 5
        y: 110
        width: 18
        height: 17
        size_text: 8
        some_text: "16"
    }

}
