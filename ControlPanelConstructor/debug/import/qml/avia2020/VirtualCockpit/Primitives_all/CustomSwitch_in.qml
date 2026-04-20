import QtQuick 2.0
import QtQuick.Controls 2.0
Item {
    property int pos: 0
    property string qId
    property var qData : qubit.getData(qId)
    property var buff_qData: qData.data
    property int m_angle: 0
    width: 73
    height: 73

    Image {
        x: 8
        y: 0
        width: 70
        height: 70
        source: "images/back_5type_switch.png"
        rotation: 239
    }
    onBuff_qDataChanged:  {
        if(qData.data == 1)
            m_angle = 15
        if(qData.data == 2)
            m_angle = -15
        if(qData.data == 3)
           m_angle = -40
        if(qData.data == 4)
            m_angle = -75
        if(qData.data == 5)
           m_angle = -110
        if(qData.data == 6)
           m_angle = -140
    }
    Image {
        id: mSwitch
        x: 32
        y: 20
        width: 40
        height: 40
        source: "images/Switch_in.png"
        transform: Rotation {
            angle: m_angle
            origin.x: mSwitch.width / 2
            origin.y: mSwitch.height / 2
        }
    }

    CustomPanelText {
        x: 50
        y: 6
        width: 14
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "А"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 1
            }
        }
    }

    CustomPanelText {
        x: 36
        y: 6
        width: 14
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "АС"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 2
            }
        }
    }

    CustomPanelText {
        x: 25
        y: 14
        width: 19
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "П-35"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 3
            }
        }
    }

    CustomPanelText {
        x: 12
        y: 30
        width: 19
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "УВД"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 4
            }
        }
    }

    CustomPanelText {
        x: 15
        y: 50
        width: 19
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "РСП"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 5
            }
        }
    }

    CustomPanelText {
        x: 22
        y: 72
        width: 27
        height: 10
        size_text: 6
        m_orient_horiz: true
        some_text: "ГОТОВ"
        YellowPad {
            anchors.fill: parent
            onMySignal: {
                qData.data = 6
            }
        }
    }


}

/*##^##
Designer {
    D{i:0;formeditorZoom:4}D{i:1}D{i:2}D{i:5}D{i:4}D{i:7}D{i:6}D{i:9}D{i:8}D{i:11}D{i:10}
D{i:13}D{i:12}D{i:15}D{i:14}
}
##^##*/
