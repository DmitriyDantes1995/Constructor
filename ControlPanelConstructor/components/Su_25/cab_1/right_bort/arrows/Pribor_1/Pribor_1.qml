import QtQuick 2.0


Image {
    id: root
    source: "Pribor_001_podlogka.svg"

    property string my_type: "Su_25"
    property string my_subtype: "Pribor_1"
    property string my_id: ""
    property string my_steps: ""
    property string propertyObj: ""

    property int bolshaya_rotation: 0
    property int malaya_rotation: 0

    property real contentScale: width / sourceSize.width
//
    sourceSize.width: width > 0 ? width : undefined
    sourceSize.height: height > 0 ? height : undefined
    smooth: true
    antialiasing: true

    Image {
        anchors.centerIn: parent
        source: "Strelka_bloshaya_pribor_001.svg"
        rotation: bolshaya_rotation
          scale: root.contentScale


          sourceSize.width: width
          sourceSize.height: height

          smooth: true
          antialiasing: true
    }

    Image {
        anchors.fill: parent  // Растягиваем на весь родитель
        source: "Strelka_malaya_pribor_001.svg"
        rotation: malaya_rotation
        anchors.verticalCenterOffset: parent.height * 0.15
        fillMode: Image.PreserveAspectFit
    }
}

