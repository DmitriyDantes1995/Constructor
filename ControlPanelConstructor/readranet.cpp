#include "readranet.h"



ReadRanet::ReadRanet(QObject *parent) : QObject(parent)
{
    if( strstr( /*argv[0]*/"", "ModelKab2.exe" ) != NULL)ProgIndex=MODEL_INDEX_KAB2;
    else ProgIndex=MODEL_INDEX_KAB;

    FrameCount=0;
    if (!MapCommonMemory(ModelNames[ProgIndex],&MapFile,&ReadBuf,&WriteBuf)) qDebug() << "return 1: MapCommonMemory fail";
    //Запоминаем указатель на свою область вывода
    pMem = (TModelKab *)WriteBuf; if( !pMem ) qDebug() << "return 0: pMem fail";

    if( ProgIndex == MODEL_INDEX_KAB2 )
        pCockpit_g = (TModelCocpitAdapt*)ModelMemory[MODEL_INDEX_COCPITADAPT2];
    else
        pCockpit_g = (TModelCocpitAdapt*)ModelMemory[MODEL_INDEX_COCPITADAPT];

    pRMI_g     = (CModelRMI*)    ModelMemory[MODEL_INDEX_RMI];

}

//void ReadRanet::run()
//{
//     qDebug() << "Ranet Read Thread pMem->CTRLS1.tbl_illumination_ki = " << pMem->CTRLS1.tbl_illumination_ki;

////    while(!pMem->ModelHeader.StopModel)
////    {
//        FPause 		 = ( pMem->ModelHeader.Pause || pRMI_g->Out.ModelControls[ProgIndex].State.uchPause)?true:false;
//        FReadOnly	 = ( pMem->ModelHeader.ReadOnly || pMem->ModelHeader.Playing )?true:false;
//        FrameCount++;
//        pMem->ModelHeader.FrameCount = FrameCount; //Обновляем счетчик кадров, чтобы не сработал WatchDog планировщика
//        //Пишем выходные данные в общую область
////        if( !FReadOnly ) //Нет запрета записи в область вывода со стороны планировщика
////        {
////            pMem->CTRLS1.tbl_illumination_ki = pCockpit_g->control1.tbl_illumination_ki;
////        pMem->CTRLS1.tbl_illumination_ki = 1;
//                    memcpy( (char*)pMem+sizeof(TModelHeader), (char*)pMem+sizeof(TModelHeader), sizeof(TModelKab)-sizeof(TModelHeader) );
//            pMem->ModelHeader.WriteSize  = sizeof(TModelKab);	  //Пишем количество байт на выдачу другим сервисам
////        }
////    Sleep(1000);
//    qDebug() << "Ranet Read Thread pMem->CTRLS1.tbl_illumination_ki = " << pMem->CTRLS1.tbl_illumination_ki;
////    }
//}

void ReadRanet::run()
{
    while(!pMem->ModelHeader.StopModel)
    {
        FPause 		 = ( pMem->ModelHeader.Pause || pRMI_g->Out.ModelControls[ProgIndex].State.uchPause)?true:false;
        FReadOnly	 = ( pMem->ModelHeader.ReadOnly || pMem->ModelHeader.Playing )?true:false;
        FrameCount++;
        pMem->ModelHeader.FrameCount = FrameCount; //Обновляем счетчик кадров, чтобы не сработал WatchDog планировщика
        //Пишем выходные данные в общую область
//        if( !FReadOnly ) //Нет запрета записи в область вывода со стороны планировщика
//        {
//            pMem->CTRLS1.tbl_illumination_ki = !pMem->CTRLS1.tbl_illumination_ki;
                    memcpy( (char*)pMem+sizeof(TModelHeader), (char*)pMem+sizeof(TModelHeader), sizeof(TModelKab)-sizeof(TModelHeader) );
            pMem->ModelHeader.WriteSize  = sizeof(TModelKab);	  //Пишем количество байт на выдачу другим сервисам
//        }
            emit newData(*pMem);
    Sleep(3000);
//    qDebug() << "Ranet Read Thread: pMem->CTRLS1.tbl_illumination_ki = " << pMem->CTRLS1.tbl_illumination_ki;
    }
}
