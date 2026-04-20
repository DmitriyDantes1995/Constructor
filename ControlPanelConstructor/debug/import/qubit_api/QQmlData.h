#ifndef QQMLDATA_H
#define QQMLDATA_H

#include <QObject>
#include <QElapsedTimer>
#include "QQubitData.h"
// -----------------------------------------------------------------------------
class QQmlData : public QQubitData {
	Q_OBJECT
public:
public slots:
    bool	wait (QVariant value, quint32 timeout_ = 2000);
    bool	wait_any (QVariantList values, quint32 timeout_ = 2000);

};
#endif // QQMLDATA_H
