#ifndef QABSTRACTCLIENT_H
#define QABSTRACTCLIENT_H

#include <QObject>
#include <QHash>
#include <QVariant>
#include <QJsonObject>
#include <QThread>
#include <QReadWriteLock>
#include "Parser/QAbstractParser.h"
#include "QQubitData.h"


class QAbstractClient : public QObject
{
	Q_OBJECT
public:

    Q_ENUM (SubscribeType)
    enum ConnectionState {WaitingForDisconnect, Disconnected, WaitingForServerConnection, WaitingForServerAcept, TimeSynchonization, Connected};
    Q_ENUM (ConnectionState)
private:
    QThread fClientThread;  //!< Поток выполнения клиента

    mutable QReadWriteLock m_settings_lock;
protected:

    ConnectionState     m_ConnectionState = Disconnected;           //!< Состояние подключения
    void                fSetConnectionState(ConnectionState state); //!< setter для состояния соединения с сервером

    QString             m_DesiredClientID;              //!< Ожидаемый идентификатор клиента отправляемый серверу сервером клиента. Если идентификатор не корректный, сервер может выдать новый.
    QString             m_ClientID;                     //!< Идентификатор установленный сервером клиента

    QVector<QSyncTimeData>  m_SyncResult;
    const qint32        c_TimeSynchronizePeriod	=	50;
    const quint16       c_SynchronizeTimes = 20;
    quint16             m_SynchronizeTimes = c_SynchronizeTimes;

    bool				fSuperviserMode = false;    //!< Режим супервайзера
    QAbstractParser*	m_Parser = nullptr;         //!< Разборщик протокола
    QAbstractParser*	fCreateJsonParser();        //!< Создать разборщик протокола json
    QThread&            fGetThread();               //!< Получить указатель на доступный поток

    SubscribeMap        m_SubscribeMap;			//!< Список подписки для автоматической подписки при переподключении.
    QStringList			m_ClientsList;			//!< Список подключенных клиентов

    virtual QJsonObject fGetSettings() const {return QJsonObject();}
    virtual void fSetSettings(const QJsonObject) {}
public:
    explicit QAbstractClient(QObject *parent = nullptr);
    QAbstractClient(QJsonObject data);
    virtual ~QAbstractClient();

    Q_PROPERTY(QJsonObject settings READ settings WRITE setSettings NOTIFY settingsChange)                             //!< Подключения к серверу
    Q_PROPERTY(ConnectionState connectionState READ connectionState NOTIFY connectionStateChange)   //!< Состояние подключения к серверу
    Q_PROPERTY(bool сonnected READ connected NOTIFY connectedChange)                             //!< Подключения к серверу
    Q_PROPERTY(QStringList clientList READ clientList NOTIFY clientListChange)                      //!< Получение списка зарегистрированных на сервере клиентов
    Q_PROPERTY(QString id READ id NOTIFY idChanged)                                                 //!< Идентификатор клиента присвоенный сервером
    Q_PROPERTY(bool superviserMode READ getSuperviserMode WRITE setSuperviserMode NOTIFY superviserModeChange) //!< Режим супервизора.

    QJsonObject settings() const {QReadLocker locker(&m_settings_lock);  return fGetSettings();}
    ConnectionState     connectionState() { return  m_ConnectionState;}
    virtual bool        connected() { return m_ConnectionState==Connected;}
    QStringList         clientList() {return m_ClientsList;}
    QString             id() const	{return m_ClientID;}
    bool                getSuperviserMode() { return fSuperviserMode;}
    Q_INVOKABLE qint64  time(qint64 offset = 0) const; //!< (нс), Получение серверного времени
    Q_INVOKABLE qint64  timeMS(qint64 offset = 0) const; //!< (мс), Получение серверного времени
    /*!
	 * \brief Создание и инициализация клиента
	 * \param asetting Настройки подключение клиента
	 */
    static QAbstractClient* createClient(const QJsonObject& asetting);


signals:

    void    connectionStateChange(ConnectionState state);   //!< Сигнал об изменении состояния подключения клиента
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
	 * \brief clientListChange Обновление списка подключенных клиентов
	 * \param avalue Список идентификаторов клиентов
	 */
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

private slots:
    /*!
     * \brief Инициализация клиента. Нужен для создание и настройки Parser в потоке клиента, а не основном потоке приложения.
     * \param data Настройки клиента
     */
    void    fInitClient();

protected slots:
	/*!
     * \brief Запрос подключения у сервера Qubit
	 */
    virtual void	fSendServerAccept ();
	/*!
     * \brief Установка состояния "Disconnect"
	 */
    virtual void	fSetDisconnectState ();
	/*!
	 * \brief Запустить процесса синхронизации времени
	 */
    void    fStartSyncTime();
    /*!
     * \brief Установка списка зарегистрированных на сервере клиентов
     * \param avalue Список зарегистрированных на сервере клиентов
     */
    void	fSetClientsList(const QStringList avalue);
    /*!
     * \brief Получение подтверждения регистрации на сервере
     * \param aid Идентификатор клиента присвоенный сервером
     */
    void	fSetServerAccepted(const QString aid);
    /*!
     * \brief Добавить данные синхронизации времени.
     * \param data данные синхронизации
     */
    void	fPushSyncData(QSyncTimeData data);

public slots:
    void setSettings(QJsonObject settings_); //!< Установка настроек клиента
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
// --------------- Абстрактные методы
protected slots:
    /*!
     * \brief Специализированное для транспорта подключение к серверу
     */
    virtual void    fConnectToServer() = 0;
    /*!
     * \brief Специализированное для транспорта отключение от серверу
     */
    virtual void    fDisconnectFromServer() = 0;
    /*!
     * \brief Специализированная для транспорта отправка данных на сервер
     * \param adata данные для отправки на сервер
     */
    virtual void	fSendData(const QByteArray adata) = 0;
    /*!
     * \brief Инициализация клиента. Нужен для создание и настройки Parser в потоке клиента, а не основном потоке приложения.
     * \param data Настройки клиента
     */
// --------------- Методы Qubit
public slots:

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
    virtual void	priorityMute(const QHash<QString, bool> data);
    /*!
     * \brief Установить приоритет записи у указанных данные.
     * \param data Идентификаторы данных
     */
    virtual void	priorityUpdate(const QHash<QString, PriorityLevel> data);
    /*!
     * \brief Установить приоритет записи только на указанные данные. Для остальных данных клиент будет удален из списка приоритетов
     * \param data Идентификаторы данных
     */
    virtual void	prioritySet(const QHash<QString, PriorityLevel> data);

};

#endif // QABSTRACTCLIENT_H
