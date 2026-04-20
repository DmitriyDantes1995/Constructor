import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
import QtQuick.Controls 2.0


Image {
    width: sourceSize.width
    height: sourceSize.height
    source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/background/fon_7.svg"
    Text {
        anchors.fill: parent
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        font.pointSize: 15
        text: "Щиток распределения устройств"
    }


    CustomTumbler_Gray_tight {
        x: 76
        y: 61
        width: 11
        height: 81
        qId: "KAB1_tbl_plane_force1_1"
    }

    CustomPanelText {
        x: 66
        y: 36
        width: 306
        height: 19
        some_text: "РАСПРЕД. УСТРОЙСТВА ВКЛЮЧЕНЫ"
        size_text: 10
    }

    CustomPanelText {
        x: 42
        y: 287
        width: 225
        height: 19
        some_text: "САМОЛЕТН. И СИЛОВЫЕ №1"
        size_text: 10
        m_orient_horiz: true
    }

    CustomTumbler_Gray_tight {
        x: 76
        y: 161
        width: 11
        height: 81
        qId: "KAB1_tbl_plane_force1_2"
    }

    CustomTumbler_Gray_tight {
        x: 154
        y: 61
        width: 11
        height: 81
        qId: "KAB1_tbl_plane_force2_1"
    }

    CustomPanelText {
        x: 118
        y: 287
        width: 226
        height: 19
        some_text: "САМОЛЕТН. И СИЛОВЫЕ №2"
        size_text: 10
        m_orient_horiz: true
    }

    CustomTumbler_Gray_tight {
        x: 154
        y: 161
        width: 11
        height: 81
        qId: "KAB1_tbl_plane_force2_2"
    }

    CustomTumbler_Gray_tight {
        x: 225
        y: 61
        width: 11
        height: 81
        qId: "KAB1_tbl_radio_el1_1"
    }

    CustomPanelText {
        x: 189
        y: 276
        width: 211
        height: 19
        some_text: "РАДИО-ЭЛЕКТРОННЫЕ №1"
        size_text: 10
        m_orient_horiz: true
    }

    CustomTumbler_Gray_tight {
        x: 225
        y: 161
        width: 11
        height: 81
        qId: "KAB1_tbl_radio_el1_2"
    }

    CustomTumbler_Gray_tight {
        x: 292
        y: 61
        width: 11
        height: 81
        qId: "KAB1_tbl_radio_el2_1"
    }

    CustomPanelText {
        x: 260
        y: 276
        width: 215
        height: 19
        some_text: "РАДИО-ЭЛЕКТРОННЫЕ №2"
        size_text: 10
        m_orient_horiz: true
    }

    CustomTumbler_Gray_tight {
        x: 292
        y: 161
        width: 11
        height: 81
        qId: "KAB1_tbl_radio_el2_2"
    }

    CustomTumbler_Gray_tight {
        x: 355
        y: 61
        width: 11
        height: 81
        qId: "KAB1_tbl_spec_sys1"
    }

    CustomPanelText {
        x: 319
        y: 260
        width: 184
        height: 19
        some_text: "СПЕЦ.СИСТЕМ."
        size_text: 10
        m_orient_horiz: true
    }

    CustomTumbler_Gray_tight {
        x: 355
        y: 161
        width: 11
        height: 81
        qId: "KAB1_tbl_spec_sys2"
    }

}

/*##^##
Designer {
    D{i:0;formeditorZoom:0.75}D{i:1}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:7}D{i:8}D{i:9}D{i:10}
D{i:11}D{i:12}D{i:13}D{i:14}D{i:15}D{i:16}D{i:17}
}
##^##*/
