INCLUDEPATH += $$PWD

SOURCES += \
        $$PWD/Client/Parser/QAbstractParser.cpp \
        $$PWD/Client/Parser/QJsonParser.cpp \
    $$PWD/Client/QAbstractClient.cpp \
    $$PWD/Client/QDataTypes.cpp \
    $$PWD/Client/QQmlClientAdapter.cpp \
    $$PWD/Client/QTCPClient.cpp \
	$$PWD/QQmlData.cpp \
    $$PWD/QQubitData.cpp \
    $$PWD/QServerTime.cpp \
    $$PWD/QQubitDataStorage.cpp

HEADERS += \
        $$PWD/Client/Parser/QAbstractParser.h \
        $$PWD/Client/Parser/QJsonParser.h \
    $$PWD/Client/QAbstractClient.h \
    $$PWD/Client/QDataTypes.h \
    $$PWD/Client/QQmlClientAdapter.h \
    $$PWD/Client/QTCPClient.h \
	$$PWD/QQmlData.h \
    $$PWD/QQubitData.h \
    $$PWD/QServerTime.h \
    $$PWD/QQubitDataStorage.h

contains(QT, quick)|contains(QT, qml)  {
SOURCES += \
    $$PWD/QQmlDataStorage.cpp

HEADERS += \
    $$PWD/QQmlDataStorage.h \
}
