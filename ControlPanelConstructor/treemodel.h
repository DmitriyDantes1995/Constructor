#ifndef TREEMODEL_H
#define TREEMODEL_H

#include <QObject>
#include <QQmlApplicationEngine>
#include <QQmlComponent>
#include <QQuickItem>
#include <QMap>
#include <QVariantList>
#include <QDir>

class TreeModel : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QVariantList treeData READ treeData NOTIFY treeDataChanged)

public:
    explicit TreeModel(QObject *parent = nullptr);

    void setEngine(QQmlApplicationEngine* engine) { m_engine = engine; }
    QVariantList treeData() const { return m_treeData; }

    Q_INVOKABLE void loadFromPath(const QString& path);
    Q_INVOKABLE QQuickItem* createComponent(const QString& path, QQuickItem* parent = nullptr);
    Q_INVOKABLE void saveSceneToFile(const QString& jsonString, const QString& filePath);

signals:
    void treeDataChanged();

private:
    struct Node {
        QString name;           // Имя узла (папка или компонент)
        QString fullPath;       // Полный путь
        bool isComponent;       // true - это компонент (QML файл), false - папка
        QList<Node> children;   // Дочерние узлы
    };

    QQmlApplicationEngine* m_engine;
    QVariantList m_treeData;
    QMap<QString, QQmlComponent*> m_cache;

    Node buildTree(const QString& rootPath);
    QVariantMap nodeToVariant(const Node& node);
    void scanDirectory(const QString& dirPath, Node& parent);
    QString extractName(const QString& fileName);
};

#endif