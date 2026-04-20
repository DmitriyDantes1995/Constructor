import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_11.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Обогрев"
    }


    CustomPanelText {
        x: 58
        y: 34
        width: 101
        height: 22
        size_text: 14
        some_text: "ОБОГРЕВ"
    }

    CustomPanelText {
        x: 50
        y: 58
        width: 26
        height: 13
        size_text: 8
        some_text: "ДУА"
    }

    CustomPanelText {
        x: 171
        y: 59
        width: 54
        height: 12
        size_text: 8
        some_text: "СТЕКЛА"
    }

    CustomTumbler_wall_2pos {
        x: 39
        y: 70
        width: 45
        height: 79
        qId: "KAB1_tbl_duaheating"
    }

    CustomPanelText {
        x: 130
        y: 58
        width: 29
        height: 13
        size_text: 8
        some_text: "ПВД"
    }

    CustomTumbler_wall_2pos {
        x: 119
        y: 70
        width: 45
        height: 79
        qId: "KAB1_tbl_pvdheating"
    }

    CustomTumbler_wall_2pos {
        x: 170
        y: 70
        width: 45
        height: 79
        qId: "KAB1_tbl_glassheating"
    }

}
