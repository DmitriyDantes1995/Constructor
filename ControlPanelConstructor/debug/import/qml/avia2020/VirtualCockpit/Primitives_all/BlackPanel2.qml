import QtQuick 2.0

Image {
    id: root
    source: "images/CntPanel/BlackPanel2.png"
    property string some_text: "0"
    property double size_text: 10
    property bool pos_on: false
    Text {
        id: m_text
        anchors.fill: parent
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        text: some_text
        font.pointSize: size_text
        color: {
            if(pos_on)
                return "green"
            else
                return "red"
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onPressed: pos_on = !pos_on
    }
}
