#ifndef QSERVERTIME_H
#define QSERVERTIME_H

#include <QObject>
#include <chrono>
using namespace std::chrono;
using namespace std::chrono_literals;
class QServerTime {
private:
    static qint64 fServerTimeShift;
public:
    static void setTimeShift(qint64 timeShift);
    static qint64 clienttime();
    /*!
       \brief time Получить серверное время в наносекундах
       Если входной парметр offset не равен 0, возращается временной промежуток между заданным offset и серверным временем
       \param offset, Смещение времени в нс
       \return временной промежуток между заданным offset и серверным временем
     */
    static qint64 time(qint64 offset = 0);
    /*!
       \brief elapsed Получить серверное время с заданным смещением.
       Аналогично QServerTime::time(), но возвращяет значение std::chrono::QServerTime.
       \param offset, Смещение времени в нс
       \return временной промежуток между заданным offset и серверным временем
     */
    static std::chrono::nanoseconds elapsed(qint64 offset = 0);
    /*!
       \brief elapsed Получить серверное время с заданным смещением.
       Аналогично QServerTime::elapsed(), в качестве аргумента принимает std::chrono::nanoseconds
       \param offset, Смещение времени
       \return временной промежуток между заданным offset и серверным временем
     */
    static std::chrono::nanoseconds elapsed(std::chrono::nanoseconds offset);

    static qint64 shiftTime();
};

#endif // QSERVERTIME_H
