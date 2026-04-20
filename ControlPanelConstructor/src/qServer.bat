echo Start qubit bench
call "%QUBIT_PATH%/qServer/qServer.exe" "C:\Projects\ControlPanelConstructor\src\ssb_server.jdata"
ping localhost -n 1
 pause