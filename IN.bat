@echo off

IF "%1"=="" GOTO :HELP
IF "%1"=="/em" GOTO :A
IF "%1"=="/ex" GOTO :B
IF "%1"=="/EMAES" GOTO :C
IF "%1"=="/EXAES" GOTO :D
GOTO :EOF

:HELP
echo IN [/em]
echo IN [/ex]
echo IN [/EMAES]
echo IN [/EXAES]
echo /em embed data
echo /ex extract data
echo /EMAES embed data in AES MSG
echo /EXAES extract data out AES MSG
GOTO :EOF

:A
set /p MSG="hide in MESSAGE:"
echo %MSG% > secret.txt
set MSG=
steghide embed -cf KumoNoIn.jpg -ef secret.txt
sdelete -p 3 secret.txt
GOTO :EOF

:B
steghide extract -sf KumoNoIn.jpg
type secret.txt
sdelete -p 3 secret.txt
GOTO :EOF

:C
python AES.py /e
steghide embed -cf KumoNoIn.jpg -ef XXXmessage.txt
REM set /p To="send mail To address:"
REM set /p MSG="Mail to Main text:"
REM smail.exe -hsmtps.eonet.ne.jp -froot@kumo.site -nkenzihashimoto@ares.eonet.ne.jp -T%MSG% -s"from KUMO" -aKumoNoIn.jpg %To%
REM set To=
REM set MSG=
REM echo :ERRORLEVEL %ERRORLEVEL%
GOTO :EOF

:D
steghide extract -sf KumoNoIn.jpg
python AES.py /d
GOTO :EOF