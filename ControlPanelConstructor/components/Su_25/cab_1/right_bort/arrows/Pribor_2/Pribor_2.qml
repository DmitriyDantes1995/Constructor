import QtQuick 2.0


Image {
    source: "Podlogka_pribor_002.svg"
    property string my_type: "Su_25"
    property string my_subtype: "Pribor_2"
    property string my_id: ""
    property string my_steps: ""
    property string propertyObj: ""
    property int bolshaya_rotation: 0
    property int malaya_rotation: 0


    Image {
        anchors.centerIn: parent
        source: "Strelka_bloshaya_pribor_002.svg"
        rotation: bolshaya_rotation
    }

    Image {
        anchors.centerIn: parent
        source: "Strelka_malaya_pribor_002.svg"
        rotation: malaya_rotation
        anchors.verticalCenterOffset: 55
        anchors.horizontalCenterOffset: 0
    }
}

