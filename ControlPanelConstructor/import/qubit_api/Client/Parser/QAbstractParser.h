#ifndef QABSTRACTPARSER_H
#define QABSTRACTPARSER_H

#include <QObject>
#include <QHash>
#include <QPair>
#include <QVariant>
#include "Client/QDataTypes.h"
#include "QQubitData.h"

class QAbstractParser : public QObject
{
	Q_OBJECT

public:
	explicit QAbstractParser(QObject *parent = nullptr);

signals:
    /*!
     * \brief Данные упакованы и готовы к отправке.
     * \param adata
     */
    void	onDataPacked(const QByteArray adata);
	/*!
	 * \brief Сигнал об обновлении данных на сервере
	 * \param abuffer Буфер данных с ключом - идентификатором данных, значение пара из значния данных и активного клиента
	 */
    void	onDataReceive(const QVector<QInQubitData> data);
	/*!
	 * \brief Сигнал об изменении списка клиентов
	 * \param avalue Список зарегистрированных на сервере клиентов
	 */
    void	onClientsList(const QStringList avalue);
    /*!
     * \brief onAcceptConnection Получение подтверждения регистрации на сервере
     * \param aid Идентификатор клиента присвоенный сервером
     */
    void	onAcceptConnection(const QString aid);
    /*!
     * \brief onSyncTime Получение данных синхронизации времени от сервера
     * \param syncdata_ данные синхронизации
     */
    void	onSyncTime(QSyncTimeData syncdata_);

public slots:
	/*!
     * \brief Функция для разбора входных данных
	 * \param adata Полученные данные от клиента
	 */
    virtual void	parseData(const QByteArray& adata, qint64 datatime_) = 0;
    /*!
     * \brief Запись данных
     * \param data Данные для записи
     */
    virtual void pushData(const PushDataVector data, qint64 time) = 0;
    /*!
     * \brief Обновить подписку у заданных клиентов на указанные данные
     * \param data Данные
     */
    virtual void	subscribeUpdate(const ClientIdSubsribeMap data, qint64 time) = 0;
    /*!
     * \brief Установить подписку у заданных клиентов только на указанные данные
     * \param data Данные
     */
    virtual void	subscribeSet(const ClientIdSubsribeMap data, qint64 time) = 0;
    /*!
     * \brief Удалить клиента из списка приоритетов для заданных данных
     * \param data Данные
     */
    virtual void	priorityRemove(const ClientIdDataIdMap data, qint64 time) = 0;
    /*!
     * \brief Активировать/Заглушить приоритет клиента
     * \param data Данные
     */
    virtual void	priorityMute(const ClientIdDataMuteMap data, qint64 time) = 0;
    /*!
     * \brief Обновить уровень приоритета клиента для указанных данных
     * \param data Данные
     */
    virtual void	priorityUpdate(const ClientIdDataUpdateMap data, qint64 time) = 0;
    /*!
     * \brief Установить приоритет для клиента, только на указанные данные
     * \param data Данные
     */
    virtual void	prioritySet(const ClientIdPriorityQueueMap data, qint64 time) = 0;
    /*!
     * \brief Синхронизировать время с сервером
     */
    virtual void	syncTime(qint64 time) = 0;
    /*!
     * \brief Установка идентификатора клиента
     * \param aclid Идентификатор клиента
     */
    virtual void	setClientID(const QString& aclid, bool supervisormode, qint64 time) = 0;
};

#endif // QABSTRACTPARSER_H
