@echo off
echo ================================
echo  GERANDO THUMBNAILS DOS VIDEOS
echo ================================
echo.

for /d %%a in (*) do (
    echo Pasta: %%a
    for %%b in ("%%a\*.mp4") do (
        echo  - Processando: %%~nxb
        ffmpeg -i "%%b" -vframes 1 "%%a\%%~nb.jpg"
    )
)

echo.
echo ================================
echo  CONCLUIDO!
echo ================================
pause
