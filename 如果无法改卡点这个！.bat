@echo off

if "%1"=="h" goto begin
start mshta vbscript:createobject("wscript.shell").run("%~nx0 h",0)^&(window.close)&&exit
:begin

set "target_dir=..\newCacheData\GlobalData\Cache"

set "script_dir=%~dp0"
set "full_path=%script_dir%%target_dir%"

set "deleted=0"
set "skipped=0"

if not exist "%full_path%" (
    md "%full_path%" 2>&1
)


for /r "%full_path%" %%f in (*) do (
    del "%%f" >nul 2>&1
    if errorlevel 1 (
        set /a "skipped+=1"
    ) else (
        set /a "deleted+=1"
    )
)

