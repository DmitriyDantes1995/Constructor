#include "QQubitData.h"
#include <QJSValue>
// -----------------------------------------------------------------------------
QQubitData::~QQubitData() {
}
// -----------------------------------------------------------------------------
void QQubitData::setStorage(QObject *data){
    m_Storage = data;
}
// -----------------------------------------------------------------------------
void QQubitData::setId(const QString id)	{
    if (m_Data.id == id)
        return;
    m_Data.id = id;
    emit idChanged(m_Data.id);
}
// -----------------------------------------------------------------------------
void QQubitData::setData(QVariant data)	{
    if(m_Storage != nullptr){
        if(data.canConvert<QJSValue>() && data.value<QJSValue>().isObject ())
            data = data.value<QJSValue>().toVariant ();
        QMetaObject::invokeMethod(m_Storage,"pushData", Q_ARG(QString, QString(id())),Q_ARG(QVariant, QVariant(data)));
    }
}
// -----------------------------------------------------------------------------
void QQubitData::setforcedata(QVariant data)	{
    if(m_Storage != nullptr)
        QMetaObject::invokeMethod(m_Storage,"pushData", Q_ARG(QString, QString(id())),Q_ARG(QVariant, QVariant(data)),Q_ARG(bool, true));
}
// -----------------------------------------------------------------------------
bool QQubitData::setinputdata(QInQubitData data)	{
    if(m_Data.id == data.id || m_Data.id.isEmpty ()){
        setId (data.id);
        if (m_Data.producer != data.producer) {
            m_Data.producer = data.producer;
            emit producerChanged (m_Data.producer);
        }
        if (m_Data.priority != data.priority) {
            m_Data.priority = data.priority;
            emit priorityChanged (m_Data.priority);
        }
        if (m_Data.datatime != data.datatime) {
            m_Data.datatime = data.datatime;
            emit datatimeChanged (m_Data.datatime);
        }
        if (m_Data.updatetime != data.updatetime) {
            m_Data.updatetime = data.updatetime;
            emit updatetimeChanged (m_Data.updatetime);
        }
        if (m_Data.valuetime != data.valuetime) {
            m_Data.valuetime = data.valuetime;
            emit valuetimeChanged (m_Data.valuetime);
        }
        if (m_Data.data != data.data) {
            bool	sigvalidChanged = false;
            if((m_Data.data.isValid () != data.data.isValid ()) )
                sigvalidChanged = true;
            m_Data.data = data.data;
            emit typeNameChanged(m_Data.data.typeName());
            emit dataChanged(m_Data.data);
            emit dataChanged(id() ,m_Data.data);
            if(sigvalidChanged)
                emit validChanged (valid ());
        }
        return true;
    }
    return false;
}
// -----------------------------------------------------------------------------
void QQubitData::subscribe(SubscribeType type){
    if(m_Storage != nullptr)
        QMetaObject::invokeMethod(m_Storage,"subscribeUpdate", Q_ARG(QStringList, {{id ()}}), Q_ARG(SubscribeType, type));
}
// -----------------------------------------------------------------------------
void QQubitData::unsubscribe(){
    if(m_Storage != nullptr)
        QMetaObject::invokeMethod(m_Storage,"subscribeRemove", Q_ARG(QStringList, {{id ()}}));
}
// -----------------------------------------------------------------------------
void QQubitData::mute(){
    if(m_Storage != nullptr)
        QMetaObject::invokeMethod(m_Storage,"mute", Q_ARG(QStringList, {{id ()}}));
}
// -----------------------------------------------------------------------------
void QQubitData::unmute(){
    if(m_Storage != nullptr)
        QMetaObject::invokeMethod(m_Storage,"unmute", Q_ARG(QStringList, {{id ()}}));
}
// -----------------------------------------------------------------------------
