#ifndef CSETTINGSCONFFILE_H
#define CSETTINGSCONFFILE_H

#include <QObject>
#include "QVariant"
#include "QDebug"
#include "QJsonObject"
#include "QJsonArray"
#include "QSettings"
class CSettingsConfFile : public QObject
{
    Q_OBJECT

public:
    explicit CSettingsConfFile(QObject *parent = nullptr);

    QStringList listObj;

};

#endif // CSETTINGSCONFFILE_H
