QT += quick qml svg quickcontrols2
# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
        common/ModelCommonHeader.cpp \
        csettingsconffile.cpp \
        loadsceneobject.cpp \
        main.cpp \
        modelkabwrapper.cpp \
        modelobjects.cpp \
        qmltranslator.cpp \
        readranet.cpp \
        scalewizarddll.cpp \
        settingprogram.cpp \
        svgeditdll.cpp \
        treemodel.cpp

RESOURCES += qml.qrc

CONFIG+=

# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH += $$PWD/qml/modules
INCLUDEPATH +=  \
    $${PWD}/include \
    $${PWD}/../include \
    $${PWD}/../import

include(import/qml/Avia2020/avia2020.pri)
include(translation/translation.pri)

# Additional import path used to resolve QML modules just for Qt Quick Designer
QML_DESIGNER_IMPORT_PATH =

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

HEADERS += \
    csettingsconffile.h \
    loadsceneobject.h \
    modelkabwrapper.h \
    modelobjects.h \
    qmltranslator.h \
    readranet.h \
    scalewizarddll.h \
    settingprogram.h \
    svgeditdll.h \
    treemodel.h

DISTFILES += \
    components/Su_25/cab_1/Central_bort/Combo.qml \
    components/Su_25/cab_1/Central_bort/HeadingNeedle.qml \
    components/Su_25/cab_1/Central_bort/Needle.qml \
    components/Su_25/cab_1/Central_bort/Podlogka_cnt_panel.svg \
    components/Su_25/cab_1/Central_bort/central_panel.qml \
    components/Su_25/cab_1/left_bort/Pribor_1.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_1/Pribor_001_podlogka.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_1/Pribor_1.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_1/Strelka_bloshaya_pribor_001.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_1/Strelka_malaya_pribor_001.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_2/Podlogka_pribor_002.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_2/Pribor_2.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_2/Strelka_bloshaya_pribor_002.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_2/Strelka_malaya_pribor_002.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_3/Podlogka_Pribor_003.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_3/Pribor_3.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_3/Strelka_Pribor_003.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_4/Podlogka_Pribor_004.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_4/Pribor_4.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_4/Strelka_Pribor_004.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_5/Podlogka_Pribor_005.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_5/Pribor_5.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_5/Strelka_Alpha_Pribor_005.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_5/Strelka_NY_Pribor_005.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_6/Podlogka_Pribor_006.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_6/Pribor_6.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_6/Strelka_NIH_Pribor_006.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_6/Strelka_NRH_Pribor_006.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_7/Podlogka_Pribor_007.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_7/Pribor_7.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_7/Strelka_Bolshaya_Pribor_007.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_7/Strelka_Malenkaya_Pribor_007.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_8/Podlogka_Pribor_008.svg \
    components/Su_25/cab_1/right_bort/arrows/Pribor_8/Pribor_8.qml \
    components/Su_25/cab_1/right_bort/arrows/Pribor_8/Strelka_Pribor_008.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapri_fonar/Zapri_fonar_off.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapri_fonar/Zapri_fonar_on.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapri_fonar/Zapysk_fonar.qml \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_lev/Zapysk_lev.qml \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_lev/Zapysk_lev_off.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_lev/Zapysk_lev_on.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_prav/Zapysk_prav.qml \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_prav/Zapysk_prav_off.svg \
    components/Su_25/cab_1/right_bort/lamps/Zapysk_prav/Zapysk_prav_on.svg