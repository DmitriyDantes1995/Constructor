#include "QTCPClient.h"
#include <QDateTime>
#include "QServerTime.h"
// -----------------------------------------------------------------------------
QTCPClient::QTCPClient(QObject *parent) :
    QAbstractClient(parent),
    fServerAddress("0.0.0.0"),
    fServerPort(32000),
    fSocket(nullptr)
{
    finstream.setVersion (QDataStream::Qt_5_11);
}
// -----------------------------------------------------------------------------
QTCPClient::QTCPClient(QJsonObject data) : QTCPClient(){
    setSettings(data);
}
// -----------------------------------------------------------------------------
QTCPClient::~QTCPClient() {

}
// -----------------------------------------------------------------------------
QHostAddress QTCPClient::serverAddress() const {
    return fServerAddress;
}
// -----------------------------------------------------------------------------
void QTCPClient::setServerAddress(const QHostAddress &value) {
    fServerAddress = value;
}
// -----------------------------------------------------------------------------
quint16 QTCPClient::serverPort() const {
    return fServerPort;
}
// -----------------------------------------------------------------------------
void QTCPClient::setServerPort(const quint16 &value){
    fServerPort = value;
}
// -----------------------------------------------------------------------------
QJsonObject QTCPClient::fGetSettings() const {
    QJsonObject Result;
    Result["ip"] = fServerAddress.toString();
    Result["port"] = fServerPort;
    return Result;
}
// -----------------------------------------------------------------------------
void QTCPClient::fSetSettings(const QJsonObject data) {
    qInfo()<<"Initialize TCP client: "<< data;
    // Разбор IP сети
    QJsonValue lval = data.value ("ip");
    if(lval.type() == QJsonValue::String)
        fServerAddress.setAddress (lval.toString ());
    // Разбор Порта сети
    lval = data.value ("port");
    if(lval.type() != QJsonValue::Undefined){
        fServerPort = lval.toInt (32000);
    }
}
// -----------------------------------------------------------------------------
void QTCPClient::fConnectToServer(){
    if(fSocket != nullptr) {
        fSocket->disconnectFromHost ();
        if (fSocket->state() != QAbstractSocket::UnconnectedState)
            if(!fSocket->waitForDisconnected(1000))
                fSocket->abort ();
    } else {
        fSocket = new QTcpSocket(this);
        finstream.setDevice (fSocket);
        foutstream.setDevice (fSocket);
        connect(fSocket, QOverload<QAbstractSocket::SocketError>::of(&QAbstractSocket::errorOccurred),
              [=](QAbstractSocket::SocketError socketError){
                qCritical()<<socketError;
                fSetDisconnectState();
            });
        connect (fSocket, &QIODevice::readyRead, this, &QTCPClient::fReadyRead);
        connect (fSocket, &QTcpSocket::connected, this, &QTCPClient::fSendServerAccept);
        connect (fSocket, &QTcpSocket::disconnected, this, &QTCPClient::fSetDisconnectState);
    }
    if(fSocket != nullptr) {
        fSocket->connectToHost (fServerAddress, fServerPort);
    }
}
// -----------------------------------------------------------------------------
void QTCPClient::fDisconnectFromServer(){
    fSocket->disconnectFromHost ();
}
// -----------------------------------------------------------------------------
void QTCPClient::fSendData(const QByteArray adata){	//!< Отправка данных клиенту
	if(fSocket != nullptr && fSocket->state () == QAbstractSocket::ConnectedState){
		foutstream<<adata;
	}
}
// -----------------------------------------------------------------------------
bool QTCPClient::connected (){
	if(fSocket != nullptr) {
        return	fSocket->state () == QAbstractSocket::ConnectedState && QAbstractClient::connected();
	}
	return	false;
}
// -----------------------------------------------------------------------------
void QTCPClient::fReadyRead() {
    qint64 ltime = QServerTime::clienttime ();
	QByteArray larr;
	bool lreadflag = true;
	while (lreadflag) {
		finstream.startTransaction ();
		finstream>>larr;
		lreadflag = finstream.commitTransaction ();
        if(lreadflag && m_Parser != nullptr) {
            m_Parser->parseData (larr, ltime);
		}
	}
}
