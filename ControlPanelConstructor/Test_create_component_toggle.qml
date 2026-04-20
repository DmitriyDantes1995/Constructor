import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
    id: mSwitch
    property int buff_value: 0
    property int deleteprop: 2
    property string id_obj : my_obj["Toggles"][iterator]["name"]
    property var m_source
    property int iterator;

    property var start_angle: my_obj["Toggles"][iterator]["rotation"]
    property var end_angle: my_obj["Toggles"][iterator]["property"][0]
    property var value_calc: my_obj["Toggles"][iterator]["property"][1]

    property var m_wrapper: Object.keys(wrapper.modelKab.CTRLS1).values
    property var data_from_ranet;
    property var steps_deg;
    Component.onCompleted:  {
        console.log("Toggle completed")
        calculateValue()
    }

    function eventProc() {
        for(var i = 0; i < Object.keys(wrapper.modelKab.CTRLS1).length; i++)
        {
            console.log("2pos tumb = Object.keys(wrapper.modelKab.CTRLS1)[i] =  " , Object.keys(wrapper.modelKab.CTRLS1)[i])
            if(id_obj == Object.keys(wrapper.modelKab.CTRLS1)[i])
            {
//                    return m_path + my_obj["2pos"][iterator]["subtype"].substr(0, my_obj["2pos"][iterator]["subtype"].lastIndexOf("_")) + "_" + Object.values(wrapper.modelKab.CTRLS1)[i]
            }
        }
    }

    function calculateValue() {
        console.log("start angle = " , start_angle)
        console.log("end_angle = " , end_angle)
        console.log("value_calc = " , value_calc)


//        steps_deg = (start_angle + end_angle) / value_calc;
        if(start_angle < 0)
            start_angle = 0 - start_angle
        steps_deg = (start_angle + end_angle) / value_calc

        for(var i = 0; i < Object.keys(wrapper.modelKab.CTRLS1).length; i++)
        {
            if(id_obj == Object.keys(wrapper.modelKab.CTRLS1)[i])
            {
                console.log("Object value = " , Object.values(wrapper.modelKab.CTRLS1)[i])
                console.log("steps_deg = " , steps_deg)
                return data_from_ranet = Object.values(wrapper.modelKab.CTRLS1)[i] * steps_deg

            }

        }
        console.log(" ssss = " , data_from_ranet);
    }

    rotation: 0
    source:  "file:///"+currentDir+"/Images/Toggles/" + my_obj["Toggles"][iterator]["subtype"] + ".svg"
    transform: Rotation {
        angle: calculateValue()

        origin.x: mSwitch.width / 2
        origin.y: mSwitch.height / 2
    }



    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            popup.visible = true
        }
    }
    Popup {

        id: popup
        x: parent.width
        width: 50
        height: 150
        modal: true
        focus: true
        visible: false
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        ColumnLayout {
            anchors.fill: parent
            Slider {
                id: scrollIndicator
                from: 0
                to: value_calc
                stepSize: 1
                Layout.fillHeight: true
                Layout.fillWidth: true
                orientation: Qt.Vertical
            }
            Text {
                id: down_text
                Layout.alignment: Qt.AlignHCenter
                text: scrollIndicator.value
            }
        }


    }
}
