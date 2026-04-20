import QtQuick 2.0

Image {
    property bool m_orient_horiz: false
    source: "images/BackgroundBlack.png"
    transform: Rotation {
        angle: {
            if(m_orient_horiz)
                return -90
            else return 0
        }
    }
}
