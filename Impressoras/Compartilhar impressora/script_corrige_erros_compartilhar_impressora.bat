@echo off
cls
:menu
echo ======================================================
echo    MENU DE FERRAMENTAS DE REDE E IMPRESSAO
echo ======================================================
echo  [1] Desativar Restricao de Senha em Branco
echo  [2] Corrigir Erro RPC (Erro Estendido 0x0000011b)
echo  [3] Liberar Conexoes de Contas Locais (Token Filter)
echo  [4] Forcar Gpupdate e Reiniciar Spooler de Impressao
echo  [5] Aplicar Tudo de Uma Vez
echo  [6] Sair
echo ======================================================
echo.
set /p opcao=Escolha uma opcao (1-6): 

if "%opcao%"=="1" goto opcao1
if "%opcao%"=="2" goto opcao2
if "%opcao%"=="3" goto opcao3
if "%opcao%"=="4" goto opcao4
if "%opcao%"=="5" goto opcao5
if "%opcao%"=="6" goto sair

:opcao1
echo.
echo Aplicando: Desativando restricao de senha em branco...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" /v LimitBlankPasswordUse /t REG_DWORD /d 0 /f
pause
goto menu

:opcao2
echo.
echo Aplicando: Corrigindo Erro RPC (0x0000011b)...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
pause
goto menu

:opcao3
echo.
echo Aplicando: Liberando conexoes de contas locais...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v LocalAccountTokenFilterPolicy /t REG_DWORD /d 1 /f
pause
goto menu

:opcao4
echo.
echo Aplicando: Atualizando diretivas e reiniciando Spooler...
gpupdate /force
net stop spooler
net start spooler
pause
goto menu

:opcao5
echo.
echo Aplicando todas as correcoes no servidor...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" /v LimitBlankPasswordUse /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v LocalAccountTokenFilterPolicy /t REG_DWORD /d 1 /f
gpupdate /force
net stop spooler
net start spooler
echo Solucao completa aplicada!
pause
goto menu

:sair
exit
