#ifndef SETTINGPROGRAM_H
#define SETTINGPROGRAM_H

#include <QObject>
#include <QSettings>
#include "QDebug"
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QFile>
#include <QUrl>
#include "QJsonObject"
#include <QJsonDocument>
#include "QJsonArray"

class SettingProgram : public QObject
{
    Q_OBJECT

private:
    QNetworkAccessManager *manager; // менеджер сетевого доступа


public:

    explicit SettingProgram(QObject *parent = nullptr);
    QVariantMap map_for_qml;
    //    QJsonObject object_for_qml;
    QVariantMap my_qVariantMap;
    // functions
    Q_INVOKABLE void readIni(QString str);
    Q_INVOKABLE void readJson(QString str);
    Q_INVOKABLE void receiveFromQml(QJsonArray data, QString save_url);
    Q_INVOKABLE  QVariantMap getObjects();

};

#endif // SETTINGPROGRAM_H
