#include "TreeModel.h"
#include <QUrl>
#include <QDebug>

TreeModel::TreeModel(QObject *parent)
    : QObject(parent)
    , m_engine(nullptr)
{
}

void TreeModel::loadFromPath(const QString& path)
{
    m_treeData.clear();
    qDeleteAll(m_cache);
    m_cache.clear();

    QDir rootDir(path);
    if (!rootDir.exists()) {
        qWarning() << "Path not found:" << path;
        return;
    }

    Node root = buildTree(path);
    m_treeData.append(nodeToVariant(root));

    emit treeDataChanged();
    qDebug() << "Tree built successfully";
}

TreeModel::Node TreeModel::buildTree(const QString& rootPath)
{
    Node root;
    root.name = QFileInfo(rootPath).baseName();
    root.fullPath = rootPath;
    root.isComponent = false;

    scanDirectory(rootPath, root);
    return root;
}

void TreeModel::scanDirectory(const QString& dirPath, Node& parent)
{
    QDir dir(dirPath);

    // Сначала обрабатываем подпапки
    dir.setFilter(QDir::Dirs | QDir::NoDotAndDotDot);
    QStringList subDirs = dir.entryList();
    for (const QString& subDir : subDirs) {
        Node child;
        child.name = subDir;
        child.fullPath = dirPath + "/" + subDir;
        child.isComponent = false;

        scanDirectory(child.fullPath, child);

        // Добавляем только если есть содержимое
        if (!child.children.isEmpty()) {
            parent.children.append(child);
        }
    }

    // Затем обрабатываем QML файлы (только на последнем уровне)
    dir.setFilter(QDir::Files);
    QStringList filters;
    filters << "*.qml";
    dir.setNameFilters(filters);

    QFileInfoList files = dir.entryInfoList();
    for (const QFileInfo& file : files) {
        Node child;
        child.name = extractName(file.fileName());
        child.fullPath = file.absoluteFilePath();
        child.isComponent = true;
        parent.children.append(child);

        // Кэшируем компонент для быстрого создания
        if (m_engine) {
            QUrl url = QUrl::fromLocalFile(child.fullPath);
            QQmlComponent* component = new QQmlComponent(m_engine, url);
            if (component->isReady()) {
                m_cache[child.fullPath] = component;
                qDebug() << "Loaded component:" << child.name;
            } else {
                qWarning() << "Failed:" << child.name << component->errorString();
                delete component;
            }
        }
    }
}

QVariantMap TreeModel::nodeToVariant(const Node& node)
{
    QVariantMap result;
    result["name"] = node.name;
    result["fullPath"] = node.fullPath;
    result["isComponent"] = node.isComponent;

    QVariantList childrenList;
    for (const Node& child : node.children) {
        childrenList.append(nodeToVariant(child));
    }
    result["children"] = childrenList;

    return result;
}

QQuickItem* TreeModel::createComponent(const QString& path, QQuickItem* parent)
{
    qDebug() << "=== C++ createComponent called ===";
    qDebug() << "Path:" << path;
    qDebug() << "Parent:" << parent;
    qDebug() << "Cache contains path:" << m_cache.contains(path);

    if (!m_cache.contains(path)) {
        qWarning() << "Component not found in cache!";
        qDebug() << "Available paths in cache:" << m_cache.keys();
        return nullptr;
    }

    QQmlComponent* component = m_cache[path];
    if (!component) {
        qWarning() << "Component is null!";
        return nullptr;
    }

    qDebug() << "Component status - isReady:" << component->isReady() << "isError:" << component->isError();
    if (component->isError()) {
        qWarning() << "Component error:" << component->errorString();
    }

    QQuickItem* item = qobject_cast<QQuickItem*>(component->create());
    if (!item) {
        qWarning() << "Failed to create item!";
        return nullptr;
    }

    if (parent) {
        item->setParentItem(parent);
        qDebug() << "Item parent set to:" << parent->objectName();
    }

    qDebug() << "Item created successfully! Size:" << item->width() << "x" << item->height();
    return item;
}


QString TreeModel::extractName(const QString& fileName)
{
    return fileName.left(fileName.lastIndexOf('.'));
}

void TreeModel::saveSceneToFile(const QString& jsonString, const QString& filePath)
{
    QFile file(filePath);
    if (file.open(QIODevice::WriteOnly | QIODevice::Text)) {
        QTextStream stream(&file);
        stream << jsonString;
        file.close();
        qDebug() << "Saved to:" << filePath;
    } else {
        qWarning() << "Failed to save:" << filePath;
    }
}