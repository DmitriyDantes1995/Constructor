#include "QQubitDataStorage.h"
// тест обновления проекта и подмодуля

QQubitDataStorage::QQubitDataStorage(QObject *parent): QObject(parent)
  ,m_Client(nullptr)
	{
}
// -----------------------------------------------------------------------------
QQubitDataStorage::~QQubitDataStorage(){
    for (auto item : m_Data)
		delete item;
    m_Data.clear();
    emit qDataCountChanged(qDataCount());

}
// -----------------------------------------------------------------------------
QQubitData*		QQubitDataStorage::fCreateDataObject(){ //!< Фабричный метод для объектов данных
    return new QQubitData();
}
// -----------------------------------------------------------------------------
QStringList QQubitDataStorage::keys() const {
    return m_Data.keys ();
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::setQubitData(const QVector<QInQubitData> data){
	emit	beginReceivePacket();
    for(auto item : data)
        getData(item.id, SubscribeOff)->setinputdata (item);
	emit	endReceivePacket();
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::setDataOnConnect(QString ){
    if(m_Client != nullptr) {
        m_Client->pushData (m_DataOnConnect.values ().toVector ());
        m_DataOnConnect.clear ();
    }
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::setClient(QAbstractClient* client){		//!< Установка клиента
    if(client	!= m_Client) {
        foreach (auto item, m_Connection)
            QObject::disconnect(item);
        m_Connection.clear();
        m_Client = client;
        if(m_Client != nullptr) {
            fSetClientConnections (client);
            m_Client->subscribeUpdate (m_SubscribeOnConnect);
            m_SubscribeOnConnect.clear ();
        }
	}
}
// -----------------------------------------------------------------------------
QAbstractClient* QQubitDataStorage::getClient(){		//!< Получение клиента
    return m_Client;
}
// -----------------------------------------------------------------------------
void	QQubitDataStorage::fSetClientConnections(QAbstractClient * ){				//!<
    m_Connection<<QObject::connect(m_Client, &QAbstractClient::connectedToServer,		this, &QQubitDataStorage::setDataOnConnect);
    m_Connection<<QObject::connect(m_Client, &QAbstractClient::dataReceive,	this, &QQubitDataStorage::setQubitData);
}
// -----------------------------------------------------------------------------
QQubitData *QQubitDataStorage::getData(QString id, SubscribeType subscribe) {
    if(!m_Data.contains (id)) {
        QQubitData* lqubitdata = fCreateDataObject();
        lqubitdata->setId (id);
        lqubitdata->setStorage(this);
        m_Data[id] = lqubitdata;
        emit qDataCountChanged(qDataCount());
        emit onKeysChanged(keys ());
        if(subscribe != SubscribeOff) {
            if(m_Client != nullptr/*  && m_Client->getconnected ()*/)
                QMetaObject::invokeMethod(m_Client,"subscribeUpdate", Q_ARG(SubscribeMap, SubscribeMap({{id,subscribe}})));
            else
                m_SubscribeOnConnect[id] = subscribe;
		}
        return lqubitdata;
    } else
        return	m_Data[id];
}
// -----------------------------------------------------------------------------
quint32 QQubitDataStorage::qDataCount() const{
    return m_Data.size();
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::pushData(QVariantHash data, bool force){
    if(m_Client != nullptr && m_Client->connected ())
        QMetaObject::invokeMethod (m_Client,"pushData", Q_ARG(const QVariantHash , data),Q_ARG(bool , force));
    else {
        for(auto item = data.begin(), lend = data.end (); item != lend; item++)
            m_DataOnConnect[item.key ()] = QPushQubitData{.id = item.key (), .data = item.value (), .producer = QString(), .force = force};
    }
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::pushData(QVariantMap data, bool force){
    QVariantHash lmap;
    for(auto it = data.begin(), it_end = data.end(); it != it_end; it++)
        lmap.insert(it.key(),it.value());
    pushData(lmap, force);
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::pushData(QString id, QVariant data, bool force){
    if(m_Client != nullptr && m_Client->connected ())
        QMetaObject::invokeMethod (m_Client,"pushData", Q_ARG(const QVariantHash , QVariantHash({{id,data}})),Q_ARG(bool , force));
    else
        m_DataOnConnect[id] = QPushQubitData{.id = id, .data = data, .producer = QString(), .force = force};
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::pushData(QQubitData* qdata, QVariant data, bool force){
    if(qdata != nullptr) {
        if(m_Client != nullptr && m_Client->connected ())
            QMetaObject::invokeMethod (m_Client,"pushData", Q_ARG(const QVariantHash , QVariantHash({{qdata->id (),data}})),Q_ARG(bool , force));
        else
            m_DataOnConnect[qdata->id ()] = QPushQubitData{.id = qdata->id (), .data = data, .producer = QString(), .force = force};
    }
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::subscribeUpdate(QStringList data, SubscribeType subscribe) {
     if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "subscribeUpdate", Q_ARG(QStringList ,data),Q_ARG(SubscribeType ,subscribe));
     else
         for(auto i : data)
         m_SubscribeOnConnect[i] = subscribe;

}
// -----------------------------------------------------------------------------
void QQubitDataStorage::subscribeUpdate(SubscribeMap data) {
     if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "subscribeUpdate", Q_ARG(SubscribeMap ,data));
     else
         m_SubscribeOnConnect.insert (data);
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::subscribeSet(SubscribeMap data) {
     if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "subscribeSet", Q_ARG(SubscribeMap ,data));
    else
        m_SubscribeOnConnect = data;
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::subscribeRemove(QStringList data) {
    if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "subscribeRemove", Q_ARG(QStringList ,data));
    else {
        for(auto item : data)
            m_SubscribeOnConnect[item] = SubscribeOff;
    }
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::mute(QStringList datalist_) {
    if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "priorityMute", Q_ARG(QStringList ,datalist_), Q_ARG(bool ,true));
}
// -----------------------------------------------------------------------------
void QQubitDataStorage::unmute(QStringList datalist_) {
    if(m_Client != nullptr)
        QMetaObject::invokeMethod (m_Client, "priorityMute", Q_ARG(QStringList ,datalist_), Q_ARG(bool ,false));
}
