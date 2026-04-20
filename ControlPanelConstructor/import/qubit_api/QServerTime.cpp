#include "QServerTime.h"
#include <QElapsedTimer>
qint64 QServerTime::fServerTimeShift = 0;
// -----------------------------------------------------------------------------
void QServerTime::setTimeShift(qint64 timeShift){
    fServerTimeShift = timeShift;
}
// -----------------------------------------------------------------------------
qint64 QServerTime::shiftTime() {
    return fServerTimeShift;
}
// -----------------------------------------------------------------------------
qint64 QServerTime::time(qint64 offset){
    return	 (QServerTime::clienttime () + QServerTime::fServerTimeShift) - offset;
}
// -----------------------------------------------------------------------------
qint64 QServerTime::clienttime(){
    static QElapsedTimer	stimer;
    if(stimer.isValid()) {
        return	stimer.nsecsElapsed();
    } else {
        stimer.start();
        return	stimer.nsecsElapsed();
    }
}
// -----------------------------------------------------------------------------
std::chrono::nanoseconds QServerTime::elapsed(qint64 offset){
    return std::chrono::nanoseconds(time(offset));
}
// -----------------------------------------------------------------------------
std::chrono::nanoseconds QServerTime::elapsed(std::chrono::nanoseconds offset){
    return std::chrono::nanoseconds(time(offset.count ()));
}
// -----------------------------------------------------------------------------
