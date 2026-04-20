import QtQuick 2.0
import QtQuick.Controls 2.0
Image {
    id: volume_plug
    property int m_angle: 0
    source: "images/red_plug.png"

    property string qId
    property var qData : qubit.getData(qId)


    transform: Rotation {
        angle: m_angle
        origin.x: volume_plug.width / 2
        origin.y: volume_plug.height / 2
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            popup.visible = true
        }
    }
    Popup {

        id: popup
        x: parent.width
        width: 50
        height: 150
        modal: true
        focus: true
        visible: false
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        ScrollBar {
            id: scrollIndicator
            anchors.fill: parent
            onPositionChanged: {
                console.log("qData = " , qData.data);
                qData.data = position * 360
                volume_plug.m_angle = qData.data

            }
        }
    }
}
