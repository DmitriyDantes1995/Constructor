#include "QQmlDataStorage.h"
#include <QHash>
#include <QDebug>
#include <QQmlEngine>
// -----------------------------------------------------------------------------
QQmlDataStorage::QQmlDataStorage(QObject *parent): QQubitDataStorage(parent){
    if(qmlTypeId("QQmlAdapter", 1, 0, "QQubitData")<0)
        qmlRegisterType<QQubitData>("QQmlAdapter", 1, 0, "QQubitData");
    if(qmlTypeId("QQmlAdapter", 1, 0, "QQmlData")<0)
        qmlRegisterType<QQmlData>("QQmlAdapter", 1, 0, "QQmlData");
//    if(qmlTypeId("QQmlAdapter", 1, 0, "QQmlDataStorage")<0)
//        qmlRegisterType<QQmlDataStorage>("QQmlAdapter", 1, 0, "QQmlDataStorage");

}
// -----------------------------------------------------------------------------
QQmlDataStorage::~QQmlDataStorage(){
}

// -----------------------------------------------------------------------------
QQubitData* QQmlDataStorage::fCreateDataObject () {	//!< Фабричный метод создания объектов данных
	QQubitData* Result = new QQmlData();
	QQmlEngine::setObjectOwnership(Result,QQmlEngine::CppOwnership);
	return Result;
}
// -----------------------------------------------------------------------------
