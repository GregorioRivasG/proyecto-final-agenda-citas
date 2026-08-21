@echo off

set PGPASSWORD=CONTRASEÑA TUYA

"C:\Program Files\PostgreSQL\18\bin\pg_dump.exe" ^
-U postgres ^
-h localhost ^
-p 5432 ^
-F c ^
-f "C:\Users\lenovo\Downloads\proyecto-final-agenda-citas\automatizacion\agenda_citas_automatico.backup" ^
agenda_citas

echo.
echo Respaldo terminado.
pause