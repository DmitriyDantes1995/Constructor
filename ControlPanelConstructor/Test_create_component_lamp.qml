import QtQuick 2.0

Image {
    id: root
    property var id_obj : my_obj["Lamps"][iterator]["name"]
    property int deleteprop: 2
    property var m_source
    property int iterator;
    property var m_wrapper: Object.keys(wrapper.modelKab.CTRLS1).values
    property var m_path: "file:///"+currentDir+"/Images/Lamps/"
    function eventProc() {
        for(var i = 0; i < Object.keys(wrapper.modelKab.CTRLS1).length; i++)
        {
            console.log("2pos tumb = Object.keys(wrapper.modelKab.CTRLS1)[i] =  " , Object.keys(wrapper.modelKab.CTRLS1)[i])
            if(id_obj == Object.keys(wrapper.modelKab.CTRLS1)[i])
            {
                console.log("m_path = " , m_path)
                console.log("telo = " , my_obj["Lamps"][iterator]["subtype"].substr(0, my_obj["Lamps"][iterator]["subtype"].lastIndexOf("_")))
                console.log("value = " , Object.values(wrapper.modelKab.CTRLS1)[i])
                    return m_path + my_obj["Lamps"][iterator]["subtype"].substr(0, my_obj["Lamps"][iterator]["subtype"].lastIndexOf("_")) + "_" + Object.values(wrapper.modelKab.CTRLS1)[i]
            }
        }
    }
     source:   eventProc()
    MouseArea {
        anchors.fill: parent
    }
}
