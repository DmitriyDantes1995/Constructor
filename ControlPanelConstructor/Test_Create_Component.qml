import QtQuick 2.0
import Avia2020.VirtualCockpit.blocks 1.0

Image {
    id: root
    property string qId
     property int deleteprop: 2
    property bool mode_set

    property var subtype;
    property var type;
    property int iterator;
    source:  "file:///"+currentDir+"/Images/Substrates/" + my_obj["Substrates"][iterator]["subtype"] + ".svg"
}
