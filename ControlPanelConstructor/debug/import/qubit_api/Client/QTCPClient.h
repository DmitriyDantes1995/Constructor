#ifndef QTCPCLIENT_H
#define QTCPCLIENT_H

#include <QObject>
#include "QAbstractClient.h"
#include <QDataStream>

#include <QtNetwork/QHostAddress>
#include <QtNetwork/QTcpSocket>
/*!
 * \brief Класс TCP клиента
 */
class QTCPClient : public QAbstractClient
{
	Q_OBJECT
private:
	QHostAddress	fServerAddress;	//!< IP адерс сервера по умолчанию: 127.0.0.1
	quint16			fServerPort;	//!< Порт сервера по умолчанию: 32000
	/*!
	 * \brief TCP сокет для работы с сервером
	 */
    QTcpSocket	*fSocket = nullptr;
	QDataStream	finstream;	//!< DataStream для работы с сокетом
	QDataStream	foutstream;	//!< DataStream для работы с сокетом

public:
    explicit QTCPClient(QObject *parent = nullptr);
    QTCPClient(QJsonObject data);
    virtual ~QTCPClient();

    virtual bool connected() override; //!< Состояние подключения к серверу

    QHostAddress serverAddress() const;
    void setServerAddress(const QHostAddress &value);

    quint16 serverPort() const;
    void setServerPort(const quint16 &value);

protected slots:
    /*!
     * \brief Метод в котором содержица специализированное для транспорта подключение к серверу
     * \param aclid
     */
    virtual void    fConnectToServer() override;
    /*!
     * \brief Отключение клиента от сервера RSB
     */
    virtual void    fDisconnectFromServer() override;

    /*!
	 * \brief Слот для получения сигнала о получении данных по TCP
	 * \details Соединен с readyRead QTCPSocket. Сигнализирует о получении TCP пакета и читает и отправляет данные разборщику.
	 */
	virtual void	fReadyRead();

    /*!
     * \brief fSendData Отправка данных серверу
     * \param adata
     */
    virtual void fSendData(const QByteArray adata) override;

    virtual QJsonObject fGetSettings() const override;
    virtual void fSetSettings(const QJsonObject) override;
public slots:
};

#endif // QTCPCLIENT_H
