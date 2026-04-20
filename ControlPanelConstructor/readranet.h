#ifndef READRANET_H
#define READRANET_H

#include <QObject>
#include "QThread"
#include "QDebug"

#include "common/ModelCommonHeader.h"
#include "common/ModelKabHeader.h"
#include "common/ModelRMIHeader.h"

#include "QTimer"


class ReadRanet : public QObject
{
    Q_OBJECT
public:
    explicit ReadRanet(QObject *parent = nullptr);

private:
    QThread thread_1; // первый поток
    HANDLE MapFile; TCommonModel *ReadBuf,*WriteBuf; DWORD FrameCount;
    TModelCocpitAdapt	*pCockpit_g = NULL;
    CModelRMI 			*pRMI_g 	= NULL;
    TModelKab 	*pMem       = NULL;
    int ProgIndex=MODEL_INDEX_KAB;
    bool FReadOnly = false,FPause = false;
    char ProgName[100];


public slots:
    void run(); // Метод с полезной нагрузкой, который может выполняться в цикле

signals:
    void newData(const TModelKab& kab);

};

//Q_DECLARE_METATYPE(TModelKab)

#endif // READRANET_H
