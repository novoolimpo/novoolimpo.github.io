@echo off
chcp 65001 >nul
title Novo Olimpo - publicar alteracoes no GitHub Pages
setlocal
cd /d "%~dp0"

rem ============================================================
rem  PUBLISH.bat - publicar/atualizar o site do Novo Olimpo
rem  no GitHub Pages: https://novoolimpo.github.io
rem ------------------------------------------------------------
rem  Modelo Git (mesmo padrao dos PUBLISH.bat do NK TOOLS):
rem  o site vive na raiz deste repo (conta novoolimpo,
rem  repositorio novoolimpo.github.io) e cada push na
rem  branch main publica na hora. Este .bat e o controle
rem  de versao do site: cada publicacao vira um commit.
rem
rem  Menu:
rem    1 - Publicar alteracoes (commit + push)
rem    2 - Sincronizar do GitHub (fetch + pull --rebase)
rem    3 - Ver estado (git status + ultimos commits)
rem    0 - Sair
rem
rem  Linha de comando (opcional):
rem    PUBLISH.bat publicar              commit + push, sem menu
rem    PUBLISH.bat publicar "mensagem"   commit com essa mensagem
rem    PUBLISH.bat sincronizar           pull --rebase, sem menu
rem    PUBLISH.bat estado                so mostra estado/log
rem
rem  Precisa de Git. O push usa o login ja feito no gh
rem  desta maquina (conta novoolimpo). Ver PUBLICAR.md.
rem ============================================================

set "REPO=novoolimpo/novoolimpo.github.io"
set "URL=https://novoolimpo.github.io"
set "CLI="

if /i "%~1"=="publicar" set "CLI=1" & call :publicar "%~2" & exit /b %ERRORLEVEL%
if /i "%~1"=="sincronizar" set "CLI=1" & call :sincronizar & exit /b %ERRORLEVEL%
if /i "%~1"=="estado" set "CLI=1" & call :estado & exit /b 0

:menu
cls
echo.
echo   ==========================================================
echo    NOVO OLIMPO - GitHub Pages (repo: %REPO%)
echo   ==========================================================
echo.
echo    1 - Publicar alteracoes (commit + push)
echo    2 - Sincronizar do GitHub (pull --rebase)
echo    3 - Ver estado (status + log)
echo    0 - Sair
echo.
set "OP="
set /p "OP=  Escolha: "
if "%OP%"=="1" goto publicar_menu
if "%OP%"=="2" goto sincronizar_menu
if "%OP%"=="3" goto estado_menu
if "%OP%"=="0" exit /b 0
echo.
echo   Opcao invalida.
goto menu

:publicar_menu
call :publicar
pause
goto menu

:sincronizar_menu
call :sincronizar
pause
goto menu

:estado_menu
call :estado
pause
goto menu

rem ============================================================
rem  Sub-rotinas
rem ============================================================

:detectar
where git >nul 2>nul
if errorlevel 1 goto erro_git
goto :eof

:conectar
rem Garante repo git + remote origin + upstream, sem sobrescrever nada.
git rev-parse --is-inside-work-tree >nul 2>nul
if errorlevel 1 git init -b main >nul
git remote get-url origin >nul 2>nul
if errorlevel 1 git remote add origin "https://github.com/%REPO%.git"
git rev-parse --abbrev-ref --symbolic-full-name "@{u}" >nul 2>nul
if errorlevel 1 git fetch origin main >nul 2>nul & git branch --set-upstream-to=origin/main main >nul 2>nul
goto :eof

:identidade
rem Garante nome/e-mail LOCAL do repo (nunca mexe no global).
git config user.name >nul 2>nul
if not errorlevel 1 goto id_ok
set "GHLOGIN=novoolimpo"
set "GHID=185932384"
git config user.name "%GHLOGIN%"
git config user.email "%GHID%+%GHLOGIN%@users.noreply.github.com"
echo   Identidade local do repo ajustada (%GHLOGIN%).
:id_ok
goto :eof

:publicar
call :detectar
if errorlevel 1 goto :eof
call :conectar
call :identidade
echo.
echo   == Publicando alteracoes em %REPO% ==
git fetch origin main >nul 2>nul
for /f "usebackq tokens=*" %%I in (`git rev-list --count HEAD..origin/main 2^>nul`) do set "ATRAZ=%%I"
if defined ATRAZ if not "%ATRAZ%"=="0" goto atras
git add -A
git diff --cached --quiet
if not errorlevel 1 goto so_push
set "MSG=%~1"
if not defined MSG set "MSG=publish %DATE% %TIME%"
echo   Commit: %MSG%
git commit -m "%MSG%"
if errorlevel 1 goto erro_commit
:so_push
echo   Enviando (push) para o GitHub...
git push origin main
if errorlevel 1 goto erro_push
echo.
echo   ==========================================================
echo    Publicado! O GitHub Pages atualiza em ~1 minuto:
echo    %URL%
echo   ==========================================================
goto :eof

:atras
echo.
echo   [AVISO] O GitHub tem %ATRAZ% commit(s) que esta copia nao tem.
echo   Rode a opcao [2] Sincronizar antes de publicar, para nao
echo   sobrescrever o que esta no ar.
goto :eof

:sincronizar
call :detectar
if errorlevel 1 goto :eof
call :conectar
call :identidade
echo.
echo   == Sincronizando do GitHub (%REPO%) ==
git fetch origin main
if errorlevel 1 goto erro_fetch
git pull --rebase origin main
if errorlevel 1 goto erro_pull
echo.
echo   Copia local atualizada a partir de origin/main.
goto :eof

:estado
echo.
echo   == Estado: Novo Olimpo (%REPO%) ==
git status --short --branch
echo.
git log --oneline -5
echo.
git remote -v
goto :eof

:erro_git
echo.
echo   [ERRO] Git nao encontrado. Instale em https://git-scm.com
echo   e rode de novo.
goto :eof

:erro_commit
echo.
echo   [ERRO] O commit falhou (mensagem acima).
goto :eof

:erro_push
echo.
echo   [ERRO] O push falhou.
echo   Dicas: rode gh auth status (conta novoolimpo), confira a
echo   internet e use a opcao [2] se o remoto tiver novidades.
goto :eof

:erro_fetch
echo.
echo   [ERRO] Nao consegui falar com o GitHub (fetch).
goto :eof

:erro_pull
echo.
echo   [ERRO] O pull --rebase encontrou conflito.
echo   Veja o estado com a opcao [3], resolva os arquivos
echo   marcados e rode de novo. Nada e enviado com conflito.
goto :eof
