import QtQuick 2.0
Image {
    id: root
    property bool m_orient_horiz: false
    property string qId
    property var qData : qubit.getData(qId)
    fillMode: Image.PreserveAspectFit
    source: {
        if(qData.data == 1)
            return "images/Gray_MiniTumbler_up.svg"
        else
            return "images/Gray_MiniTumbler_down.svg"
    }
    width: 30
    height: 56
    z: 1

    transform: Rotation {
        angle: {
            if(m_orient_horiz)
                return -90
            else return 0
        }
    }
}
