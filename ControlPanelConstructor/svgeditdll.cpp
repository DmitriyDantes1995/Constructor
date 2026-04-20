#include "svgeditdll.h"
#include "QDebug"


SvgEditDll::SvgEditDll(QObject *parent) : QObject(parent)
{


}

void SvgEditDll::openEdit()
{
    wchar_t LibName[] = L"C:/Projects/ControlPanelConstructor/import/svgEdit/SvgEdit.dll";
    HMODULE lib = NULL;
    lib = LoadLibraryW(LibName);
    qDebug() << "SvgEditDLL downloaded";
    typedef __stdcall bool (*TExecuteSvgEdit) ();
    TExecuteSvgEdit ExecuteSvgEdit = (TExecuteSvgEdit)GetProcAddress(lib, "ExecuteSvgEdit");
    ExecuteSvgEdit();
}

