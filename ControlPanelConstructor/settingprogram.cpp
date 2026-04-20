#include "settingprogram.h"
SettingProgram::SettingProgram(QObject *parent) : QObject(parent)
{
    QSettings settings("config.ini", QSettings::IniFormat);
    settings.clear();
}

QVariantMap SettingProgram::getObjects()
{
    return my_qVariantMap;
}

void SettingProgram::readIni(QString str)
{
    map_for_qml.clear();
    qDebug() << "str = " << str;
    str.remove("file:///");
    qDebug() << "str new = " << str;
    QSettings settings(str, QSettings::IniFormat);
    settings.beginGroup("ObjectInfo");
    qDebug() << "keys = " << settings.allKeys().size();
    for(int i = 0; i < settings.allKeys().size(); i++)
    {
        map_for_qml.insert(settings.allKeys().at(i) , settings.value(settings.allKeys().at(i)));
    }
    qDebug() << "map for qml = " << map_for_qml;

}

void SettingProgram::readJson(QString str)
{
    qDebug() << "readJson called with:" << str;
    str.remove("file:///");
    QFile jsonFile(str);
    if (!jsonFile.open(QIODevice::ReadOnly))
    {
        qDebug() << "Failed to open file:" << str;
        return;
    }

    QByteArray saveData = jsonFile.readAll();
    QJsonDocument jsonDocument = QJsonDocument::fromJson(saveData);

    my_qVariantMap.clear();

    if (jsonDocument.isArray()) {
        // Массив объектов - группируем по полю "type"
        QJsonArray array = jsonDocument.array();
        QMap<QString, QJsonArray> groupedMap;

        for (int i = 0; i < array.size(); i++) {
            QJsonObject obj = array.at(i).toObject();
            QString type = obj["type"].toString();
            if (type.isEmpty()) type = "Unknown";
            groupedMap[type].append(obj);
        }

        for (auto it = groupedMap.begin(); it != groupedMap.end(); ++it) {
            my_qVariantMap.insert(it.key(), it.value());
        }
    }
    else if (jsonDocument.isObject()) {
        QJsonObject root = jsonDocument.object();

        // Проходим по всем ключам верхнего уровня
        for (const QString& key : root.keys()) {
            QJsonValue value = root.value(key);

            if (value.isArray()) {
                // Ключ - это тип, значение - массив объектов
                my_qVariantMap.insert(key, value.toArray());
                qDebug() << "Loaded type:" << key << "count:" << value.toArray().size();
            }
            else if (value.isObject()) {
                // Вложенный объект - обрабатываем его ключи
                QJsonObject nested = value.toObject();
                for (const QString& nestedKey : nested.keys()) {
                    if (nested.value(nestedKey).isArray()) {
                        my_qVariantMap.insert(nestedKey, nested.value(nestedKey).toArray());
                        qDebug() << "Loaded nested type:" << nestedKey << "count:" << nested.value(nestedKey).toArray().size();
                    }
                }
            }
        }
    }

    qDebug() << "Loaded" << my_qVariantMap.size() << "groups";
    jsonFile.close();
}


void SettingProgram::receiveFromQml(QJsonArray data, QString save_url)
{
    save_url.remove("file:///");
    save_url.remove(".json");
    QFile jsonFile(save_url + ".json");
    if (!jsonFile.open(QIODevice::WriteOnly))
    {
        qDebug() << "Failed to open file:" << save_url;
        return;
    }

    qDebug() << "data from qml = " << data;
    qDebug() << "data count = " << data.count();

    // Группируем объекты по типу
    QJsonObject rootObject;
    QMap<QString, QJsonArray> groupedObjects;

    for (int i = 0; i < data.count(); i++) {
        QJsonObject obj = data.at(i).toObject();
        QString type = obj["type"].toString();
        if (type.isEmpty()) type = "Unknown";
        groupedObjects[type].append(obj);
    }

    // Заполняем корневой объект
    for (auto it = groupedObjects.begin(); it != groupedObjects.end(); ++it) {
        rootObject.insert(it.key(), it.value());
    }

    jsonFile.write(QJsonDocument(rootObject).toJson(QJsonDocument::Indented));
    jsonFile.close();

    qDebug() << "Saved" << data.count() << "objects, grouped into" << groupedObjects.size() << "categories";
}


// void SettingProgram::receiveFromQml(QJsonArray data, QString save_url)
// {
//     save_url.remove("file:///");
//     save_url.remove(".json");
//     QFile jsonFile(save_url + ".json");
//     if (!jsonFile.open(QIODevice::WriteOnly))
//     {
//         return;
//     }
//     qDebug() << "data from qml = " << data;
//     qDebug() << "data count = " << data.count();
//     qDebug() << "save_url = " << save_url;

//     QJsonObject rootObject;
//     QJsonObject main_objects;
//     QJsonObject jObj;
//     QJsonArray subtype_array;
//     QJsonObject typeObj;
//     QJsonArray array2;
//     QList <QString> m_type;

//     for(int i = 0; i < data.count(); i++)
//     {
//         jObj = data.at(i).toObject();
//         m_type.append(jObj["type"].toString());
//     }
//     qDebug() << "prepare m_type = " << m_type;
//     QStringList newLst = m_type;
//     newLst.removeDuplicates();
//     qDebug() << "after newLst = " << newLst;

//     int iter;
//     for(int i=0;i<newLst.size();i++)
//     {
//         for(int j = 0; j < data.count(); j++)
//         {
//             jObj = data.at(j).toObject();
//             if(jObj["type"].toString() == newLst.at(i))
//             {
//                 subtype_array.push_back(jObj);
//             }
//         }
//         main_objects.insert(newLst.at(i), subtype_array);
//         iter = subtype_array.count();
//         for(int k = 0; k<iter;k++)
//         {
//             subtype_array.removeLast();

//         }
//     }
//     rootObject.insert("Su_35" , main_objects);
//     jsonFile.write(QJsonDocument(rootObject).toJson(QJsonDocument::Indented));
//     jsonFile.close();
// }

