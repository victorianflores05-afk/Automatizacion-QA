@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "JAVA=java.exe"
if exist "%JAVA_HOME%\bin\java.exe" set "JAVA=%JAVA_HOME%\bin\java.exe"
"%JAVA%" -version || exit /b 1

set "JAR=tools\karate-2.1.5.jar"
if not exist tools mkdir tools
if not exist "%JAR%" (
  echo Descargando Karate 2.1.5 desde GitHub...
  curl.exe --fail --location --show-error --silent --max-time 120 --output "%JAR%.part" "https://github.com/karatelabs/karate/releases/download/v2.1.5/karate-2.1.5.jar" || exit /b 1
  ren "%JAR%.part" karate-2.1.5.jar || exit /b 1
)
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $sha=[Security.Cryptography.SHA256]::Create(); $hash=$sha.ComputeHash([IO.File]::ReadAllBytes($env:JAR)); if ([BitConverter]::ToString($hash).Replace('-','') -ne 'BF373D57ADCA60646FFC88C85C1E17A790A14A2993BA4C031C61009979FBA19B') { exit 1 }"
if errorlevel 1 (
  echo No se pudo verificar Karate. Revisa la descarga en tools antes de continuar.
  exit /b 1
)
if /i "%~1"=="--comprobar" (
  echo Solo se revisara la sintaxis. No se enviaran solicitudes a Petstore.
  "%JAVA%" -jar "%JAR%" run -D -o target/validacion petstore.feature
) else (
  "%JAVA%" -jar "%JAR%" run --log-report info petstore.feature
)
exit /b %errorlevel%
