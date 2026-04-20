#include "scalewizarddll.h"
#include "QDebug"
ScaleWizarddll::ScaleWizarddll(QObject *parent) : QObject(parent)
{

}



void ScaleWizarddll::openScaleWiz()
{
    wchar_t LibName[] = L"C:/Projects/ControlPanelConstructor/import/VPM/ScaleWizard.dll";
    HMODULE lib = NULL;
    lib = LoadLibraryW(LibName);
    qDebug() << "ScaleWizardDLL downloaded";


    typedef __stdcall bool (*TExecuteScaleWizard) ();
    TExecuteScaleWizard ExecuteScaleWizard = (TExecuteScaleWizard)GetProcAddress(lib, "ExecuteScaleWizard");
    ExecuteScaleWizard();


}
