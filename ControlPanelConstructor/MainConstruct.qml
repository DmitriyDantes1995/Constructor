/*
╔═══════════════════════════════════════════════════════════════════════════════╗
║                    КОМПОНЕНТ ДЛЯ КОНСТРУИРОВАНИЯ СЦЕН                         ║
║                                                                               ║
║  Назначение:                                                                ║
║  - Отображение дерева компонентов из папки components                         ║
║  - Добавление компонентов на сцену                                            ║
║  - Перетаскивание, выделение, изменение размеров объектов                     ║
║  - Сохранение и загрузка сцены в JSON файл                                    ║
╚═══════════════════════════════════════════════════════════════════════════════╝
*/

// Подключаем необходимые модули Qt
import QtQuick 2.15           // Базовые типы QML
import QtQuick.Controls 2.15  // Элементы управления (кнопки, списки и т.д.)
import QtQuick.Layouts 1.3    // Компоновка элементов
import Qt.labs.platform 1.1   // Нативные диалоги (FileDialog)

// Главное окно приложения
ApplicationWindow {
    id: rootWindow
    width: 1920
    height: 1080
    visible: false
    color: "#282828"

    // ---------------------- СВОЙСТВА (ПЕРЕМЕННЫЕ) --------------------------
    property int grid_width: 50          // Ширина ячейки сетки
    property int grid_height: 50         // Высота ячейки сетки

    property var my_new_objects: []      // Временный массив для сохранения
    property var sceneItems: []          // Массив всех объектов на сцене
    property var selectedItem: null      // Текущий выделенный объект
    property var expandedPaths: ({})     // Состояние развернутых папок в дереве
    property string selectedPath: ""     // Путь к выбранному компоненту
    property bool exit_event: false      // Флаг для выхода
    property bool close_after_savedialog: false  // Закрыть после сохранения

    property bool isUpdating: false      // Блокировка рекурсивного обновления свойств
    property real aspectRatio: 1.0       // Соотношение сторон (ширина/высота)

    property var componentsMap: ({})     // Карта: имя компонента -> путь к QML файлу
    property var componentPaths: ({})    // Карта: объект на сцене -> путь к его QML

    // Сигнал - событие при открытии окна
    signal eventOpen

    // ---------------------- ОБРАБОТЧИКИ СОБЫТИЙ ----------------------------
    // Срабатывает при сигнале eventOpen
    onEventOpen: {
        // Удаляем все объекты на сцене (кроме фона)
        for(var i = 1; i < workbench.children.length; i++)
            workbench.children[i].destroy();
        exit_event = false;
        close_window_popup.close();
    }

    // Срабатывает при попытке закрыть окно
    onClosing: (close) => {
        close.accepted = exit_event        // Разрешаем закрыть только если exit_event=true
        close_window_popup.open()          // Показываем диалог "Сохранить?"
    }

    // ---------------------- ФУНКЦИИ ДЛЯ ДЕРЕВА КОМПОНЕНТОВ --------------------
    // Преобразует вложенное дерево в плоский список для ListView
    // node - текущий узел дерева, depth - уровень вложенности, result - массив для результата
    function flattenTree(node, depth, result) {
        result.push({
            name: node.name,                              // Имя папки или компонента
            fullPath: node.fullPath,                      // Полный путь
            isComponent: node.isComponent,                // true = компонент, false = папка
            depth: depth,                                 // Уровень вложенности (для отступа)
            isExpanded: expandedPaths[node.fullPath] === true  // Развернута ли папка
        })
        // Если это папка, она развернута и есть дети - обрабатываем рекурсивно
        if (!node.isComponent && expandedPaths[node.fullPath] === true && node.children)
            for (var i = 0; i < node.children.length; i++)
                flattenTree(node.children[i], depth + 1, result)
    }

    // Обновляет отображение дерева компонентов
    function updateTree() {
        if (typeof treeModel === "undefined") return;     // Проверяем, что модель существует
        var flatList = [];
        var treeData = treeModel.treeData;                // Получаем данные из C++ модели
        if (treeData && treeData.length > 0) {
            flattenTree(treeData[0], 0, flatList);        // Преобразуем в плоский список
            // Заполняем карту компонентов для быстрого поиска
            componentsMap = {};
            buildComponentsMap(treeData[0]);
        }
        treeListView.model = flatList;                    // Передаём в ListView
    }

    // Разворачивает/сворачивает папку при клике
    function toggleFolder(path) {
        expandedPaths[path] = !expandedPaths[path];       // Инвертируем состояние
        updateTree();                                      // Обновляем отображение
    }

    // ---------------------- ФУНКЦИИ ДЛЯ РАБОТЫ С ОБЪЕКТАМИ НА СЦЕНЕ ------------
    // Обновляет панель свойств справа
    function updatePropertiesPanel() {
        // Если есть выделенный объект и он существует
        if (selectedItem && selectedItem.x !== undefined && selectedItem.parent) {
            // Сохраняем соотношение сторон
            if (selectedItem.width > 0 && selectedItem.height > 0) {
                aspectRatio = selectedItem.width / selectedItem.height
            }
            // Заполняем поля в панели свойств
            propX.value = selectedItem.x
            propY.value = selectedItem.y
            propZ.value = selectedItem.z || 0
            propWidth.value = selectedItem.width
            propHeight.value = selectedItem.height
            propName.text = selectedItem.objectName || "Component"
            propID.text = selectedItem.my_id || ""
            propertiesGroup.visible = true                 // Показываем панель
        } else {
            propertiesGroup.visible = false                // Скрываем панель
            if (selectedItem) selectedItem = null
        }
    }

    // Снимает выделение с объекта
    function clearSelection() {
        if (selectedItem) {
            // Ищем и удаляем рамку выделения среди дочерних элементов
            for (var i = 0; i < selectedItem.children.length; i++)
                if (selectedItem.children[i] && selectedItem.children[i].isSelectionBorder)
                    selectedItem.children[i].destroy();
            selectedItem = null;
        }
        updatePropertiesPanel();
    }

    // Выделяет объект на сцене
    function selectItem(item) {
        // Проверяем, что объект существует и ещё не выделен
        if (!item || !item.parent || selectedItem === item) return;

        clearSelection();                                 // Снимаем старое выделение
        selectedItem = item;                              // Запоминаем новый объект

        // Создаём синюю рамку вокруг объекта
        var rect = Qt.createQmlObject('
            import QtQuick 2.15
            Rectangle {
                property bool isSelectionBorder: true     // Флаг для поиска рамки
                anchors.fill: parent
                color: "transparent"
                border.color: "#2196f3"
                border.width: 2
                z: 999
            }
        ', item);

        updatePropertiesPanel();                          // Обновляем панель свойств
    }

    // Удаляет объект со сцены
    function deleteItem(item) {
        if (!item) return;
        if (selectedItem === item) selectedItem = null;   // Снимаем выделение
        var index = sceneItems.indexOf(item);
        if (index !== -1) sceneItems.splice(index, 1);    // Удаляем из массива
        item.visible = false;
        item.parent = null;                               // Отвязываем от родителя
        statusText.text = "Deleted";
        updatePropertiesPanel();
    }

    // Очищает всю сцену
    function clearScene() {
        selectedItem = null;
        for (var i = 0; i < sceneItems.length; i++)
            if (sceneItems[i]) sceneItems[i].parent = null;
        sceneItems = [];
        statusText.text = "Cleared";
        updatePropertiesPanel();
    }

    // Делает объект интерактивным: перетаскивание, выделение, удаление
    function makeInteractive(obj) {
        obj.z = 100;                                      // Поднимаем выше фона

        // Создаём MouseArea для перетаскивания и кликов
        var dragArea = Qt.createQmlObject('
            import QtQuick 2.15
            MouseArea {
                anchors.fill: parent
                drag.target: parent
                drag.axis: Drag.XAndYAxis
                cursorShape: Qt.DragMoveCursor
                hoverEnabled: true
                z: 1000

                onClicked: {
                    selectItem(parent);                   // Выделение при клике
                }

                onDoubleClicked: {
                    // Удаление при двойном клике
                    for (var i = 0; i < window.sceneItems.length; i++) {
                        if (window.sceneItems[i] === parent) {
                            window.sceneItems.splice(i, 1);
                            break;
                        }
                    }
                    if (window.selectedItem === parent) {
                        window.clearSelection();
                    }
                    parent.destroy();
                    window.statusText.text = "Deleted";
                }
            }
        ', obj);

        // Создаём оранжевую рамку при наведении мыши
        var hoverBorder = Qt.createQmlObject('
            import QtQuick 2.15
            Rectangle {
                anchors.fill: parent
                color: "transparent"
                border.color: "#ff9800"
                border.width: 1
                visible: false
                z: 999

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: parent.visible = true      // Показываем при наведении
                    onExited: parent.visible = false      // Скрываем при уходе
                }
            }
        ', obj);
    }

    // Добавляет компонент на сцену
    function addComponentToScene(path, x, y) {
        // Создаём экземпляр компонента через C++ модель
        var item = treeModel.createComponent(path, sceneContainer)
        if (item) {
            // Позиционируем по центру курсора
            item.x = x - item.width/2
            item.y = y - item.height/2

            // Сохраняем путь в отдельной карте (для последующего сохранения)
            componentPaths[item.toString()] = path;

            // Извлекаем имя компонента из пути
            var pathParts = path.split("/");
            var fileName = pathParts[pathParts.length - 1];
            var componentName = fileName.replace(".qml", "");

            // Добавляем пользовательские свойства
            item.my_type = componentName;
            item.my_subtype = componentName;
            item.my_id = "";
            item.my_steps = "";
            item.propertyObj = "";

            makeInteractive(item);                        // Делаем интерактивным
            sceneItems.push(item);                        // Добавляем в массив
            statusText.text = "Added: " + componentName;
        }
        return item;
    }

    // ---------------------- ФУНКЦИИ ДЛЯ ЗАГРУЗКИ/СОХРАНЕНИЯ --------------------
    // Открывает диалог загрузки
    function loadSceneFromJson() {
        loadDialog.open();
    }

    // Заполняет карту компонентов для быстрого поиска по имени
    function buildComponentsMap(node) {
        // Проверяем компоненты в текущем узле
        if (node.components && node.components.length > 0) {
            for (var i = 0; i < node.components.length; i++) {
                var comp = node.components[i];
                componentsMap[comp.name] = comp.fullPath;
            }
        }

        // Рекурсивно обходим дочерние узлы
        if (node.children) {
            for (var i = 0; i < node.children.length; i++) {
                var child = node.children[i];

                // Если узел имеет компоненты
                if (child.components && child.components.length > 0) {
                    for (var j = 0; j < child.components.length; j++) {
                        componentsMap[child.components[j].name] = child.components[j].fullPath;
                    }
                }

                // Если папка содержит QML файл с таким же именем
                if (child.fullPath) {
                    var possibleQmlPath = child.fullPath + "/" + child.name + ".qml";
                    componentsMap[child.name] = "file:///" + possibleQmlPath;
                }

                buildComponentsMap(child);
            }
        }
    }

    // ---------------------- ДИАЛОГИ -----------------------------------------
    // Диалог сохранения сцены в JSON
    FileDialog {
        id: saveDialog
        title: "Save Scene Configuration"
        fileMode: FileDialog.SaveFile
        nameFilters: ["JSON files (*.json)"]

        onAccepted: {
            var objects = [];
            var customProps = {};

            // Собираем все объекты со сцены
            for (var i = 0; i < sceneContainer.children.length; i++) {
                var child = sceneContainer.children[i];
                if (child && child.my_type !== undefined) {
                    var componentType = child.my_type || child.objectName || "Unknown";
                    var componentSubtype = child.my_subtype || "";

                    // Получаем путь из карты componentPaths
                    var fullPathToQml = componentPaths[child.toString()] || "";
                    customProps = {};
                    for (var prop in child.customProperties) {
                        customProps[prop] = child.customProperties[prop];
                    }

                    objects.push({
                        "type": componentType,
                        "subtype": componentSubtype,
                        "fullPath": fullPathToQml,
                        "x": child.x,
                        "y": child.y,
                        "z": child.z || 0,
                        "width": child.width,
                        "height": child.height,
                        "rotation": child.rotation || 0,
                        "name": child.my_id || "",
                        "steps": child.my_steps || "",
                        "property": child.propertyObj || "",
                        "customProperties": customProps
                    });
                }
            }

            if (objects.length === 0) {
                statusText.text = "No objects to save";
                return;
            }

            // Передаём данные в C++ для сохранения
            settingQml.receiveFromQml(objects, saveDialog.file);
            statusText.text = "Saved " + objects.length + " objects";
        }
    }

    // Диалог загрузки сцены из JSON
    FileDialog {
        id: loadDialog
        title: "Load Scene Configuration"
        fileMode: FileDialog.OpenFile
        nameFilters: ["JSON files (*.json)"]

        onAccepted: {
            // Читаем JSON файл через C++
            if (typeof settingQml !== "undefined" && settingQml.readJson) {
                settingQml.readJson(loadDialog.file);
                // Задержка для завершения чтения
                Qt.callLater(function() {
                    loadObjectsFromData();
                });
            } else {
                statusText.text = "Load failed - no settingQml";
            }
        }
    }

    // Функция сохранения (открывает диалог)
    function saveSceneToJson() {
        saveDialog.open();
    }

    // Восстанавливает объекты на сцене из данных
    function loadObjectsFromData() {
        var objectsData = settingQml.getObjects();
        var totalLoaded = 0;

        for (var groupName in objectsData) {
            var items = objectsData[groupName];
            if (Array.isArray(items)) {
                for (var i = 0; i < items.length; i++) {
                    var obj = items[i];
                    var componentPath = obj.fullPath;

                    if (!componentPath) continue;

                    var item = treeModel.createComponent(componentPath, sceneContainer);
                    if (item) {
                        item.x = obj.x || 0;
                        item.y = obj.y || 0;
                        item.z = obj.z || 0;
                        if (obj.width) item.width = obj.width;
                        if (obj.height) item.height = obj.height;
                        item.my_id = obj.name || "";
                        item.my_type = obj.type || groupName;
                        item.my_subtype = obj.subtype || "";

                        if (obj.customProperties) {
                            for (var prop in obj.customProperties) {
                                if (item.customProperties && item.customProperties.hasOwnProperty(prop)) {
                                    item.customProperties[prop] = obj.customProperties[prop];
                                    // Если есть метод setProperty, используем его
                                    if (typeof item.setProperty === "function") {
                                        item.setProperty(prop, obj.customProperties[prop]);
                                    }
                                }
                            }
                        }

                        // Сохраняем путь в карту для последующего сохранения
                        componentPaths[item.toString()] = componentPath;

                        makeInteractive(item);
                        sceneItems.push(item);
                        totalLoaded++;
                    }
                }
            }
        }

        statusText.text = "Loaded " + totalLoaded + " objects";
    }

    // ---------------------- ФУНКЦИИ ДЛЯ ОТЛАДКИ -----------------------------
    // Выводит структуру дерева в консоль
    function debugTree() {
        var treeData = treeModel.treeData;
        if (treeData && treeData.length > 0) {
            printTreeNodes(treeData[0], 0);
        }
    }

    function printTreeNodes(node, depth) {
        var indent = "  ".repeat(depth);
        console.log(indent + "📁 " + node.name);

        if (node.components && node.components.length > 0) {
            for (var i = 0; i < node.components.length; i++) {
                console.log(indent + "  🔧 " + node.components[i].name);
            }
        }

        if (node.children && node.children.length > 0) {
            for (var i = 0; i < node.children.length; i++) {
                printTreeNodes(node.children[i], depth + 1);
            }
        }
    }

    // ---------------------- ПОПАП ПРИ ВЫХОДЕ --------------------------------
    Popup {
        id: close_window_popup
        x: parent.width/2 - width/2; y: parent.height/2 - height/2
        width: 400; height: 300; modal: true
        Text {
            anchors.fill: parent
            horizontalAlignment: Qt.AlignHCenter
            verticalAlignment: Qt.AlignVCenter
            text: "Сохранить конфигурацию перед выходом?"
            wrapMode: Text.WordWrap
        }
        RowLayout {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: 40
            Button { text: "ДА"; onClicked: { close_after_savedialog = true; saveDialog.open() } }
            Button { text: "НЕТ"; onClicked: { exit_event = true; close() } }
            Button { text: "ОТМЕНА"; onClicked: close_window_popup.close() }
        }
    }

    // ---------------------- ВЕРХНЕЕ МЕНЮ ------------------------------------
    MainMenuConstr { id: mainMenu; height: parent.height * 0.05 }

    // ---------------------- ЛЕВАЯ ПАНЕЛЬ - ДЕРЕВО КОМПОНЕНТОВ ---------------
    Rectangle {
        id: panel_objects
        width: parent.width * 0.14
        anchors { left: parent.left; top: mainMenu.bottom; bottom: parent.bottom; margins: 5 }
        color: "#f5f5f5"; border.color: "#ddd"

        ColumnLayout {
            anchors.fill: parent; anchors.margins: 10; spacing: 10
            Text { text: "Components"; font.bold: true; font.pixelSize: 16; Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter }
            Rectangle { height: 1; Layout.fillWidth: true; color: "#ddd" }

            ScrollView {
                Layout.fillWidth: true; Layout.fillHeight: true; clip: true
                ListView {
                    id: treeListView
                    width: parent.width
                    spacing: 1

                    // Делегат - как отображать каждый элемент дерева
                    delegate: Item {
                        width: parent.width
                        height: 60

                        // Фон с цветом при наведении
                        Rectangle {
                            anchors.fill: parent
                            color: mouseArea.containsMouse ? "#e8e8e8" : "white"
                        }

                        // Основное содержимое
                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: modelData.depth * 20 + 10
                            anchors.rightMargin: 10
                            spacing: 10

                            // Превью компонента
                            Rectangle {
                                width: 50; height: 50
                                radius: 5; color: "#f5f5f5"; border.color: "#ddd"
                                clip: true
                                visible: modelData.isComponent === true
                                Loader {
                                    anchors.fill: parent; anchors.margins: 4
                                    source: modelData.isComponent ? modelData.fullPath : ""
                                    asynchronous: true
                                }
                            }

                            // Иконка папки
                            Text {
                                text: modelData.isComponent ? "" : (modelData.isExpanded ? "📂" : "📁")
                                font.pixelSize: 24
                                visible: !modelData.isComponent
                                width: 50
                                horizontalAlignment: Text.AlignHCenter
                            }

                            // Название
                            Text {
                                text: modelData.name
                                font.pixelSize: 13
                                font.bold: !modelData.isComponent
                                Layout.fillWidth: true
                                elide: Text.ElideRight
                            }
                        }

                        // MouseArea для выбора папки/компонента
                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            anchors.rightMargin: 70     // Отступ справа для кнопки Add
                            onClicked: {
                                if (modelData.isComponent) {
                                    selectedPath = modelData.fullPath
                                    statusText.text = "Selected: " + modelData.name
                                } else {
                                    toggleFolder(modelData.fullPath)
                                }
                            }
                        }

                        // Кнопка добавления компонента на сцену
                        Button {
                            id: addButton
                            text: "Add"
                            height: 28
                            width: 60
                            anchors.right: parent.right
                            anchors.rightMargin: 10
                            anchors.verticalCenter: parent.verticalCenter
                            visible: modelData.isComponent === true
                            z: 10
                            onClicked: {
                                addComponentToScene(modelData.fullPath, workbench.width/2, workbench.height/2);
                            }
                        }
                    }
                }
            }
            Text { id: statusText; text: "Select a component"; color: "#666"; font.pixelSize: 12 }
        }
    }

    // ---------------------- ЦЕНТРАЛЬНАЯ ПАНЕЛЬ - СЦЕНА -----------------------
    Rectangle {
        id: workbench
        anchors { left: panel_objects.right; right: object_control.left; top: mainMenu.bottom; bottom: parent.bottom }
        color: "black"; border.color: "#ccc"

        ColumnLayout {
            anchors.fill: parent; anchors.margins: 10
            Item {
                Layout.fillWidth: true; Layout.fillHeight: true
                // Контейнер для объектов на сцене
                Item { id: sceneContainer; anchors.fill: parent; z: 10 }
                // Область для Drop (перетаскивание из дерева)
                DropArea {
                    anchors.fill: parent; z: 0
                    onDropped: {
                        if (drop.hasText)
                            addComponentToScene(drop.text, drop.x, drop.y)
                    }
                }
            }
            // Кнопки управления внизу сцены
            RowLayout {
                Text { Layout.fillWidth: true }
                Button { text: "Save JSON"; onClicked: saveSceneToJson() }
                Button { text: "Load JSON"; onClicked: loadSceneFromJson() }
                Button { text: "Clear All"; onClicked: clearScene() }
                Button {
                    text: "Refresh"
                    onClicked: {
                        treeModel.loadFromPath("components");
                        expandedPaths = {};
                        updateTree();
                    }
                }
                Button { text: "Debug Tree"; onClicked: debugTree() }
            }
        }
    }

    // ---------------------- ПРАВАЯ ПАНЕЛЬ - СВОЙСТВА -------------------------
    Rectangle {
        id: object_control
        width: parent.width * 0.14
        anchors { top: mainMenu.bottom; right: parent.right; bottom: parent.bottom; margins: 5 }
        color: "#6e6e6e"; radius: 10; border.color: "black"; border.width: 3

        ColumnLayout {
            anchors.fill: parent; anchors.margins: 10; spacing: 10
            Text { text: "Properties"; font.bold: true; font.pixelSize: 16; Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter }
            Rectangle { height: 1; Layout.fillWidth: true; color: "#ddd" }

            // Группа свойств (видна только когда выбран объект)
            GroupBox {
                id: propertiesGroup
                title: "Selected Object"
                visible: false
                Layout.fillWidth: true

                ColumnLayout {
                    spacing: 8
                    // Имя объекта
                    RowLayout {
                        Label { text: "Name:"; width: 55 }
                        TextField {
                            id: propName
                            Layout.fillWidth: true
                            readOnly: true
                            background: Rectangle { color: "#f0f0f0"; radius: 3 }
                        }
                    }
                    // ID объекта (можно редактировать)
                    RowLayout {
                        Label { text: "ID:"; width: 55 }
                        TextField {
                            id: propID
                            Layout.fillWidth: true
                            placeholderText: "Enter object ID"
                            onTextChanged: {
                                if (selectedItem) selectedItem.my_id = text
                            }
                        }
                    }
                    // Координаты
                    RowLayout { Label { text: "X:"; width: 55 } SpinBox { id: propX; editable: true; from: -10000; to: 10000; Layout.fillWidth: true; onValueModified: if(selectedItem) selectedItem.x = value } }
                    RowLayout { Label { text: "Y:"; width: 55 } SpinBox { id: propY; editable: true; from: -10000; to: 10000; Layout.fillWidth: true; onValueModified: if(selectedItem) selectedItem.y = value } }
                    RowLayout { Label { text: "Z:"; width: 55 } SpinBox { id: propZ; editable: true; from: -100; to: 100; Layout.fillWidth: true; onValueModified: if(selectedItem) selectedItem.z = value } }

                    Rectangle { height: 1; Layout.fillWidth: true; color: "#ddd" }

                    // Размеры с пропорциональным масштабированием
                    RowLayout {
                        Label { text: "Width:"; width: 55 }
                        SpinBox {
                            id: propWidth
                            editable: true
                            from: 10; to: 2000
                            Layout.fillWidth: true
                            onValueModified: {
                                if (selectedItem && !isUpdating) {
                                    isUpdating = true
                                    selectedItem.width = value
                                    selectedItem.height = value / aspectRatio
                                    propHeight.value = selectedItem.height
                                    isUpdating = false
                                }
                            }
                        }
                    }
                    RowLayout {
                        Label { text: "Height:"; width: 55 }
                        SpinBox {
                            id: propHeight
                            editable: true
                            from: 10; to: 2000
                            Layout.fillWidth: true
                            onValueModified: {
                                if (selectedItem && !isUpdating) {
                                    isUpdating = true
                                    selectedItem.height = value
                                    selectedItem.width = value * aspectRatio
                                    propWidth.value = selectedItem.width
                                    isUpdating = false
                                }
                            }
                        }
                    }

                    Component {
                        id: boolEditor
                        CheckBox {
                            property string propertyName
                            property bool propertyValue
                            checked: propertyValue
                            onCheckedChanged: {
                                if (selectedItem && selectedItem.setProperty) {
                                    selectedItem.setProperty(propertyName, checked)
                                } else if (selectedItem && selectedItem.customProperties) {
                                    selectedItem.customProperties[propertyName] = checked
                                }
                            }
                        }
                    }

                    Component {
                        id: numberEditor
                        SpinBox {
                            property string propertyName
                            property real propertyValue
                            from: -1000; to: 1000
                            value: propertyValue
                            onValueModified: {
                                if (selectedItem && selectedItem.setProperty) {
                                    selectedItem.setProperty(propertyName, value)
                                } else if (selectedItem && selectedItem.customProperties) {
                                    selectedItem.customProperties[propertyName] = value
                                }
                            }
                        }
                    }

                    Component {
                        id: stringEditor
                        TextField {
                            property string propertyName
                            property string propertyValue
                            text: propertyValue
                            onTextChanged: {
                                if (selectedItem && selectedItem.setProperty) {
                                    selectedItem.setProperty(propertyName, text)
                                } else if (selectedItem && selectedItem.customProperties) {
                                    selectedItem.customProperties[propertyName] = text
                                }
                            }
                        }
                    }
                    ColumnLayout {
                        Repeater {
                            model: selectedItem ? Object.keys(selectedItem.customProperties) : []
                            delegate: RowLayout {
                                Label { text: modelData + ":"; width: 80 }
                                Loader {
                                    sourceComponent: {
                                        var val = selectedItem.customProperties[modelData];
                                        if (typeof val === "boolean") return boolEditor;
                                        if (typeof val === "number") return numberEditor;
                                        if (typeof val === "string") return stringEditor;
                                        return defaultEditor;
                                    }
                                    onLoaded: {
                                        if (typeof item === "object") {
                                            item.propertyName = modelData;
                                            item.propertyValue = selectedItem.customProperties[modelData];
                                        }
                                    }
                                }
                            }
                        }
                    }

                    Rectangle { height: 1; Layout.fillWidth: true; color: "#ddd" }

                    // Кнопки управления слоями
                    RowLayout {
                        Button { text: "Bring to Front"; Layout.fillWidth: true; onClicked: { if(selectedItem) { selectedItem.z = 100; propZ.value = 100 } } }
                        Button { text: "Send to Back"; Layout.fillWidth: true; onClicked: { if(selectedItem) { selectedItem.z = -100; propZ.value = -100 } } }
                    }
                    // Кнопка удаления
                    Button { text: "Delete"; Layout.fillWidth: true; onClicked: { if(selectedItem) deleteItem(selectedItem) } }
                }
            }
            // Подсказка, когда ничего не выбрано
            Text {
                text: "Select an object to view properties"
                wrapMode: Text.WordWrap
                color: "#999"
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
                Layout.fillWidth: true
                visible: !propertiesGroup.visible
            }
        }
    }

    // ---------------------- ФОН С СЕТКОЙ ------------------------------------
    Image {
        id: wallworkbench
        anchors.fill: workbench
        z: -2
        cache: false
        smooth: false
        GridView {
            id: workbench_grid
            anchors.fill: parent
            model: 10000
            cellWidth: 50; cellHeight: 50
            clip: true
            interactive: false
            visible: false
            delegate: Rectangle {
                width: grid_width
                height: grid_height
                border.width: 1
                color: "green"
            }
        }
    }

    // ---------------------- ПОДКЛЮЧЕНИЕ К C++ МОДЕЛИ -------------------------
    // Слушаем сигнал от C++ модели об изменении дерева
    Connections {
        target: treeModel
        function onTreeDataChanged() { updateTree() }
    }

    // ---------------------- ЗАГРУЗКА ПРИ СТАРТЕ -----------------------------
    Component.onCompleted: {
        if (typeof treeModel !== "undefined") updateTree()
    }
}