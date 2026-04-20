import QtQuick 2.0

Image {
    id: root
    property string qId
     property int deleteprop: 2
    property var qData : qubit.getData(qId)
    property var m_data: qData.data
    property bool mode_set
    property var subtype;
    property int iterator;
    source:  "file:///"+currentDir+"/Images/Texts/" + my_obj["Texts"][iterator]["subtype"] + ".svg"

}
