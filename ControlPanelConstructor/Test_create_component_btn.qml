import QtQuick 2.0

Image {
    id: root
    property string qId
     property int deleteprop: 2
    property var qData : qubit.getData(qId)
    property var m_data: qData.data
    property var m_source
    property bool mode_set
    property int iterator
//    source: {
//        if(m_source == "_simple") {
//            if(qData.data == 1)
//                return "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/primitives/images/Buttons/simple_pressed.svg"
//            else
//                return "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/primitives/images/Buttons/simple_release.svg"
//        }
//        else if(m_source == "_red") {
//            if(qData.data == 1)
//                return "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/primitives/images/Buttons/red_pressed.svg"
//            else
//                return "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/primitives/images/Buttons/red_release.svg"
//        }
//    }
 source:  "file:///"+currentDir+"/Images/Buttons/" + my_obj["Buttons"][iterator]["subtype"] + ".svg"

    Image {
        id: root_pad
        anchors.fill: parent
        source: "qrc:/qml/modules/Avia2020/VirtualCockpit/blocks/primitives/images/yellow_pad.png"
        opacity: 0.2
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                root_pad.opacity = 0.6
            }
            onExited: root_pad.opacity = 0.2
            onPressed: qData.data = 1
            onReleased: qData.data = 0
        }
    }

}
