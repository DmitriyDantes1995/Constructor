import QtQuick 2.5
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.1

ApplicationWindow {
    id: mainWindow
    visible: true
    width: 640
    height: 480
    title: qsTr("Переключение между окнами в QML")
    Rectangle {
        anchors.fill: parent
        color: "white"

        GridLayout {
            id: grid
            anchors.fill: parent
            rows: 3
            columns: 1
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.column: 0
                Layout.row: 0

                // Кнопка для открытия первого второстепенного окна приложения
                Button {
                    text: qsTr("Start Construct")
                    anchors.centerIn: parent
                    width: 300
                    height: 50
                    onClicked: {
                        firstWindow.show()  // Открываем первое окно
                        firstWindow.eventOpen();
                    }
                }
            }
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.column: 0
                Layout.row: 1
                // Кнопка для открытия второго второстепенного окна приложения
                Button {
                    text: qsTr("Start Viewer")
                    anchors.centerIn: parent
                    width: 300
                    height: 50

                    onClicked: {
                        secondWindow.show() // Открываем второе окно
                    }
                }
            }
        }
    }

    MainConstruct {
        id: firstWindow
        title: qsTr("Первое окно")
    }

    MainView {
        id: secondWindow
        title: qsTr("Второе окно")
    }

}
