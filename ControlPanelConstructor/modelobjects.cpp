#include "modelobjects.h"

modelobjects::modelobjects(QObject *parent) : QAbstractListModel(parent) {

    dataModel << (QVariantMap{{"id", 1}, {"name", "Substrates"}})
          << (QVariantMap{{"id", 3}, {"name", "Buttons"}})
          << (QVariantMap{{"id", 4}, {"name", "Lamps"}})
          << (QVariantMap{{"id", 5}, {"name", "Toggles"}});

    this->setItems(dataModel);
}

void modelobjects::setItems(const QList<QVariantMap> &items) {
    beginResetModel(); m_items = items; endResetModel();
}

int modelobjects::rowCount(const QModelIndex &parent) const {
    Q_UNUSED(parent); return m_items.count();
}

QVariant modelobjects::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_items.size()) return QVariant();
    const QVariantMap &row = m_items.at(index.row());
    switch (role) {
    case IdRole: return row.value("id");
    case NameRole: return row.value("name");
    default: return QVariant();
    }
}

QHash<int, QByteArray> modelobjects::roleNames() const {

    QHash<int, QByteArray> roles; roles[IdRole] = "id"; roles[NameRole] = "name"; return roles; }

void modelobjects::replaceData(const QList<QVariantMap> &items) {
    // можно сделать более умный апдейт, но для простоты полное обновление beginResetModel(); m_items = items; endResetModel(); }
}
