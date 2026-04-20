#ifndef QDATATYPES_H
#define QDATATYPES_H
#include <QObject>
#include <QHash>
#include <QSet>

#include <QDebug>

enum SubscribeType {
    SubscribeOff        = 0,    //!< Подписка на данные отключена
    SubscribeSystem     = 1,    //!< Отправка при изменении режима подписки или приоритета данных
    SubscribeProducer   = 5,    //!< Отправка при изменении поставщика данных
    SubscribeData       = 10,   //!< Отправка при изменении значения данных
    SubscribeUpdateTime = 20,   //!< Отправка при изменении времени формирования данных
    SubscribeDataTime   = 30    //!< Отправка при изменении времени отправки данных. (фактически на отправку данных клиентом)
};

const SubscribeType SubscribeDefault = SubscribeData;

/*!
 * \brief Структура синхронизаци данных
 */
struct QSyncTimeData{
    qint64	client_sendtime = 0;
    qint64	server_readtime = 0;
    qint64	server_sendtime = 0;
    qint64	client_readtime = 0;
};

/*!
 * \brief Структура данных отправляемых серверу.
 */
struct QPushQubitData {
    QString		id;             //!< ID данных
    QVariant	data;           //!< Данных полученных от сервера
    QString		producer;       //!< Текущий поставщик данных
    qint64		datatime = 0;   //!< (нс), Время формирование данных
    bool        force = false;  //!< Признак принудетельной записи
};
/*!
 * \brief Структура данных получаемых от сервера.
 */
struct QInQubitData {
    QString         id;             //!< ID данных
    QVariant        data;           //!< Данных полученных от сервера
    QString         producer;       //!< Текущий поставщик данных
    qint64          datatime = 0;   //!< (нс), Время формирование данных
    qint64          updatetime = 0; //!< (нс), Серверное время обновления данных
    qint64          valuetime = 0;  //!< (нс), Серверное время изменения значения данных
    QStringList     priority;       //!< Список текущих приоритетных клиентов
    QStringList     subscribe;      //!< Список подписки на данные
};


typedef quint32 PriorityLevel;  //!< Тип уровня приоритета

typedef QHash<QString, QPair<PriorityLevel, bool> > PriorityQueue;  //!< Тип очереди приоритетов клиетов на запись данных
typedef QHash<QString, QHash<QString, bool> > ClientIdDataMuteMap;            //! QPair используется для сохранения последовательности изменения приоритетов!
typedef QHash<QString, QHash<QString,PriorityLevel> > ClientIdDataUpdateMap;  //!     в противном случае результат будет не определен.
typedef QMultiHash<QString, QString> ClientIdDataIdMap;
typedef QHash<QString, PriorityQueue> ClientIdPriorityQueueMap; //!< Содержит массив с ключом идентификатором клиента и со значением

typedef QHash <QString, SubscribeType>   SubscribeMap;   //!< Тип списка подписчиков на данные
typedef QHash<QString, SubscribeMap> ClientIdSubsribeMap;

typedef QHash<QString, QPair<QVariant, qint64> > QTimedDataMap;  //!< Массив содержит данные с меткой времени.

typedef QVector<QPushQubitData> PushDataVector;         //!< Массив данных с ключом идентификатором клиента
typedef QHash<QString, QPushQubitData> PushDataMap;     //!< Массив данных с ключом идентификатором клиента




Q_DECLARE_METATYPE(QSyncTimeData)
Q_DECLARE_METATYPE(SubscribeMap)

Q_DECLARE_METATYPE(PriorityQueue)
Q_DECLARE_METATYPE(ClientIdDataMuteMap)
Q_DECLARE_METATYPE(ClientIdDataUpdateMap)
Q_DECLARE_METATYPE(ClientIdDataIdMap)
Q_DECLARE_METATYPE(ClientIdPriorityQueueMap)

Q_DECLARE_METATYPE(ClientIdSubsribeMap)

Q_DECLARE_METATYPE(QTimedDataMap)

Q_DECLARE_METATYPE(QInQubitData)
Q_DECLARE_METATYPE(QPushQubitData)

// -----------------------------------------------------------------------------
QDebug operator<< (QDebug d, const QInQubitData &data);
QDebug operator<< (QDebug d, const QSyncTimeData &data);


#endif // QDATATYPES_H
