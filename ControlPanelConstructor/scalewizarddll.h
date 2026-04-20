#ifndef SCALEWIZARDDLL_H
#define SCALEWIZARDDLL_H

#include <QObject>
#include "windows.h"


typedef __stdcall bool (*TExecuteScaleWizard) ();
class ScaleWizarddll : public QObject
{
    Q_OBJECT
public:
    explicit ScaleWizarddll(QObject *parent = nullptr);
    Q_INVOKABLE   void openScaleWiz();

};

#endif // SCALEWIZARDDLL_H
