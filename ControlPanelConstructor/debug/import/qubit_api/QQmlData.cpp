#include "QQmlData.h"
// -----------------------------------------------------------------------------
bool QQmlData::wait(QVariant value, quint32 timeout_) {
    QElapsedTimer timeout;
    timeout.start();
    while(data() != value) {
        if(timeout.hasExpired(timeout_)) {
            return false;
        }
    }
    return true;
}
// -----------------------------------------------------------------------------
bool QQmlData::wait_any(QVariantList values, quint32 timeout_) {
    QElapsedTimer timeout;
    timeout.start();
    bool Result = false;
    while(!Result) {
        foreach (auto item, values) {
            Result |= (data() == item);
        }
        if(timeout.hasExpired(timeout_)) {
            return Result;
        }
    }
    return Result;
}
// -----------------------------------------------------------------------------
