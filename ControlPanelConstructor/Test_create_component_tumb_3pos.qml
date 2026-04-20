import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0
Image {
    id: root
    property string id_obj : my_obj["3pos"][iterator]["name"]
    property int deleteprop: 2
    property var m_source
    property bool mode_set
    property int m_orient_horiz
    property int iterator
    property var m_wrapper: Object.keys(wrapper.modelKab.CTRLS1).values
    property var m_path: "file:///"+currentDir+"/Images/3pos/"
    function eventProc() {
        console.log("pressed")
        for(var i = 0; i < Object.keys(wrapper.modelKab.CTRLS1).length; i++)
        {
            console.log("Object.keys(wrapper.modelKab.CTRLS1)[i] =  " , Object.keys(wrapper.modelKab.CTRLS1)[i])
            if(id_obj == Object.keys(wrapper.modelKab.CTRLS1)[i])
            {
                console.log("m_path = " , m_path)
                console.log("telo = " , my_obj["3pos"][iterator]["subtype"].substr(0, my_obj["3pos"][iterator]["subtype"].lastIndexOf("_")))
                console.log("value = " , Object.values(wrapper.modelKab.CTRLS1)[i])
                    return m_path + my_obj["3pos"][iterator]["subtype"].substr(0, my_obj["3pos"][iterator]["subtype"].lastIndexOf("_")) + "_" + Object.values(wrapper.modelKab.CTRLS1)[i]
            }
        }
    }
    source:   eventProc()
    YellowPad{
        id: pad1
        height: root.height / 3
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 0
        onMySignal: {

        }
    }
    YellowPad {
        id: pad2
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 1
        anchors.top: pad1.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 0
        height: root.height / 3
        anchors.right: parent.right
        onMySignal: {
        }
    }

    YellowPad {
        id: pad3
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.topMargin: 1
        anchors.top: pad2.bottom
        anchors.left: parent.left
        anchors.bottomMargin: 0
        height: root.height / 3
        anchors.right: parent.right
        onMySignal: {
        }
    }
    transform: Rotation {
        angle: {
            if(m_orient_horiz) {
                console.log("смена ориентации на +90")
                return 90
            }
            else return 0
        }
    }

}
