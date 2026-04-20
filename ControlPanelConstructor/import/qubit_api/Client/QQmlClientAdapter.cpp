#include "QQmlClientAdapter.h"
// -----------------------------------------------------------------------------
QQmlClientAdapter::QQmlClientAdapter(QAbstractClient *client, QObject *parent) : QObject(parent){
    m_Client = client;

    if(m_Client != nullptr) {
        connect (m_Client,&QAbstractClient::connectionStateChange, this, QQmlClientAdapter::connectionStateChange);
        connect (m_Client,&QAbstractClient::connectedChange, this, QQmlClientAdapter::connectedChange);
        connect (m_Client,&QAbstractClient::clientListChange, this, QQmlClientAdapter::clientListChange);
        connect (m_Client,&QAbstractClient::idChanged, this, QQmlClientAdapter::idChanged);
        connect (m_Client,&QAbstractClient::superviserModeChange, this, QQmlClientAdapter::superviserModeChange);
        connect (m_Client,&QAbstractClient::dataReceive, this, QQmlClientAdapter::dataReceive);
        connect (m_Client,&QAbstractClient::connectedToServer, this, QQmlClientAdapter::connectedToServer);
        connect (m_Client,&QAbstractClient::disconnectedFromServer, this, QQmlClientAdapter::disconnectedFromServer);
        connect (m_Client,&QAbstractClient::settingsChange, this, QQmlClientAdapter::settingsChange);
    }
}
// -----------------------------------------------------------------------------
QAbstractClient::ConnectionState QQmlClientAdapter::connectionState(){
    return m_Client->connectionState ();
}
// -----------------------------------------------------------------------------
bool QQmlClientAdapter::connected(){
    return m_Client->connected ();
}
// -----------------------------------------------------------------------------
QStringList QQmlClientAdapter::clientList(){
    return m_Client->clientList ();
}
// -----------------------------------------------------------------------------
QString QQmlClientAdapter::id(){
    return m_Client->id ();
}
// -----------------------------------------------------------------------------
bool QQmlClientAdapter::getSuperviserMode(){
    return m_Client->getSuperviserMode ();
}
// -----------------------------------------------------------------------------
QJsonObject QQmlClientAdapter::settings() const{
    return m_Client->settings();
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::setSettings(QJsonObject settings){
    QMetaObject::invokeMethod (m_Client, "setSettings", Q_ARG(QJsonObject ,settings));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::setSuperviserMode(bool data){
    QMetaObject::invokeMethod (m_Client, "setSuperviserMode", Q_ARG(bool ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::connectToServer(const QString id){
    QMetaObject::invokeMethod (m_Client, "connectToServer", Q_ARG(QString ,id));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::disconnectFromServer(){
    QMetaObject::invokeMethod (m_Client, "disconnectFromServer");
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::pushData(const QVariantHash data, bool force){
    QMetaObject::invokeMethod (m_Client, "pushData", Q_ARG(QVariantHash ,data), Q_ARG(bool ,force));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::pushData(const PushDataVector data){
    QMetaObject::invokeMethod (m_Client, "pushData", Q_ARG(PushDataVector ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::pushDataTimed(const QTimedDataMap data, bool force){
    QMetaObject::invokeMethod (m_Client, "pushDataTimed", Q_ARG(QTimedDataMap ,data), Q_ARG(bool ,force));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::subscribeUpdate(const SubscribeMap data){
    QMetaObject::invokeMethod (m_Client, "subscribeUpdate", Q_ARG(SubscribeMap ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::subscribeSet(const SubscribeMap data){
    QMetaObject::invokeMethod (m_Client, "subscribeSet", Q_ARG(SubscribeMap ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::subscribeSet(const QStringList data, const SubscribeType type){
    QMetaObject::invokeMethod (m_Client, "subscribeSet", Q_ARG(QStringList ,data), Q_ARG(SubscribeType ,type));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::subscribeRemove(const QStringList data){
    QMetaObject::invokeMethod (m_Client, "subscribeRemove", Q_ARG(QStringList ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::priorityRemove(const QStringList data){
    QMetaObject::invokeMethod (m_Client, "priorityRemove", Q_ARG(QStringList ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::priorityMute(const QStringList dataIds, bool data){
    QMetaObject::invokeMethod (m_Client, "priorityMute", Q_ARG(QStringList ,dataIds), Q_ARG(bool ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::priorityMute(const ClientIdDataMuteMap data){
    QMetaObject::invokeMethod (m_Client, "priorityMute", Q_ARG(ClientIdDataMuteMap ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::priorityUpdate(const ClientIdDataUpdateMap data){
    QMetaObject::invokeMethod (m_Client, "priorityUpdate", Q_ARG(ClientIdDataUpdateMap ,data));
}
// -----------------------------------------------------------------------------
void QQmlClientAdapter::prioritySet(const ClientIdDataUpdateMap data){
    QMetaObject::invokeMethod (m_Client, "prioritySet", Q_ARG(ClientIdDataUpdateMap ,data));

}
// -----------------------------------------------------------------------------

