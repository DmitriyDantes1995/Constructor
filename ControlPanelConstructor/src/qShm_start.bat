echo Start qSh bench
call "%QUBIT_PATH%/qShm/qShm.exe" "C:\Projects\ControlPanelConstructor\src\ssb_shm_conf.jdata"
ping localhost -n 1
 pause