@echo off
chcp 65001 >nul
title Таймер выключения ПК
color 0A

echo.
echo  ███████╗██╗  ██╗██╗   ██╗██████╗ ██╗   ██╗███╗   ██╗
echo  ██╔════╝██║  ██║██║   ██║██╔══██╗██║   ██║████╗  ██║
echo  ███████╗███████║██║   ██║██║  ██║██║   ██║██╔██╗ ██║
echo  ╚════██║██╔══██║╚██╗ ██╔╝██║  ██║██║   ██║██║╚██╗██║
echo  ███████║██║  ██║ ╚████╔╝ ██████╔╝╚██████╔╝██║ ╚████║
echo  ╚══════╝╚═╝  ╚═╝  ╚═══╝  ╚═════╝  ╚═════╝ ╚═╝  ╚═══╝
echo.
echo               === ТАЙМЕР ВЫКЛЮЧЕНИЯ ПК ===
echo                 Автор: @Disooloo
echo ===================================================
echo.
echo Формат ввода времени:
echo   030 = 0 часов 30 минут
echo   130 = 1 час 30 минут
echo   450 = 4 часа 50 минут
echo.
set /p timeinput=Введите время (в формате чмм): 

if "%timeinput%"=="" (
    echo [Ошибка] Время не введено.
    pause
    exit
)

if %timeinput% LSS 100 (
    set hours=0
    set /a minutes=%timeinput%
) else (
    set /a hours=%timeinput% / 100
    set /a minutes=%timeinput% %% 100
)

set /a total_seconds=(%hours%*3600)+(%minutes%*60)

echo.
echo Компьютер будет выключен через %hours% ч. %minutes% мин.
echo (Всего %total_seconds% секунд)
echo.
echo Чтобы отменить выключение, введите:
echo shutdown /a
echo.
pause

shutdown /s /t %total_seconds%
exit
