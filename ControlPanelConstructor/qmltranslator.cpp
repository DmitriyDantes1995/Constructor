#include "qmltranslator.h"

#include <QDebug>
QmlTranslator::QmlTranslator(QObject *parent) : QObject(parent)
{

}
void QmlTranslator::setTranslation(QString translation)
{
    m_translator.load(":/translation/" + translation, "."); // Загружаем перевод
    qApp->installTranslator(&m_translator);                 // Устанавливаем его в приложение
//    emit languageChanged();                                 // Сигнализируем об изменении текущего перевода
    m_QmlEngine->retranslate();
}
void QmlTranslator::setQmlEngine(QQmlEngine *engine,QCoreApplication *lapp ){
    m_QmlEngine = engine;
    app = lapp;
}
