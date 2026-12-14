@echo off
setlocal
set "base=https://raw.githubusercontent.com/yavvvuz1035-a11y/zeno-asistan-full-download/main/dist/full-partlar"
set "tmp=%TEMP%\Zeno-Asistan-Full"
if not exist "%tmp%" mkdir "%tmp%"
for %%N in (000 001 002 003 004 005 006 007 008) do (
  echo Indiriliyor: %%N / 008
  curl.exe -fL --retry 3 "%base%/Zeno-Asistan.exe.part%%N" -o "%tmp%\Zeno-Asistan.exe.part%%N"
  if errorlevel 1 (
    echo Indirme basarisiz. Internet baglantinizi kontrol edip yeniden deneyin.
    pause
    exit /b 1
  )
)
del /q "%~dp0Zeno-Asistan-Full.zip" 2>nul
copy /b "%tmp%\Zeno-Asistan.exe.part000"+"%tmp%\Zeno-Asistan.exe.part001"+"%tmp%\Zeno-Asistan.exe.part002"+"%tmp%\Zeno-Asistan.exe.part003"+"%tmp%\Zeno-Asistan.exe.part004"+"%tmp%\Zeno-Asistan.exe.part005"+"%tmp%\Zeno-Asistan.exe.part006"+"%tmp%\Zeno-Asistan.exe.part007"+"%tmp%\Zeno-Asistan.exe.part008" "%~dp0Zeno-Asistan-Full.zip"
if errorlevel 1 (
  echo ZIP birlestirilemedi.
  pause
  exit /b 1
)
echo Tamamlandi: Zeno-Asistan-Full.zip
echo ZIP dosyasini cikartin ve Zeno-Asistan.exe dosyasini calistirin.
pause
