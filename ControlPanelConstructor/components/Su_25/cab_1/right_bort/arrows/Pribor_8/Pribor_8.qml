import QtQuick 2.0


Image {
    source: "Podlogka_Pribor_008.svg"
    property string my_type: "Su_25"
    property string my_subtype: "Pribor_8"
    property string my_id: ""
    property string my_steps: ""
    property string propertyObj: ""
    property int bolshaya_rotation: 0
    Image {
        anchors.centerIn: parent
        source: "Strelka_Pribor_008.svg"
        rotation: bolshaya_rotation
    }
}

