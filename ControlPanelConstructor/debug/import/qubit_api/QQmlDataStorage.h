#ifndef QQMLDATASTORAGE_H
#define QQMLDATASTORAGE_H

#include <QDebug>
#include <QElapsedTimer>
#include <QObject>
#include <QMap>

#include "QQubitDataStorage.h"
#include "QQmlData.h"

// -----------------------------------------------------------------------------
/*!
 * \brief Объект для работы с данными
 */
class QQmlDataStorage : public QQubitDataStorage{
	Q_OBJECT
protected:

    virtual QQubitData* fCreateDataObject () override;	//!< Фабричный метод создания объектов данных

public:
    explicit QQmlDataStorage(QObject *parent = nullptr);
    virtual ~QQmlDataStorage();
public slots:

};

#endif // QQMLDATASTORAGE_H
