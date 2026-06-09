@echo off
chcp 65001 >nul
cls
echo ============================================================
echo     COMPILADOR DEL INFORME LaTeX - WireMCP
echo ============================================================
echo.

:: Buscar xelatex (mejor soporte para PNG y UTF-8)
where xelatex >nul 2>&1
if %errorlevel%==0 (
    echo [✓] XeLaTeX encontrado. Compilando...
    goto :compile
)

:: Buscar en ubicaciones comunes de MiKTeX
if exist "C:\Program Files\MiKTeX\miktex\bin\x64\xelatex.exe" (
    set "LATEX=C:\Program Files\MiKTeX\miktex\bin\x64\xelatex.exe"
    echo [✓] MiKTeX encontrado. Compilando...
    goto :compile_miktex
)
if exist "C:\Users\ASUS\AppData\Local\Programs\MiKTeX\miktex\bin\x64\xelatex.exe" (
    set "LATEX=C:\Users\ASUS\AppData\Local\Programs\MiKTeX\miktex\bin\x64\xelatex.exe"
    echo [✓] MiKTeX encontrado. Compilando...
    goto :compile_miktex
)

:: No se encontro LaTeX
echo [✗] LaTeX NO esta instalado en este equipo.
echo.
echo Opcion 1 (recomendada): Instala MiKTeX
echo   Abre PowerShell como Admin y ejecuta:
echo   winget install MiKTeX.MiKTeX
echo   Luego reinicia la terminal y vuelve a ejecutar compile.bat
echo.
echo Opcion 2: Usa Overleaf (online, sin instalar nada)
echo   1. Ve a https://www.overleaf.com
echo   2. Crea un nuevo proyecto
echo   3. Sube informe.tex y todas las imagenes .png
echo   4. Selecciona "XeLaTeX" como compilador (Menu -> Compiler)
echo   5. Descarga el PDF generado
echo.
pause
exit /b 1

:compile_miktex
"%LATEX%" -interaction=nonstopmode informe.tex
if %errorlevel% neq 0 goto :error
"%LATEX%" -interaction=nonstopmode informe.tex
"%LATEX%" -interaction=nonstopmode informe.tex
goto :cleanup

:compile
echo Compilando con XeLaTeX (pasada 1/3)...
xelatex -interaction=nonstopmode informe.tex
if %errorlevel% neq 0 goto :error

echo Compilando con XeLaTeX (pasada 2/3 - TOC)...
xelatex -interaction=nonstopmode informe.tex

echo Compilando con XeLaTeX (pasada 3/3 - referencias)...
xelatex -interaction=nonstopmode informe.tex

goto :cleanup

:error
echo.
echo [✗] ERROR durante la compilación.
echo Revisa informe.log para ver los detalles.
echo.
echo Errores comunes:
echo   - Falta un paquete LaTeX: MiKTeX preguntará si quieres instalarlo, di que sí.
echo   - Imagen no encontrada: verifica que las imágenes .png estén en esta carpeta.
echo   - Caracteres especiales en nombres de archivo.
pause
exit /b 1

:cleanup
echo.
echo [✓] Compilación exitosa.
echo.

:: Limpiar archivos auxiliares
del /q *.aux *.log *.out *.toc *.lof *.lot 2>nul
echo Archivos auxiliares eliminados.
echo.
echo Archivo generado: informe.pdf
echo Ábrelo con doble click.
echo.
pause
exit /b 0
