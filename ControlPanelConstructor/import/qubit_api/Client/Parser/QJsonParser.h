#ifndef QJSONPARSER_H
#define QJSONPARSER_H

#include <QObject>
#include "QAbstractParser.h"

class QJsonParser : public QAbstractParser
{
	Q_OBJECT
private:
	QVariant	fGetFieldFromJson(const QString &afield, const QJsonObject& adata);	 //!< Получить значение по ключу из объекта json



public:
	explicit QJsonParser(QObject *parent = nullptr);

signals:

public slots:
    /*!
     * \brief Установка идентификатора клиента
     * \param aclid Идентификатор клиента
     * \param supervisormode Установить режим супервизора
     */
    virtual void	setClientID(const QString& aclid, bool supervisormode, qint64 time) override;
    /*!
     * \brief Функция для разбора входных данных
     * \param adata Полученные данные от клиента
     */
    virtual void	parseData(const QByteArray& adata, qint64 datatime_) override;
    /*!
     * \brief Запись данных
     * \param data Данные для записи
     */
    virtual void pushData(const PushDataVector data, qint64 time) override;
    /*!
     * \brief Обновить подписку у заданных клиентов на указанные данные
     * \param data Данные
     */
    virtual void	subscribeUpdate(const ClientIdSubsribeMap data, qint64 time) override;
    /*!
     * \brief Установить подписку у заданных клиентов только на указанные данные
     * \param data Данные
     */
    virtual void	subscribeSet(const ClientIdSubsribeMap data, qint64 time) override;
    /*!
     * \brief Удалить клиента из списка приоритетов для заданных данных
     * \param data Данные
     */
    virtual void	priorityRemove(const ClientIdDataIdMap data, qint64 time) override;
    /*!
     * \brief Активировать/Заглушить приоритет клиента
     * \param data Данные
     */
    virtual void	priorityMute(const ClientIdDataMuteMap data, qint64 time) override;
    /*!
     * \brief Обновить уровень приоритета клиента для указанных данных
     * \param data Данные
     */
    virtual void	priorityUpdate(const ClientIdDataUpdateMap data, qint64 time) override;
    /*!
     * \brief Установить приоритет для клиента, только на указанные данные
     * \param data Данные
     */
    virtual void	prioritySet(const ClientIdPriorityQueueMap data, qint64 time) override;
    /*!
     * \brief Синхронизировать время с сервером
     */
    virtual void	syncTime(qint64 time) override;

};

#endif // QJSONPARSER_H
