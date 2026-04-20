import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_3.svg"

    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток режимов ИКВ и Вкл ИРП"
    }

       CustomTumbler_lid_red {
            x: 3
            y: 114
            qId: "KAB1_tbl_ikv_mkemerg"
        }

        CustomTumbler_3pos {
            x: 92
            y: 113
            width: 85
            height: 85
            qId: "KAB1_tbl_ikv_mode"
        }

        CustomPanelText {
            x: 61
            y: 113
            width: 25
            height: 13
            some_text: "ИРП"
            size_text: 8
        }

        CustomPanelText {
            x: 120
            y: 84
            width: 30
            height: 24
            some_text: "МК"
            size_text: 8
        }

        CustomPanelText {
            x: 120
            y: 204
            width: 30
            height: 24
            some_text: "ЗК"
            size_text: 8
        }

        CustomPanelText {
            x: 175
            y: 122
            width: 23
            height: 67
            some_text: "Г\nП\nК"
            size_text: 8
        }

        CustomTumbler_Yellow_2pos {
            x: 57
            y: 129
            width: 33
            height: 65
            qId: "KAB1_tbl_irp"
        }

        CustomPanelText {
            x: 3
            y: 84
            width: 34
            height: 24
            some_text: "МК"
            size_text: 9
        }

        CustomPanelText {
            x: 35
            y: 94
            width: 31
            height: 13
            some_text: "АВАР"
            size_text: 8
        }

        Pin {
            x: 119
            y: 36
            rotation: 176.566
        }
    }


/*##^##
Designer {
    D{i:0;formeditorZoom:3}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}
}
##^##*/
