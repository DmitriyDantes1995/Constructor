#include "QDataTypes.h"

// -----------------------------------------------------------------------------
QDebug operator<< (QDebug d, const QInQubitData &data){
    d <<QString("QInQubitData(id:%1 data:").arg(data.id)<<data.data;
// <<QString("datatime: %1 producer:%2 updatetime:%3 forcepush:%4)").arg(data.datatime()).arg(data.producer()).arg(data.updatetime()).arg(data.forcepush())
    return d;
}
// -----------------------------------------------------------------------------
QDebug operator<< (QDebug d, const QSyncTimeData &data){
    d <<QString("(%1-%2 %3-%4)").arg(data.client_sendtime).arg(data.server_readtime).arg(data.server_sendtime).arg(data.client_readtime);
// <<QString("datatime: %1 producer:%2 updatetime:%3 forcepush:%4)").arg(data.datatime()).arg(data.producer()).arg(data.updatetime()).arg(data.forcepush())
    return d;
}
