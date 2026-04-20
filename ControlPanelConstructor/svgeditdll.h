#ifndef SVGEDITDLL_H
#define SVGEDITDLL_H

#include <QObject>
#include "windows.h"
typedef __stdcall bool (*TExecuteSvgEdit) ();
class SvgEditDll: public QObject
{
    Q_OBJECT
public:


    explicit SvgEditDll(QObject *parent = nullptr);
 Q_INVOKABLE   void openEdit();
};

#endif // SVGEDITDLL_H
