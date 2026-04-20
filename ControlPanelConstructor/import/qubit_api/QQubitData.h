#ifndef QQUBITDATA_H
#define QQUBITDATA_H

#include <QVariant>
#include <QObject>
#include <QDebug>
#include <QElapsedTimer>
#include "Client/QDataTypes.h"
// -----------------------------------------------------------------------------
class QQubitData : public QObject {
	Q_OBJECT
protected:
    QInQubitData m_Data;    //!< Последнее состояние данных полученные от сервера
    QObject	*m_Storage;     //!< Ссылка на хранилище данных

public:
    explicit QQubitData(QObject *parent = nullptr): QObject(parent){}

    QQubitData(QInQubitData adata, QObject *parent = nullptr): QObject(parent){ setinputdata(adata);}
    virtual ~QQubitData();

    Q_PROPERTY(QString id READ id NOTIFY idChanged)                                 //!< ID данных
    QString     id()	const{return m_Data.id;}                                     //!< Получение ID данных
    Q_PROPERTY(QVariant data READ data WRITE setData NOTIFY dataChanged)            //!< Доступ к данным
    Q_PROPERTY(QVariant forcedata READ data WRITE setforcedata NOTIFY dataChanged)  //!< Доступ к данным с принудительной записью
    Q_PROPERTY(QString typeName READ typeName WRITE setTypeName NOTIFY typeNameChanged)
    QString   typeName() const{return m_Data.data.typeName();}    //!< Имя типа хранимых данных
    void      setTypeName(QString data) {setData(m_Data.data.convert(QVariant::nameToType(data.toLocal8Bit().data()))); qDebug()<<QT_MESSAGELOG_FUNC<<data<<m_Data.data;}

    QVariant    data() const{return m_Data.data;}                           //!< Получение данных от сервера
    Q_PROPERTY(QVariant valid READ valid NOTIFY validChanged)               //!< Валидность данных
    bool        valid()	const{return m_Data.data.isValid () ;}              //!< Валидность данных
    Q_PROPERTY(qint64 valuetime READ valuetime NOTIFY valuetimeChanged)     //!< (нс), Время изменения значения данных на сервер
    qint64     valuetime() const{return m_Data.updatetime;}                 //!< (нс), Время изменения значения данных на сервер
    Q_PROPERTY(qint64 updatetime READ updatetime NOTIFY updatetimeChanged)  //!< (нс), Время отправки данных на сервер клиентом
    qint64     updatetime() const{return m_Data.updatetime;}                //!< (нс), Время отправки данных на сервер клиентом
    Q_PROPERTY(qint64 datatime READ datatime NOTIFY datatimeChanged)        //!< (нс), Время формирования данных (пользовательское)
    qint64     datatime() const{return m_Data.datatime;}                    //!< (нс), Время формирования данных (пользовательское)
    Q_PROPERTY(QString producer READ producer NOTIFY producerChanged)       //!< Клиент установивших значение данных
    QString     producer() const{return m_Data.producer;}
    Q_PROPERTY(QStringList priority READ priority NOTIFY priorityChanged)   //!< Список активных клиентов на запись
    QStringList priority() const{return m_Data.priority;}

    void		setStorage(QObject *data);		//!< Установка объекта хранилища данных
    /*!
     * \brief Метод для установки данных полученных от сервера. Генерируется сигнал dataChanged.
     * \param data данные
     * \return Возвращает false если не совпали id QubitData.
     */
    bool setinputdata(QInQubitData data);
    /*!
     * \brief Установка ID данных
     * \param id данных
     */
    void setId(const QString id);

public slots:
    /*!
     * \brief Установка значения данных. При вызове отправляет данные на сервер, не обновляя данные объекта.
	 * \param data данные
	 */
    void setData(QVariant data);
	/*!
     * \brief Установка значения данных с принудительной записью. При вызове отправляет данные на сервер, не обновляя данные объекта.
	 * \param data данные
	 */
    void setforcedata(QVariant data);
	/*!
     * \brief  Установить подписку на эти данные
	 */
    void subscribe(SubscribeType type = SubscribeDefault);
	/*!
     * \brief Отписаться от получения данных
	 */
    void unsubscribe();
    /*!
     * \brief Запретить запись данных на сервере
     */
    void mute();
    /*!
     * \brief Разрешить запись данных на сервере
     */
    void unmute();

signals:
    void idChanged(QString id);                     //!< Сигнал об изменении ID данных
    void dataChanged(QVariant data);                //!< Сигнал об изменении данных на сервере
    void dataChanged(QString id, QVariant data);    //!< Сигнал об изменении данных на сервере
    void validChanged(bool valid);                  //!< Сигнал об изменение валидности данных
    void valuetimeChanged(qint64);                  //!< Сигнал об изменении времени обновления данных
    void updatetimeChanged(qint64);                 //!< Сигнал об изменении времени обновления данных
    void datatimeChanged(qint64);                   //!< Сигнал об изменении времени обновления данных
    void priorityChanged(QStringList);              //!< Сигнал об изменении списока активных клиентов на запись
    void producerChanged(QString);                  //!< Сигнал об изменении клиент установившего значение данных
    void typeNameChanged(QString);
};


#endif // QQUBITDATA_H
