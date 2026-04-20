import QtQuick 2.0
import QtQuick.Controls 1.4
Image {
    source: "images/CntPanel/FuelIndicator.png"

    property double m_value: 0
    onM_valueChanged: {

        if(m_value > 3500)
        {
            console.log("progress_bar = " , ueProgressBar.value, ueProgressBar1.value)
            ueProgressBar.value = (m_value % 3500) / 3500

            m_value_img_1.visible = false
            m_value_img_2.visible = true

        }
        else {
            console.log("progress_bar = " , ueProgressBar.value, ueProgressBar1.value)
            ueProgressBar.value = m_value / 3500
            m_value_img_1.visible = true
            m_value_img_2.visible = false
        }

        if(m_value > 6000)
        {
            m_value = 6000
            console.log("Error Слишком много топлива")
        }

    }

    Image {
        id: m_value_img_1
        x: 44
        y: 91
        source: "images/CntPanel/value_123.png"
    }
    Image {
        id: m_value_img_2
        x: 44
        y: 120
        visible: false
        source: "images/CntPanel/value_456.png"
    }


    ProgressBar
    {
        id: ueProgressBar
        x: 64
        y: 69

        width: 10
        height: 215
        z: 1
        orientation: Qt.Vertical
        value: 0

    }   // ProgressBar

    Image {
        id: value_1
         property bool isOn: false
        x: 18
        y: 95
        width: 11
        height: 28
        source: "images/CntPanel/PB1.png"
        MouseArea {
            anchors.fill: parent
            onPressed: value_1.source = "images/CntPanel/PB1.png"
            onReleased: value_1.source = "images/CntPanel/PB1_b.png"
        }
    }
    Image {
        id: value_2
        x: 18
        y: 135
        width: 11
        height: 28
        source: "images/CntPanel/PB2.png"
        MouseArea {
            anchors.fill: parent
            onPressed: value_2.source = "images/CntPanel/PB2.png"
            onReleased: value_2.source = "images/CntPanel/PB2_b.png"
    }
    }
    Image {
        id: value_3
        x: 18
        y: 169

        width: 11
        height: 28
        visible: true
        source: "images/CntPanel/Kp.png"
        MouseArea {
            anchors.fill: parent
            onPressed: value_3.source = "images/CntPanel/Kp.png"
            onReleased: value_3.source = "images/CntPanel/Kp_b.png"
    }
    }
    Image {
        id: value_4
        x: 18
        y: 211

        width: 11
        height: 28
        source: "images/CntPanel/B1.png"
        MouseArea {
            anchors.fill: parent
            onPressed: value_4.source = "images/CntPanel/B1.png"
            onReleased: value_4.source = "images/CntPanel/B1_b.png"
        }
    }

    Image {
        id: value_5
        x: 16
        y: 258
        width: 21
        height: 9


        source: "images/CntPanel/0.6.png"
    }

    ProgressBar {
        id: ueProgressBar1
        x: 89
        y: 91
        width: 10
        height: 182
        z: 1
        value: 0
        orientation: Qt.Vertical
    }

}

/*##^##
Designer {
    D{i:0;formeditorZoom:1.1}D{i:1}D{i:2}D{i:3}D{i:5}D{i:4}D{i:7}D{i:6}D{i:9}D{i:8}D{i:11}
D{i:10}D{i:12}D{i:13}
}
##^##*/
