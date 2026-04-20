import QtQuick 2.0


Image {
    source: "Podlogka_Pribor_005.svg"
    property string my_type: "Su_25"
    property string my_subtype: "Pribor_5"
    property string my_id: ""
    property string my_steps: ""
    property string propertyObj: ""
    property int bolshaya_rotation: 0
    property int malaya_rotation: 0

    Image {
        anchors.centerIn: parent
        source: "Strelka_Alpha_Pribor_005.svg"
        rotation: bolshaya_rotation
    }

    Image {
        anchors.centerIn: parent
        source: "Strelka_NY_Pribor_005.svg"
        rotation: malaya_rotation
        anchors.horizontalCenterOffset: 0
    }
}

