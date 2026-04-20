#ifndef QQUBITDATASTORAGE_H
#define QQUBITDATASTORAGE_H

#include <QObject>
#include <QHash>

#include "Client/QAbstractClient.h"
#include "QQubitData.h"

class QQubitDataStorage : public QObject{
    Q_OBJECT
    quint32 m_qDataCount;

protected:
    QVector<QMetaObject::Connection> m_Connection;	//!< Список установленных соединений при смене клиента. Необходимо, для разрава соединений при смене клиента
    /*!
     * \brief Буфер данных измененных до установления связи
     * \details Необходимо при искользовании функции getData до установик соединения (при создании объекта данных).
	 */
    SubscribeMap    m_SubscribeOnConnect;
    PushDataMap     m_DataOnConnect;


    QAbstractClient	*m_Client;			//!< Объект клиента
    virtual void	fSetClientConnections(QAbstractClient *);   //!< Установка подключений при установке клиента

    QHash<QString, QQubitData *>	m_Data;	//!< Хранит все созданные объекты данных, посколько использовать parent нельзя.
                                            //! (Объекты данных и QClientDataStorage могут находиться в разных потоках. Для qml в одном, для QJSEngine в разных)

    virtual QQubitData*		fCreateDataObject();                //!< Фабричный метод для объектов данных
private slots:
	/*!
	 * \brief Получение сигнала об отключении от сервера
	 * \param aclid
	 */
    void	setDataOnConnect(QString = QString());

public:
    explicit QQubitDataStorage( QObject *parent = nullptr);
    virtual ~QQubitDataStorage();
    Q_PROPERTY(QStringList keys READ keys NOTIFY onKeysChanged)   //!< Свойство списка ключей данных
    QStringList keys() const;                                   //!< Получение списка ключей данных
    Q_PROPERTY(quint32 qDataCount READ qDataCount NOTIFY qDataCountChanged)
    quint32 qDataCount() const;
    Q_PROPERTY(QAbstractClient* client READ getClient WRITE setClient NOTIFY onClientChange)
    QAbstractClient* getClient();		//!< Получение клиента

    /*!
     * \brief Получение объекта данных
     * \param id_ id данных
     * \param subscribe признак установки подписки на данные
     * \return Указатель на объект данных
     */
    Q_INVOKABLE QQubitData*	getData(QString id, SubscribeType subscribe = SubscribeDefault);


public slots:


    /*!
     * \brief Установка значение данных от сервера
     * \param data данные
     */
    void	setQubitData(const QVector<QInQubitData> data);

    void    setClient(QAbstractClient* client);		//!< Установка клиента
	/*!
	 * \brief Отправить массив данных на сервер
     * \param data данные
     * \param force призанак принудительной записи
	 */
    void	pushData(QVariantHash data, bool force = false);
    /*!
     * \brief Отправить массив данных на сервер
     * \param data данные
     * \param force призанак принудительной записи
     */
    void	pushData(QVariantMap data, bool force = false);
	/*!
	 * \brief Отправить данные на сервер
     * \param id Id данных
     * \param data Данные для отправки
     * \param force призанак принудительной записи
     */
    void	pushData(QString id, QVariant data, bool force = false);
    /*!
     * \brief Отправить данные на сервер
     * \param id объект данных
     * \param data данные для отправки
     * \param force призанак принудительной записи
     */
    void	pushData(QQubitData* qdata, QVariant data, bool force = false);
	/*!
     * \brief Обновить подписку на данные
     * \param data Список id данных
	 */
    void	subscribeUpdate(QStringList  data, SubscribeType subscribe = SubscribeDefault);
    /*!
     * \brief Обновить подписку на данные
     * \param data Список id данных
     */
    void	subscribeUpdate(SubscribeMap  data);
    /*!
     * \brief Установить подписку только указанные на данные
     * \param data список подписок
     */
    void	subscribeSet(SubscribeMap  data);
	/*!
	 * \brief Убрать данные из подписки
     * \param data Список id данных
	 */
    void	subscribeRemove(QStringList  data);
	/*!
     * \brief Запретить запись данных на сервере
     * \param data Список id данных
	 */
    void	mute(QStringList  data);
	/*!
     * \brief Разрешить запись данных на сервере
     * \param data Список id данных
	 */
    void	unmute(QStringList  data);

signals:
    void	beginReceivePacket();                       //!< Сигнал о начале обработки пришедшего пакета
    void	endReceivePacket();                         //!< Сигнал об окончании обработки пришедшего пакета
    void	onKeysChanged(QStringList keys);            //!< Сигнал об изменении списка полученных данных
    void	onClientChange(QAbstractClient* client_);	//!< Сигнал об изменении клиента    
    void    qDataCountChanged(quint32 qDataCount);         //!< Сигнал об изменении кол-ва данных Qubit
};

#endif // QQUBITDATASTORAGE_H
