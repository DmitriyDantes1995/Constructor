import QtQuick 2.0

Image {
    id: root_t
    property int pos: 0
    property string qId
    property var qData : qubit.getData(qId)
    source: {
        if(qData.data == undefined )
            return "images/CntPanel/BlackYellowTumbler.png"
        if(qData.data == 1 )
            return "images/CntPanel/BlackYellowTumbler.png"
        if(qData.data == 2)
            return "images/CntPanel/BlackYellowTumbler_up.png"
        if(qData.data == 3)
            return "images/CntPanel/BlackYellowTumbler_down.png"
        if(qData.data == 4)
            return "images/CntPanel/BlackYellowTumbler_left.png"
        if(qData.data == 5)
            return "images/CntPanel/BlackYellowTumbler_right.png"
    }

}
