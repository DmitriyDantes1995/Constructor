import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

////////////////////// фабрика компонентов с фильтрами

Item {
    anchors.fill: parent

    property var componentFactory: ({})

    // Регистрация компонентов с метаданными
    Component.onCompleted: {
        componentFactory = {
            "controls": [
                { name: "Тумблер", file: "qrc://qml/modules/Avia2020/VirtualCockpit/Primitives_all/CustomTumbler_Blue_2pos.qml", icon: "🔘", category: "Базовые", version: "1.0" },
                { name: "Кнопка", file: "CustomSlider.qml", icon: "🎚️", category: "Базовые", version: "1.0" },
                { name: "Переключатель", file: "CustomSwitch.qml", icon: "⚡", category: "Базовые", version: "1.0" },
                { name: "Текстовое поле", file: "CustomTextField.qml", icon: "📝", category: "Ввод", version: "1.0" },
                { name: "Выпадающий список", file: "CustomComboBox.qml", icon: "📋", category: "Ввод", version: "1.0" }
            ],
            "advanced": [
                { name: "График", file: "CustomChart.qml", icon: "📊", category: "Визуализация", version: "1.0" },
                { name: "Календарь", file: "CustomCalendar.qml", icon: "📅", category: "Дата и время", version: "1.0" },
                { name: "Таблица", file: "CustomTable.qml", icon: "📑", category: "Данные", version: "1.0" },
                { name: "Диаграмма", file: "CustomDiagram.qml", icon: "📈", category: "Визуализация", version: "1.0" }
            ]
        }

        // Заполняем модель
        for (var category in componentFactory) {
            for (var i = 0; i < componentFactory[category].length; i++) {
                var comp = componentFactory[category][i]
                componentsModel.append({
                                           name: comp.name,
                                           description: comp.file,
                                           componentFile: comp.file,
                                           icon: comp.icon,
                                           category: comp.category,
                                           version: comp.version
                                       })
            }
        }
    }

    ListModel {
        id: componentsModel
    }

    property string searchText: ""
    property string selectedCategory: "Все"

    // Прокси модель для фильтрации
    ListModel {
        id: filteredModel
    }

    function updateFilteredModel() {
        filteredModel.clear()
        for (var i = 0; i < componentsModel.count; i++) {
            var item = componentsModel.get(i)
            var matchesSearch = searchText === "" ||
                    item.name.toLowerCase().includes(searchText.toLowerCase()) ||
                    item.category.toLowerCase().includes(searchText.toLowerCase())
            var matchesCategory = selectedCategory === "Все" || item.category === selectedCategory

            if (matchesSearch && matchesCategory) {
                filteredModel.append(item)
            }
        }
    }

    // ============= ОБЕРТКА ДЛЯ ПЕРЕТАСКИВАНИЯ =============
    Component {
        id: draggableComponentWrapper

        Rectangle {
            id: wrapper
            width: 250
            height: 180
            color: "transparent"

            property string componentSource: ""

            // Загрузчик содержимого
            Loader {
                id: contentLoader
                anchors.fill: parent
                source: wrapper.componentSource

                onLoaded: {
                    // Передаем размеры в загруженный компонент
                    if (item) {
                        item.width = wrapper.width
                        item.height = wrapper.height
                        console.log("Компонент загружен:", item)
                    }
                }

                onStatusChanged: {
                    if (status === Loader.Error) {
                        console.error("Ошибка загрузки компонента:", errorString())
                    }
                }
            }

            // Область для перетаскивания всей обертки
            MouseArea {
                id: dragArea
                anchors.fill: parent
                drag.target: parent
                drag.axis: Drag.XandYAxis
                cursorShape: Qt.SizeAllCursor

                // Кнопка закрытия
                Rectangle {
                    width: 20
                    height: 20
                    color: "#e74c3c"
                    radius: 10
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.margins: 5
                    z: parent.z + 1

                    Text {
                        anchors.centerIn: parent
                        text: "✕"
                        color: "white"
                        font.pixelSize: 12
                        font.bold: true
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            // Удаляем из массива перед уничтожением
                            var index = scene.createdComponents.indexOf(wrapper)
                            if (index !== -1) {
                                scene.createdComponents.splice(index, 1)
                            }
                            wrapper.destroy()
                        }
                    }
                }

                // Небольшая подсказка при наведении
                Rectangle {
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.margins: 5
                    width: 16
                    height: 16
                    color: "#00FFFF"
                    radius: 2
                    visible: dragArea.containsMouse

                    Text {
                        anchors.centerIn: parent
                        text: "⋮⋮"
                        color: "white"
                        font.pixelSize: 10
                    }
                }
            }

            // Эффект при перетаскивании
            states: State {
                name: "dragging"
                when: dragArea.drag.active

                PropertyChanges {
                    target: wrapper
                    opacity: 0.7
                    scale: 1.02
                }
            }

            transitions: Transition {
                NumberAnimation {
                    properties: "opacity,scale"
                    duration: 100
                }
            }
        }
    }

    SplitView {
        id: mainSplitView
        anchors.fill: parent

        // Левая панель
        Rectangle {
            id: leftPanel
            SplitView.preferredWidth: 300
            color: "#2c3e50"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10

                // Поиск
                TextField {
                    Layout.fillWidth: true
                    placeholderText: "🔍 Поиск компонентов..."
                    font.pixelSize: 12

                    background: Rectangle {
                        color: "white"
                        radius: 3
                    }

                    onTextChanged: {
                        searchText = text
                        updateFilteredModel()
                    }
                }

                // Категории
                ComboBox {
                    Layout.fillWidth: true
                    model: ["Все", "Базовые", "Ввод", "Визуализация", "Дата и время", "Данные"]
                    currentIndex: 0

                    onCurrentTextChanged: {
                        selectedCategory = currentText
                        updateFilteredModel()
                    }
                }

                Rectangle {
                    height: 1
                    Layout.fillWidth: true
                    color: "#34495e"
                }

                // Список компонентов
                ListView {
                    id: componentsListView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    model: filteredModel
                    spacing: 5
                    clip: true

                    delegate: Rectangle {
                        id: delegateItem
                        width: ListView.view.width
                        height: 70
                        color: mouseArea.containsMouse ? "#34495e" : "transparent"
                        radius: 5

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 8
                            spacing: 12

                            Rectangle {
                                width: 45
                                height: 45
                                radius: 8
                                color: "#3498db"

                                Text {
                                    anchors.centerIn: parent
                                    text: icon
                                    font.pixelSize: 24
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 4

                                Text {
                                    text: name
                                    font.pixelSize: 14
                                    font.bold: true
                                    color: "white"
                                }

                                RowLayout {
                                    spacing: 8

                                    Text {
                                        text: category
                                        font.pixelSize: 10
                                        color: "#bdc3c7"
                                    }

                                    Text {
                                        text: "v" + version
                                        font.pixelSize: 9
                                        color: "#7f8c8d"
                                    }
                                }
                            }

                            Button {
                                text: "➕"
                                flat: true
                                width: 30
                                height: 30

                                contentItem: Text {
                                    text: "➕"
                                    color: "white"
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }

                                onClicked: {
                                    // Создаем в случайной позиции
                                    scene.createFloatingComponent(componentFile, name)
                                }
                            }
                        }

                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                // Получаем координаты клика относительно сцены
                                var globalPos = delegateItem.mapToItem(scene, mouseX, mouseY)
                                scene.createComponentAt(globalPos.x, globalPos.y, componentFile, name)
                            }
                        }
                    }
                }

                // Статистика
                Rectangle {
                    height: 40
                    Layout.fillWidth: true
                    color: "#34495e"
                    radius: 5

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 8

                        Text {
                            id: statsText
                            text: "📦 Всего: " + (scene.createdComponents ? scene.createdComponents.length : 0)
                            color: "white"
                            font.pixelSize: 12
                        }

                        Text {
                            text: "🔍 Найдено: " + filteredModel.count
                            color: "white"
                            font.pixelSize: 12
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                        Button {
                            text: "Очистить всё"
                            flat: true
                            font.pixelSize: 10

                            contentItem: Text {
                                text: "Очистить всё"
                                color: "#e74c3c"
                                font.pixelSize: 10
                            }

                            onClicked: {
                                scene.clearAllComponents()
                            }
                        }
                    }
                }
            }
        }

        // Сцена для размещения компонентов
        Rectangle {
            id: scene
            color: "#ecf0f1"

            property var createdComponents: []

            // Фоновый текст
            Rectangle {
                anchors.fill: parent
                color: "#fafafa"
                z: -1

                Text {
                    anchors.centerIn: parent
                    text: scene.createdComponents.length === 0 ?
                              "✨ Нажмите на компонент слева для создания\nили перетащите его сюда ✨" :
                              "📦 Активных компонентов: " + scene.createdComponents.length
                    color: "#bdc3c7"
                    font.pixelSize: 16
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            // Функция создания компонента в указанных координатах
            function createComponentAt(x, y, componentFile, componentName) {
                // Создаем обертку
                var wrapper = draggableComponentWrapper.createObject(scene, {
                                                                         x: x - 125, // Центрируем по курсору
                                                                         y: y - 90,
                                                                         componentSource: componentFile
                                                                     })

                if (wrapper) {
                    createdComponents.push(wrapper)
                    console.log("Создан компонент:", componentName, "в позиции:", x, y)

                    // Обновляем статистику
                    statsText.text = "📦 Всего: " + createdComponents.length

                    // Анимация появления
                    wrapper.opacity = 0
                    wrapper.scale = 0.8

                    var animation = Qt.createQmlObject(
                                'import QtQuick 2.15; SequentialAnimation {' +
                                '   NumberAnimation { target: wrapper; property: "opacity"; to: 1; duration: 200 }' +
                                '   NumberAnimation { target: wrapper; property: "scale"; to: 1; duration: 200 }' +
                                '}',
                                wrapper,
                                "appearAnimation"
                                )
                    animation.start()

                    return wrapper
                } else {
                    console.error("Не удалось создать компонент:", componentName)
                    return null
                }
            }

            // Функция создания плавающего компонента
            function createFloatingComponent(componentFile, componentName) {
                var x = Math.random() * (scene.width - 250)
                var y = Math.random() * (scene.height - 180)
                createComponentAt(x + 125, y + 90, componentFile, componentName)
            }

            // Функция очистки всех компонентов
            function clearAllComponents() {
                for (var i = 0; i < createdComponents.length; i++) {
                    if (createdComponents[i]) {
                        createdComponents[i].destroy()
                    }
                }
                createdComponents = []
                statsText.text = "📦 Всего: 0"
                console.log("Все компоненты очищены")
            }

            // DropArea для перетаскивания из списка
            DropArea {
                anchors.fill: parent

                onEntered: {
                    // Визуальный эффект при наведении
                    parent.color = "#e8f4f8"
                }

                onExited: {
                    parent.color = "#ecf0f1"
                }

                onDropped: {
                    parent.color = "#ecf0f1"
                    try {
                        var data = JSON.parse(drop.text)
                        createComponentAt(drop.x, drop.y, data.file, data.name)
                    } catch(e) {
                        console.error("Ошибка при обработке drop:", e)
                    }
                }
            }
        }
    }

    // Таймер для обновления статистики (на случай если компоненты удаляются извне)
    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: {
            if (scene.createdComponents) {
                statsText.text = "📦 Всего: " + scene.createdComponents.length
            }
        }
    }
}