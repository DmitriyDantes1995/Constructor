#ifndef QQMLCLIENTADAPTER_H
#define QQMLCLIENTADAPTER_H

#include <QObject>
#include "QAbstractClient.h"
/*!
 * \brief The QQmlClientAdapter class
 *
 * Для управления клиентом в QML требуется чтобы объект находился в потоке QML.
 * QAbstractClient выполняется в отдельном потоке, по этому для использования в QML требутся адаптер.
 */
class QQmlClientAdapter : public QObject
{
    Q_OBJECT
    QAbstractClient *m_Client;
public:
    explicit QQmlClientAdapter(QObject *parent = nullptr):QObject(parent)  {}
    QQmlClientAdapter(QAbstractClient *client , QObject *parent = nullptr);


    Q_PROPERTY(QJsonObject settings READ settings WRITE setSettings NOTIFY settingsChange)                             //!< Подключения к серверу
    Q_PROPERTY(QAbstractClient::ConnectionState connectionState READ connectionState NOTIFY connectionStateChange)   //!< Состояние подключения к серверу
    Q_PROPERTY(bool connected READ connected NOTIFY connectedChange)                             //!< Подключения к серверу
    Q_PROPERTY(QStringList clientList READ clientList NOTIFY clientListChange)                      //!< Получение списка зарегистрированных на сервере клиентов
    Q_PROPERTY(QString id READ id NOTIFY idChanged)                                                 //!< Идентификатор клиента присвоенный сервером
    Q_PROPERTY(bool superviserMode READ getSuperviserMode WRITE setSuperviserMode NOTIFY superviserModeChange) //!< Режим супервизора.

    QAbstractClient::ConnectionState    connectionState();
    Q_INVOKABLE bool            connected();
    QStringList                         clientList();
    QString                             id();
    bool                                getSuperviserMode();
    QJsonObject settings() const;

public slots:
    void setSuperviserMode(bool data); //!< Установить режим супервизора
    /*!
     * \brief Подключиться к серверу на основании полученных настроек клиента
     * \param id Желаемый идентификатор клиента
     */
    void    connectToServer(const QString id = QString());
    /*!
     * \brief Отключение от сервера
     */
    void    disconnectFromServer();

    // --------------- Методы Qubit
    /*!
         * \brief Запись данных
         * \param data Массив идентификаторов данных с значениями
         * \param force Признак принудительной записи, не учитывая список приоритетов записи
         */
    virtual void pushData(const QVariantHash data, bool force);

    /*!
         * \brief Запись данных
         * \param data Массив идентификаторов данных с значениями
         * \param force Признак принудительной записи, не учитывая список приоритетов записи
         */
    virtual void pushData(const PushDataVector data);
    /*!
         * \brief Запись данных с указанием времени формирования
         * \param data Массив идентификаторов данных с значениями и временем формирования
         * \param force Признак принудительной записи, не учитывая список приоритетов записи
         */
    virtual void pushDataTimed(const QHash<QString , QPair<QVariant, qint64> > data, bool force);
    /*!
         * \brief Изменить подписку на данные.
         * \param data Идентификаторы данных и тип подписки
         */
    virtual void	subscribeUpdate(const SubscribeMap data);
    /*!
         * \brief Установить подписку на данные.
         * \param data Идентификаторы данных и тип подписки
         */
    virtual void	subscribeSet(const SubscribeMap data);
    /*!
         * \brief Установить подписку на данные. Устанавливается SubscribeData (подписка на изменение данных)
         * \param data Идентификаторы данных
         */
    virtual void	subscribeSet(const QStringList data, const SubscribeType type = SubscribeDefault);
    /*!
         * \brief Удалить подписку на данные
         * \param data Идентификаторы данных
         */
    virtual void	subscribeRemove(const QStringList data);
    /*!
         * \brief Убрать клиента из списка приоритетов на запись данных
         * \param data Идентификаторы данных
         */
    virtual void	priorityRemove(const QStringList data);
    /*!
         * \brief Активировать/Заглушить клиента в списке приоритета на запись данных
         * \param data Идентификаторы данных
         */
    virtual void	priorityMute(const QStringList dataIds, bool data);
    /*!
         * \brief Активировать/Заглушить клиента в списке приоритета на запись данных
         * \param data Идентификаторы данных
         */
    virtual void	priorityMute(const ClientIdDataMuteMap data);
    /*!
         * \brief Установить приоритет записи у указанных данные.
         * \param data Идентификаторы данных
         */
    virtual void	priorityUpdate(const ClientIdDataUpdateMap data);
    /*!
         * \brief Установить приоритет записи только на указанные данные. Для остальных данных клиент будет удален из списка приоритетов
         * \param data Идентификаторы данных
         */
    virtual void	prioritySet(const ClientIdDataUpdateMap data);


    void setSettings(QJsonObject settings);

signals:
    void    connectionStateChange(QAbstractClient::ConnectionState state);   //!< Сигнал об изменении состояния подключения клиента
    void	connectedChange(bool val_);                     //!< Сигнал об изменении подключения клиента
    void	clientListChange(const QStringList avalue);     //!< Сигнал об изменении зарегистрированных на сервере клиентов
    void	idChanged(QString id);                          //!< Сигнал об изменении идентификатора клиента выдаваемого сервером
    void	superviserModeChange(bool val_);                //!< Сигнал об изменении идентификатора режима супервизора
    /*!
     * \brief Получение измененных данных
     * \param data Значение данных
     */
    void	dataReceive(const QVector<QInQubitData> data);
    /*!
     * \brief Сигнал о регистрации на сервере
     * \param aclid идентификатор клиента присвоенный сервером
     */
    void	connectedToServer(QString aclid);
    /*!
     * \brief Сигнал об отключении от сервера
     * \param aclid идентификатор клиента присвоенный сервером
     */
    void	disconnectedFromServer(QString aclid = QString());
    void    settingsChange(QJsonObject settings);
};

#endif // QQMLCLIENTADAPTER_H
