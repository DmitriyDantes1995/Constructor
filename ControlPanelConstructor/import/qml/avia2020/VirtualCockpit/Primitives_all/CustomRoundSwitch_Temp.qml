import QtQuick 2.0
import QtQuick.Controls 2.0
import QtQuick.Layouts 1.15
Image {
    id: mSwitch
    property int m_angle: 0
     property int buff_value: 0
    source: "images/Round_DefaultTumbler.png"

    transform: Rotation {
        angle: m_angle
        origin.x: mSwitch.width / 2
        origin.y: mSwitch.height / 2
    }
}
