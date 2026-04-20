#include "QAbstractClient.h"
#include "QTCPClient.h"
#include "Parser/QJsonParser.h"
#include <QTime>
#include <QTimer>
#include "QAbstractClient.h"
#include "QServerTime.h"
// -----------------------------------------------------------------------------
QAbstractClient::QAbstractClient(QObject *parent)
    : QObject(parent)
	{
    QServerTime::time();
	fClientThread.start ();
    m_SyncResult.reserve(c_SynchronizeTimes);
    if(!QMetaType::isRegistered (QMetaType::type ("ConnectionState"))) {
        qRegisterMetaType<ConnectionState>("ConnectionState");
    }
    if(!QMetaType::isRegistered (QMetaType::type ("QVector<QInQubitData>"))) {
        qRegisterMetaType<QVector<QInQubitData> >("QVector<QInQubitData>");
    }
    if(!QMetaType::isRegistered (QMetaType::type ("SubscribeType"))) {
        qRegisterMetaType<SubscribeType>("SubscribeType");
    }
    moveToThread (&fClientThread);
    QMetaObject::invokeMethod (this, "fInitClient");
}
// -----------------------------------------------------------------------------
QAbstractClient::QAbstractClient(QJsonObject data) : QAbstractClient() {
    setSettings(data);
}
// -----------------------------------------------------------------------------
QAbstractClient::~QAbstractClient(){
	fClientThread.quit ();
}
// -----------------------------------------------------------------------------
qint64 QAbstractClient::time(qint64 offset) const {
    return QServerTime::time() - offset;
}
// -----------------------------------------------------------------------------
qint64 QAbstractClient::timeMS(qint64 offset) const {
    return (QServerTime::time() - offset) / 1000000.;
}
// -----------------------------------------------------------------------------
void QAbstractClient::fSetConnectionState(ConnectionState state){
    if(state != m_ConnectionState) {
        bool lconn = connected ();
        m_ConnectionState = state;
        if(lconn != connected ())
            connectedChange(connected ());
        connectionStateChange (m_ConnectionState);
        if(m_ConnectionState == Connected) {
            if(!m_SubscribeMap.isEmpty ())
                subscribeSet (m_SubscribeMap);
        }
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::fSetClientsList(const QStringList avalue) {
    if(m_ClientsList != avalue) {
        m_ClientsList = avalue;
        emit	clientListChange (m_ClientsList);
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::fSendServerAccept () {
    if(m_Parser != nullptr)
        m_Parser->setClientID(m_DesiredClientID, fSuperviserMode, QServerTime::time ());
    fSetConnectionState(WaitingForServerAcept);
}
// -----------------------------------------------------------------------------
void QAbstractClient::fSetDisconnectState () {
    fSetConnectionState(Disconnected);
    emit disconnectedFromServer(id());
	m_ClientsList.clear();
	emit	clientListChange (m_ClientsList);
}
// -----------------------------------------------------------------------------
void QAbstractClient::setSuperviserMode(bool data){
    if((connectionState () == Disconnected || connectionState () == WaitingForDisconnect) && fSuperviserMode != data){
        fSuperviserMode = data;
        superviserModeChange(fSuperviserMode);
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::setSettings(QJsonObject settings_) {
    if (fGetSettings() == settings_)
        return;
    m_settings_lock.lockForWrite();
    fSetSettings(settings_);
    m_settings_lock.unlock();
    emit settingsChange(settings());

}
// -----------------------------------------------------------------------------
QAbstractParser*	QAbstractClient::fCreateJsonParser(){	//!< Создать разборщик протокола json
	QAbstractParser* Result = new QJsonParser();
	if(Result != nullptr) {
        connect (Result, &QAbstractParser::onClientsList, this, QAbstractClient::fSetClientsList);
        connect (Result, &QAbstractParser::onSyncTime, this, QAbstractClient::fPushSyncData);
        connect (Result, &QAbstractParser::onDataPacked, this, QAbstractClient::fSendData);
        connect (Result, &QAbstractParser::onAcceptConnection, this, QAbstractClient::fSetServerAccepted);
        connect (Result, &QAbstractParser::onDataReceive, this, QAbstractClient::dataReceive);
	}
	return	Result;
}
// -----------------------------------------------------------------------------
QThread&  QAbstractClient::fGetThread(){					//!< Получить указатель на доступный поток
	return	fClientThread;
}
// -----------------------------------------------------------------------------
void QAbstractClient::fPushSyncData(QSyncTimeData data){
    if(--m_SynchronizeTimes != 0) {
        m_SyncResult.push_back(data);
        QTimer::singleShot(c_TimeSynchronizePeriod, Qt::PreciseTimer,[=](){m_Parser->syncTime (QServerTime::clienttime ());});
    } else {
        if(!m_SyncResult.isEmpty ()) {
            qInfo()<<"Sync result: "<<m_SyncResult.size();
            QSyncTimeData	lmintime;
            qint64	lmindt = 0;
            while(!m_SyncResult.isEmpty ()){
                QSyncTimeData item = m_SyncResult.takeLast ();
                qint64	ldclient = item.client_readtime-item.client_sendtime;
                qint64	ldserver = item.server_sendtime-item.server_readtime;
                qint64	ldtran	 = (ldclient - ldserver) / 2;
                if(lmindt > ldtran || lmindt == 0) {
                    lmintime = item;
                    lmindt = ldtran;
                }
            }
            QServerTime::setTimeShift (lmintime.server_readtime - (lmintime.client_sendtime + lmindt));
            qInfo()<<"Accuracy:"<<lmindt / 1000000.<<"ms. Server time shift:"<<QServerTime::shiftTime () / 1000000000.<<"secs ("<<QTime::fromMSecsSinceStartOfDay(QServerTime::shiftTime () / 1000000.).toString("h:mm:ss.zzz") <<").";
            if(connectionState () == TimeSynchonization){
                fSetConnectionState(Connected);
                emit connectedToServer (m_ClientID);
            }
        }
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::fStartSyncTime(){
    m_SynchronizeTimes = c_SynchronizeTimes;
    m_SyncResult.clear();
    if(m_Parser != nullptr)
        m_Parser->syncTime(QServerTime::clienttime ());
}
// -----------------------------------------------------------------------------
void QAbstractClient::fSetServerAccepted(const QString data) {
    if(m_ClientID != data) {
        m_ClientID = data;
        idChanged (m_ClientID);
    }
    if(connectionState () == WaitingForServerAcept){
        fSetConnectionState(TimeSynchonization);
        fStartSyncTime ();
	}
}
// -----------------------------------------------------------------------------
QAbstractClient* QAbstractClient::createClient(const QJsonObject &asetting){
    QAbstractClient* Result = nullptr;
	if(!asetting.isEmpty()) {
        QString ltype = asetting.keys ().first ();
		if(ltype == "tcp") {
            Result = new QTCPClient(asetting[ltype].toObject());
		} else if(ltype == "qlocal") {
	//		Result = new QTCP_Client();
		} else {
			qCritical()<< "Unknown client type: "<< ltype << " in "<<asetting;
		}
    }
	return Result;
}
// -----------------------------------------------------------------------------
void QAbstractClient::fInitClient() {
    m_Parser = fCreateJsonParser();
}
// -----------------------------------------------------------------------------
void QAbstractClient::connectToServer(const QString id) {
    m_DesiredClientID = id;
    fSetConnectionState(WaitingForServerConnection);
    fConnectToServer ();
}
// -----------------------------------------------------------------------------
void QAbstractClient::disconnectFromServer() {
    fSetConnectionState(WaitingForDisconnect);
    fDisconnectFromServer ();
}
// -----------------------------------------------------------------------------
void QAbstractClient::pushData(const QVariantHash data, bool force) {
    if(m_Parser != nullptr){
        PushDataVector ldata;
        for(auto item = data.begin (), lend = data.end (); item != lend; item ++)
            ldata<<QPushQubitData{item.key (), item.value (), id (), QServerTime::time (), force};
        m_Parser->pushData (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::pushData(const PushDataVector data) {
    if(m_Parser != nullptr){
        m_Parser->pushData (data, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::pushDataTimed(const QHash<QString , QPair<QVariant, qint64> > data, bool force) {
    if(m_Parser != nullptr){
        PushDataVector ldata;
        for(auto item = data.begin (), lend = data.end (); item != lend; item ++)
            ldata<<QPushQubitData{item.key (), item.value ().first, id (), item.value ().second, force};
        m_Parser->pushData (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::subscribeUpdate(const SubscribeMap data) {
    if(m_Parser != nullptr){
        ClientIdSubsribeMap ldata;
        for(auto item = data.begin (), lend = data.end (); item != lend; item++)
            m_SubscribeMap[item.key ()] = item.value ();
        ldata[id ()] = data;
        m_Parser->subscribeUpdate (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::subscribeSet(const SubscribeMap data) {
    if(m_Parser != nullptr){
        ClientIdSubsribeMap ldata;
        m_SubscribeMap = data;
        ldata[id ()] = data;
        m_Parser->subscribeSet (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::subscribeSet(const QStringList data, const SubscribeType type) {
    if(m_Parser != nullptr){
        ClientIdSubsribeMap ldata;
        SubscribeMap subscribeData;
        for(auto dataId : data)
            subscribeData[dataId] = type;
        m_SubscribeMap = subscribeData;
        ldata[id ()] = subscribeData;
        m_Parser->subscribeSet (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::subscribeRemove(const QStringList data) {
    if(m_Parser != nullptr){
        ClientIdSubsribeMap ldata;
        SubscribeMap subscribeData;
        for(auto dataId : data) {
            subscribeData[dataId] = SubscribeOff;
            m_SubscribeMap.remove (dataId);
        }
        ldata[id ()] = subscribeData;
        m_Parser->subscribeUpdate (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::priorityRemove(const QStringList data) {
    if(m_Parser != nullptr){
        ClientIdDataIdMap ldata;
        for(auto item : data)
            ldata.insert (id(), item);
        m_Parser->priorityRemove (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::priorityMute(const QStringList dataIds, bool data) {
    if(m_Parser != nullptr){
        QHash<QString, bool> lhash;
        for(auto i : dataIds)
            lhash[i] = data;
        ClientIdDataMuteMap ldata;
        ldata[id ()] = lhash;
        m_Parser->priorityMute (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::priorityMute(const QHash<QString, bool> data) {
    if(m_Parser != nullptr){
        ClientIdDataMuteMap ldata;
        ldata[id ()] = data;
        m_Parser->priorityMute (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::priorityUpdate(const QHash<QString, PriorityLevel> data) {
    if(m_Parser != nullptr){
        ClientIdDataUpdateMap ldata;
        ldata[id ()] = data;
        m_Parser->priorityUpdate (ldata, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
void QAbstractClient::prioritySet(const QHash<QString, PriorityLevel> data) {
    if(m_Parser != nullptr){
        PriorityQueue ldata;
        for(auto item = data.begin (), lend = data.end (); item != lend; item ++)
            ldata[item.key ()] = qMakePair(item.value (), false);
        m_Parser->prioritySet ({{id(), ldata}}, QServerTime::time ());
    }
}
// -----------------------------------------------------------------------------
