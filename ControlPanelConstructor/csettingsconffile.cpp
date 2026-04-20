#include "csettingsconffile.h"

CSettingsConfFile::CSettingsConfFile(QObject *parent)
    : QObject{parent}
{
 QSettings settings("config.ini", QSettings::IniFormat);
 settings.clear();
}



