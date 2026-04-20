#include "QJsonParser.h"
#include <QJsonObject>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonValue>
#include <QDebug>
#include <QHash>
#include <QVariant>
#include <QDataStream>
#include "Client/QAbstractClient.h"
#include "QServerTime.h"
// -----------------------------------------------------------------------------
QJsonParser::QJsonParser(QObject *parent) : QAbstractParser(parent)
{

}

// -----------------------------------------------------------------------------
QVariant	QJsonParser::fGetFieldFromJson(const QString& afield, const QJsonObject& adata){
	if(!adata.isEmpty ()){
		if(adata.contains (afield)) {
			return adata.value (afield).toVariant ();
		} else
			qWarning()<<"Client's data have not:"<<afield<<"(data:"<<adata<<")";
	} else {
		qWarning()<<QT_MESSAGELOG_FUNC<<"Json data empty";
	}
	return QVariant();
}// -----------------------------------------------------------------------------
void QJsonParser::parseData(const QByteArray &adata, qint64 datatime_) {
	QJsonParseError lerror;
	QJsonDocument ldoc = QJsonDocument::fromJson (adata, &lerror);
	if(lerror.error == QJsonParseError::NoError) {
		QJsonObject lobj = ldoc.object ();
		QString lcommand = fGetFieldFromJson("command", lobj).toString ();
		// --- Подтверждение подключения
		if(lcommand == "accept") {
			QString lclientid = fGetFieldFromJson("data", lobj).toString ();
			if(!lclientid.isEmpty ()) {
				emit onAcceptConnection (lclientid);
			} else
				qWarning()<<"Client's client id empty."<<lobj;
		} else
		// --- Записать данные
		if(lcommand == "datachanged") {
			if(lobj.contains ("data")) {
				QJsonArray larr = lobj.value ("data").toArray ();
                QVector<QInQubitData> lBuff;
				QJsonObject lobj;
				QByteArray	ldatabuffer;
				foreach (QJsonValue item, larr) {
					if(item.isObject ()) {
                        QDataStream ldatastream(&ldatabuffer, QIODevice::ReadWrite);
                        lobj = item.toObject ();
                        QInQubitData lqdata;
                        lqdata.id = lobj.value ("id").toString ();
                        lqdata.producer = lobj.value ("producer").toString ();
                        lqdata.priority = lobj.value ("priority").toVariant ().toStringList ();
                        lqdata.updatetime = lobj.value("updatetime").toDouble();
                        lqdata.datatime =  lobj.value("datatime").toDouble();
                        lqdata.valuetime = lobj.value("valuetime").toDouble();
                        lqdata.subscribe = lobj.value ("subscribe").toVariant ().toStringList ();
						ldatabuffer = QByteArray::fromBase64 (lobj.value ("data").toVariant ().toByteArray ());
                        ldatastream>>lqdata.data;
                        lBuff<<lqdata;
					}
				}
				emit	onDataReceive(lBuff);
			}
		} else
		// --- Получение списка клиентов
			if(lcommand == "clients") {
			QStringList lclientdata = fGetFieldFromJson("data", lobj).toStringList ();
			if(!lclientdata.isEmpty ()) {
				emit onClientsList (lclientdata);
			}
		} else
		// --- Синхронизация времени клиента
			if(lcommand == "synctimeask") {
				if(lobj.contains ("data")) {
					QJsonObject ldataobj = lobj["data"].toObject();
					QSyncTimeData	ltimedata;
					ltimedata.client_sendtime = fGetFieldFromJson("clienttime", ldataobj).toLongLong();
					ltimedata.server_readtime = fGetFieldFromJson("readtime", ldataobj).toLongLong();
					ltimedata.server_sendtime = fGetFieldFromJson("sendtime", ldataobj).toLongLong();
					ltimedata.client_readtime =	datatime_;
                    emit onSyncTime(ltimedata);
				}
		} else
	// --- Не распознанная команда
		{
			qWarning()<<"Client's data have unknown command :"<<lcommand;
		}
	} else 	{
		qWarning()<<"Can not parse client's json data "<<lerror.errorString ();
		qWarning()<<"Data:"<<adata;
	}
}
/*
// -----------------------------------------------------------------------------
void QJsonParser::AddSubscribe(const QStringList& adatalist, const QString& aclid) {
	QJsonObject lroot;
	lroot["command"] = "subscribe";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	lroot["mode"] = "add";
	QJsonArray	larr;
	foreach (QString item, adatalist)
		larr.append (item);
	lroot["data"] = larr;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::RemoveSubscribe(const QStringList& adatalist, const QString& aclid) {
	QJsonObject lroot;
	lroot["command"] = "subscribe";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	lroot["mode"] = "remove";
	QJsonArray	larr;
	foreach (QString item, adatalist)
		larr.append (item);
	lroot["data"] = larr;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::SetSubscribe(const QStringList& adatalist, const QString& aclid) {
	QJsonObject lroot;
	lroot["command"] = "subscribe";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	lroot["mode"] = "set";
	QJsonArray	larr;
	foreach (QString item, adatalist)
		larr.append (item);
	lroot["data"] = larr;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::PushData(const QHash<QString , QVariant>& avalue, const QString& aclid, const qint64 updatetime_) {
	QJsonObject lroot;
	lroot["command"] = "push";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	QJsonArray	ldata_array;
	lroot["updatetime"] = updatetime_;
	QHashIterator<QString, QVariant> item(avalue);
	QByteArray	ldatabuffer;
	QDataStream ldatastream(&ldatabuffer, QIODevice::ReadWrite);
	while (item.hasNext()) {
		item.next();
		QJsonObject ldata;
		ldata["id"] = item.key();
		ldatastream<<item.value();
		ldata["data"] = QString(ldatabuffer.toBase64());
		ldata_array.append(ldata);
		ldatabuffer.clear();
	}
	lroot["data"] = ldata_array;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::PushDataTimed(const QHash<QString , QPair<QVariant, qint64> >& avalue, const QString& aclid, const qint64 updatetime_) {
	QJsonObject lroot;
	lroot["command"] = "push";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	QJsonArray	ldata_array;
	lroot["updatetime"] = updatetime_;
	QHashIterator<QString, QPair<QVariant, qint64>> item(avalue);
	QByteArray	ldatabuffer;
	QDataStream ldatastream(&ldatabuffer, QIODevice::ReadWrite);
	while (item.hasNext()) {
		item.next();
		QJsonObject ldata;
		ldata["id"] = item.key();
		ldatastream<<item.value().first;
		ldata["data"] = QString(ldatabuffer.toBase64());
		ldata["datatime"] = item.value().second;
		ldata_array.append(ldata);
		ldatabuffer.clear();
	}
	lroot["data"] = ldata_array;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));}
// -----------------------------------------------------------------------------
void QJsonParser::ForcePushData(const QHash<QString , QVariant>& avalue, const QString& aclid, const qint64 updatetime_) {
	QJsonObject lroot;
	lroot["command"] = "push";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	QJsonArray	ldata_array;
	lroot["updatetime"] = updatetime_;
	QHashIterator<QString, QVariant> item(avalue);
	QByteArray	ldatabuffer;
	QDataStream ldatastream(&ldatabuffer, QIODevice::ReadWrite);
	while (item.hasNext()) {
		item.next();
		QJsonObject ldata;
		ldata["id"] = item.key();
		ldatastream<<item.value();
		ldata["data"] = QString(ldatabuffer.toBase64());
		ldata["force"] = true;
		ldata_array.append(ldata);
		ldatabuffer.clear();
	}
	lroot["data"] = ldata_array;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::ForcePushDataTimed(const QHash<QString , QPair<QVariant, qint64> >& avalue, const QString& aclid, const qint64 updatetime_) {
	QJsonObject lroot;
	lroot["command"] = "push";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	QJsonArray	ldata_array;
	lroot["updatetime"] = updatetime_;
	QHashIterator<QString, QPair<QVariant, qint64>> item(avalue);
	QByteArray	ldatabuffer;
	QDataStream ldatastream(&ldatabuffer, QIODevice::ReadWrite);
	while (item.hasNext()) {
		item.next();
		QJsonObject ldata;
		ldata["id"] = item.key();
		ldata["datatime"] = item.value().second;
		ldatastream<<item.value().first;
		ldata["data"] = QString(ldatabuffer.toBase64());
		ldata["force"] = true;
		ldata_array.append(ldata);
		ldatabuffer.clear();
	}
	lroot["data"] = ldata_array;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::AddExclusiveMode(const QStringList& avalue, const QString& aclid) {
	QJsonObject lroot;
	lroot["command"] = "exclusive";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	lroot["mode"] = "add";
	QJsonArray	larr;
	foreach (QString item, avalue)
		larr.append (item);
	lroot["data"] = larr;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::RemoveExclusiveMode(const QStringList& avalue, const QString& aclid) {
	QJsonObject lroot;
	lroot["command"] = "exclusive";
	if(!aclid.isEmpty())
		lroot["clid"] = aclid;
	lroot["mode"] = "remove";
	QJsonArray	larr;
	foreach (QString item, avalue)
		larr.append (item);
	lroot["data"] = larr;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}*/
// -----------------------------------------------------------------------------
void QJsonParser::prioritySet(const ClientIdPriorityQueueMap data, qint64 time) {
	QJsonObject lroot;
    lroot["command"] = "priority";
    lroot["updatetime"] = time;
    QJsonObject lset;
    for(auto clid = data.begin (); clid != data.end (); clid++) {        
        QJsonObject ldata;
        for(auto did = clid.value ().begin (); did != clid.value ().end (); did++) {
            ldata[did.key ()] = QJsonObject::fromVariantMap ({{"priority", did.value ().first},{"mute", did.value ().second}});
        }
        lset[clid.key ()] = ldata;
    }
    lroot["data"] = QJsonObject{{"set",lset}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::priorityRemove(const ClientIdDataIdMap data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "priority";
    lroot["updatetime"] = time;
    QJsonObject ldata_type;

    for(auto clid : data.uniqueKeys ())
        ldata_type[clid] = QJsonArray::fromStringList (data.values (clid));
    lroot["data"] = QJsonObject{{"remove",ldata_type}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::priorityMute(const ClientIdDataMuteMap data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "priority";
    lroot["updatetime"] = time;
    QJsonObject ldata_type;
    for(auto clid = data.begin (); clid != data.end (); clid++) {
        QJsonObject ldata;
        for(auto did = clid.value ().begin (); did != clid.value ().end (); did++) {
            ldata[did.key ()] = did.value ();
        }
        ldata_type[clid.key ()] = ldata;
    }
    lroot["data"] = QJsonObject{{"mute",ldata_type}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::priorityUpdate(const ClientIdDataUpdateMap data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "priority";
    lroot["updatetime"] = time;
    QJsonObject ldata_type;
    for(auto clid = data.begin (); clid != data.end (); clid++) {
        QJsonObject ldata;
        for(auto did = clid.value ().begin (); did != clid.value ().end (); did++) {
            ldata[did.key ()] = qint64(did.value ());
        }
        ldata_type[clid.key ()] = ldata;
    }
    lroot["data"] = QJsonObject{{"update",ldata_type}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::syncTime(qint64 time) {
	QJsonObject lroot;
	lroot["command"] = "synctime";
    lroot["updatetime"] = time;
    lroot["data"] = time;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::setClientID(const QString& aclid, bool supervisormode, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "id";
    lroot["updatetime"] = time;
    lroot["data"] = aclid;
    lroot["super"] = supervisormode;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::subscribeUpdate(const ClientIdSubsribeMap data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "subscribe";
    lroot["updatetime"] = time;
    QJsonObject ldata_type;
    for(auto clid = data.begin (); clid != data.end (); clid++) {
        QJsonObject ldata;
        for(auto did = clid.value ().begin (); did != clid.value ().end (); did++) {
            ldata[did.key ()] = qint64(did.value ());
        }
        ldata_type[clid.key ()] = ldata;
    }
    lroot["data"] = QJsonObject{{"update",ldata_type}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::subscribeSet(const ClientIdSubsribeMap data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "subscribe";
    lroot["updatetime"] = time;
    QJsonObject ldata_type;
    for(auto clid = data.begin (); clid != data.end (); clid++) {
        QJsonObject ldata;
        for(auto did = clid.value ().begin (); did != clid.value ().end (); did++) {
            ldata[did.key ()] = qint64(did.value ());
        }
        ldata_type[clid.key ()] = ldata;
    }
    lroot["data"] = QJsonObject{{"set",ldata_type}};
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
// -----------------------------------------------------------------------------
void QJsonParser::pushData(const PushDataVector data, qint64 time) {
    QJsonObject lroot;
    lroot["command"] = "push";    
    lroot["updatetime"] = time;
    QJsonObject ldata;
    for(QPushQubitData item : data) {
        if(!item.id.isEmpty ()) {
            // Упаковка данных для отправки клиентам
            QByteArray  lbytearray;
            QDataStream ldatastream(&lbytearray, QIODevice::ReadWrite);
            ldatastream<<item.data;

            ldata[item.id] = QJsonObject{{"datatime" , item.datatime}, {"force", item.force}, {"producer", item.producer}, {"data", QString(lbytearray.toBase64())}};
        }
    }
    lroot["data"] = ldata;
    emit onDataPacked (QJsonDocument(lroot).toJson (QJsonDocument::Compact));
}
