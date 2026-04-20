#include <QGuiApplication>
#include <QQmlApplicationEngine>


#include "QQmlContext"
#include <QFile>
#include <QDir>
#include <QFileInfo>
#include <QCommandLineParser>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>
#include <QJsonParseError>
#include <QNetworkProxyFactory>
#include <QHash>
#include <QVariant>
#include <QQuickView>
#include <QScreen>
#include <QTranslator>
#include "xinput.h"
#include "QDebug"

#include "settingprogram.h"
#include "svgeditdll.h"
#include "scalewizarddll.h"
#include "qmltranslator.h"
#include "loadsceneobject.h"

#include "QLibrary"
#include <windows.h>
#include "QtSvg"

#include "readranet.h"
#include "modelkabwrapper.h"
#include "modelobjects.h"
#include "treemodel.h"
#include <QQuickStyle>
int main(int argc, char *argv[])
{
      QQuickStyle::setStyle("Fusion");
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QGuiApplication app(argc, argv);

    SettingProgram *settingQml = new SettingProgram();
    LoadSceneObject *loadSceneObj = new LoadSceneObject();
//    QString language = "en_EN";
//    QmlTranslator translator;

//    qDebug() << "Qdir current = " << QDir::currentPath();



    SvgEditDll *svgEdit = new SvgEditDll();
    ScaleWizarddll *scaleWizard = new ScaleWizarddll();

    ReadRanet* readRanet = new ReadRanet();
    ModelKabWrapper wrapper;
     TreeModel model;

    // Загружаем компоненты
    model.loadFromPath("components");

    qRegisterMetaType<TModelKab>("TModelKab");
    QThread* thread1 = new QThread();
    readRanet->moveToThread(thread1);
    QObject::connect(thread1, &QThread::started,  readRanet, &ReadRanet::run);
    QObject::connect(readRanet, &ReadRanet::newData, [&wrapper](const TModelKab& kab){wrapper.set(kab);});
    thread1->start();
    modelobjects *modelObjects = new modelobjects();

    QQmlApplicationEngine engine;
    model.setEngine(&engine);
//    translator.setQmlEngine(view->engine(), &app);
//    translator.setTranslation(language);
    engine.addImportPath("qrc:/qml/modules");
//    engine.rootContext()->setContextProperty ("translator", &translator);
    engine.rootContext()->setContextProperty ("settingQml", settingQml);
    engine.rootContext()->setContextProperty ("svgEdit" , svgEdit);
    engine.rootContext()->setContextProperty ("scaleWizard" , scaleWizard);
    engine.rootContext()->setContextProperty ("loadSceneObj" , loadSceneObj);
    engine.rootContext()->setContextProperty ("currentDir" , QDir::currentPath());
    engine.rootContext()->setContextProperty ("wrapper", &wrapper);
    engine.rootContext()->setContextProperty("modelObjects", QVariant::fromValue(modelObjects));
    engine.rootContext()->setContextProperty("treeModel", &model);
    model.loadFromPath(QDir::currentPath() + "/components");
    qDebug() << "currentDir = " << QDir::currentPath();
    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));

    return app.exec();

}
