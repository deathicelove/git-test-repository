#Persistent

; Глобальные переменные для таймера
StartTime := 0
TimerRunning := false

; Создаем папку при запуске скрипта
FolderPath := "D:\Autohotkey\Stream_logs"
IfNotExist, %FolderPath%
    FileCreateDir, %FolderPath%

; F2 - Сброс и запуск таймера
F2::
    TimerRunning := !TimerRunning
    
    if (TimerRunning)
    {
        StartTime := A_TickCount
        SetTimer, UpdateTimer, 1000
        ToolTip, Таймер запущен ;: 00:00:00
        Sleep, 1000
        ToolTip
    }
    else
    {
        SetTimer, UpdateTimer, Off
        ToolTip,Таймер остановлен
        Sleep, 1000
        ToolTip
    }
return

; F3 - Фиксация времени с сообщением "Есть пробитие"
F3::
    WriteToLog("Ecmb npo6umue")
return

; F4 - Фиксация времени с сообщением "Сейчас кому-то будет вкусно"
F4::
    WriteToLog("Ceu4ac KOMY TO 6ygem gocmaBka")
return

; Функция для записи в лог
WriteToLog(Message) {
    global TimerRunning, StartTime ; Добавляем глобальные переменные
    
    if (!TimerRunning) {
        ToolTip, Сначала запустите таймер F2!
        SetTimer, RemoveToolTip, 2000
        return
    }
    
    ; Вычисляем прошедшее время
    ElapsedTime := A_TickCount - StartTime
    ElapsedSeconds := ElapsedTime // 1000
    Hours := Format("{:02}", ElapsedSeconds // 3600)
    Minutes := Format("{:02}", Mod(ElapsedSeconds // 60, 60))
    Seconds := Format("{:02}", Mod(ElapsedSeconds, 60))
    TimeString := Hours ":" Minutes ":" Seconds
    
    FormatTime, CurrentDate,, yyyyMMdd
    FormatTime, CurrentDateTime,, [yy.MM.dd] [HH.mm.ss]
    
    FilePath := "D:\Autohotkey\Stream_logs\time_log_" . CurrentDate . ".txt"
    FileAppend, %CurrentDateTime% - %TimeString% - %Message%`n, %FilePath%
    
    ToolTip, Записано: %TimeString%
    SetTimer, RemoveToolTip, 2000
}

; Обновление таймера в ToolTip
UpdateTimer:
    if (TimerRunning) {
        ElapsedTime := A_TickCount - StartTime
        ElapsedSeconds := ElapsedTime // 1000
        Hours := Format("{:02}", ElapsedSeconds // 3600)
        Minutes := Format("{:02}", Mod(ElapsedSeconds // 60, 60))
        Seconds := Format("{:02}", Mod(ElapsedSeconds, 60))
        ;ToolTip, Таймер: %Hours%:%Minutes%:%Seconds%
    }
return

RemoveToolTip:
    SetTimer, RemoveToolTip, Off
    ToolTip
return

!CapsLock::
    Suspend, Toggle
    if (A_IsSuspended)
    {
        Menu, Tray, Icon, Shell32.dll, 28  ; Красная иконка
    }
    else
    {
        Menu, Tray, Icon, Shell32.dll, 25  ; Зеленая иконка
    }
return