#ifndef MODELKABWRAPPER_H
#define MODELKABWRAPPER_H

#include <QObject>
#include "readranet.h"
#include "QVariant"
class ModelKabWrapper : public QObject
{
    Q_OBJECT
public:
    explicit ModelKabWrapper(QObject *parent = nullptr);

    void set(const TModelKab& m);

    Q_PROPERTY(QVariant modelKab READ getModelKab NOTIFY modelKabChanged)
    QVariant getModelKab() const;
signals:
    void modelKabChanged();
private: TModelKab m_;
};

#endif // MODELKABWRAPPER_H

