#ifndef MODELOBJECTS_H
#define MODELOBJECTS_H

#include <QObject>
#include <QAbstractListModel>
#include <QVariantMap>
#include <QStringList>
class modelobjects : public QAbstractListModel {
    Q_OBJECT public: enum Roles { IdRole = Qt::UserRole + 1, NameRole };

    explicit modelobjects(QObject *parent = nullptr);

    // базовый метод для установки данных
    void setItems(const QList<QVariantMap> &items);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;
     QList<QVariantMap> dataModel;
    // можно обновлять полный набор данных без потерй
    void replaceData(const QList<QVariantMap> &items);
private: QList<QVariantMap> m_items; };

#endif // MODELOBJECTS_H
