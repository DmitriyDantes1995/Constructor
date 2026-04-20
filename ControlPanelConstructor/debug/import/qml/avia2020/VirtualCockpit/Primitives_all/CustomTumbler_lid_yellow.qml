import QtQuick 2.0

Image {
    id: root
    property int pos: 0
    property int m_color: 0
    property bool m_orient_horiz: false
    source: "images/Yellow_lid.png"

    YellowPad {
        id: pad1
        anchors.fill: parent
        onMySignal: {
            root.source = "images/Red_TumblerWithLid_open_down.png"
            pad1.visible = false
            pad2.visible = true
            pad3.visible = true
            pad4.visible = true
        }
    }

    YellowPad {
        id: pad2
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: root.height / 3
        visible: false
        onMySignal: {
            root.source = "images/Red_TumblerWithLid_open_up.png"
        }
    }
    YellowPad {
        id: pad3
        anchors.top: pad2.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: root.height / 3
        visible: false
        onMySignal: {
            root.source = "images/Red_TumblerWithLid_open_down.png"
        }
    }
    YellowPad {
        id: pad4
        anchors.top: pad3.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        visible: false
        onMySignal: {
            root.source = "images/Red_TumblerWithLid_closed.png"
            pad1.visible = true
            pad2.visible = false
            pad3.visible = false
            pad4.visible = false
        }
    }

    transform: Rotation {
        angle: {
            if(m_orient_horiz)
                return -90
            else return 0
        }
    }


}
