#ifndef QMLTRANSLATOR_H
#define QMLTRANSLATOR_H

#include <QObject>
#include <QQmlEngine>
#include <QTranslator>
#include <QCoreApplication>
class QmlTranslator : public QObject
{
    Q_OBJECT
public:
    explicit QmlTranslator(QObject *parent = nullptr);
    QQmlEngine *m_QmlEngine;	//!< Движок QML для которого производится смена языка
    QString	m_Language = "ru";	//!< Активный язык
    QCoreApplication *app;

void	setQmlEngine(QQmlEngine *engine,QCoreApplication *lapp );	//!< Установка движка QML

signals:
    // Сигнал об изменении текущего языка для изменения перевода интерфейса
    void languageChanged();

public:
    // Метод установки перевода, который будет доступен в QML
    Q_INVOKABLE void setTranslation(QString translation);

private:
    QTranslator m_translator;

};

#endif // QMLTRANSLATOR_H
