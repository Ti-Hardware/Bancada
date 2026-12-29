@echo off
title Ferramentas de Rede e Impressao - Modulos Servidor e Cliente

:: ==============================================================================
:: DICA DE ACESSO (APOS RODAR O SCRIPT E ACESSAR \\HOSTNAME):
:: Quando o Windows pedir usuario e senha ao conectar na pasta/impressora:
:: 1. Digite o NOME REAL DO USUARIO do PC servidor (NAO coloque o nome do PC).
:: 2. Se o usuario estiver com SENHA EM BRANCO, deixe o campo senha vazio e
::    apenas pressione ENTER para conectar.
:: ==============================================================================

:: Verifica se o script esta rodando como Administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    cls
    color 0C
    echo ======================================================================
    echo  [ERRO DE PERMISSAO] ADMINISTRADOR NECESSARIO!
    echo ======================================================================
    echo.
    echo  Este script precisa de privilegios de Administrador para alterar
    echo  o Registro do Windows e reiniciar o Spooler de Impressao.
    echo.
    echo  COMO RESOLVER:
    echo  Feche esta janela, clique com o BOTAO DIREITO no arquivo .bat
    echo  e escolha "Executar como administrador".
    echo.
    echo ======================================================================
    pause
    exit /b
)

color 07

:menu_principal
cls
echo ======================================================================
echo    MENU PRINCIPAL - REDE E COMPARTILHAMENTO DE IMPRESSORA
echo ======================================================================
echo  Este PC: \\%COMPUTERNAME%  ^|  Usuario atual: %USERNAME%
echo ----------------------------------------------------------------------
echo  Selecione qual computador voce esta configurando agora:
echo.
echo  [1] MODULO SERVIDOR (PC onde a impressora esta conectada/compartilhada)
echo  [2] MODULO CLIENTE  (PC que vai acessar a impressora pela rede)
echo  [3] Sair
echo ======================================================================
echo.
set "mod="
set /p mod=Escolha o modulo (1-3): 

if "%mod%"=="1" goto menu_servidor
if "%mod%"=="2" goto menu_cliente
if "%mod%"=="3" goto sair
goto menu_principal

:: ==============================================================================
:: MODULO 1: PC SERVIDOR (QUEM COMPARTILHA A IMPRESSORA)
:: ==============================================================================
:menu_servidor
cls
echo ======================================================================
echo    MODULO SERVIDOR (PC QUE COMPARTILHA A IMPRESSORA)
echo ======================================================================
echo  DADOS DESTE SERVIDOR (Anote para digitar no PC Cliente):
echo  * Caminho de rede: \\%COMPUTERNAME%
echo  * Usuario real:    %USERNAME%
echo ----------------------------------------------------------------------
echo  [1] Desativar Restricao de Senha em Branco
echo  [2] Corrigir Erro RPC (Erro Estendido 0x0000011b)
echo  [3] Liberar Conexoes de Contas Locais (Token Filter)
echo  [4] Forcar Gpupdate e Reiniciar Spooler de Impressao
echo  [5] Aplicar Tudo de Uma Vez (Recomendado no Servidor)
echo  [6] Voltar ao Menu Principal
echo ----------------------------------------------------------------------
echo  DICA DE CONEXAO (ao abrir \\%COMPUTERNAME% no outro PC e pedir login):
echo  * Usuario: digite o NOME REAL DO USUARIO acima (%USERNAME%), nao o PC.
echo  * Senha:   se estiver em branco, deixe vazio e so aperte ENTER.
echo ======================================================================
echo.
set "opcao="
set /p opcao=Escolha uma opcao (1-6): 

if "%opcao%"=="1" goto srv_opcao1
if "%opcao%"=="2" goto srv_opcao2
if "%opcao%"=="3" goto srv_opcao3
if "%opcao%"=="4" goto srv_opcao4
if "%opcao%"=="5" goto srv_opcao5
if "%opcao%"=="6" goto menu_principal
goto menu_servidor

:srv_opcao1
echo.
echo Aplicando: Desativando restricao de senha em branco...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" /v LimitBlankPasswordUse /t REG_DWORD /d 0 /f
pause
goto menu_servidor

:srv_opcao2
echo.
echo Aplicando: Corrigindo Erro RPC (0x0000011b)...
reg add "HKLM\System\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
pause
goto menu_servidor

:srv_opcao3
echo.
echo Aplicando: Liberando conexoes de contas locais...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v LocalAccountTokenFilterPolicy /t REG_DWORD /d 1 /f
pause
goto menu_servidor

:srv_opcao4
echo.
echo Aplicando: Atualizando diretivas e reiniciando Spooler...
gpupdate /force
net stop spooler
net start spooler
pause
goto menu_servidor

:srv_opcao5
echo.
echo Aplicando todas as correcoes no SERVIDOR...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Lsa" /v LimitBlankPasswordUse /t REG_DWORD /d 0 /f
reg add "HKLM\System\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v LocalAccountTokenFilterPolicy /t REG_DWORD /d 1 /f
gpupdate /force
net stop spooler
net start spooler
echo.
echo ======================================================================
echo  SOLUCAO COMPLETA APLICADA NO SERVIDOR!
echo  Agora va no PC Cliente e acesse: \\%COMPUTERNAME%
echo  - Usuario: %USERNAME% (nao coloque o nome do computador)
echo  - Senha:   deixe em branco e so aperte ENTER (se nao tiver senha)
echo ======================================================================
echo.
pause
goto menu_servidor

:: ==============================================================================
:: MODULO 2: PC CLIENTE (QUEM VAI ACESSAR A IMPRESSORA)
:: ==============================================================================
:menu_cliente
cls
echo ======================================================================
echo    MODULO CLIENTE (PC QUE VAI RECEBER A IMPRESSORA)
echo ======================================================================
echo  [1] Corrigir Erro RPC no Cliente (0x0000011b)
echo  [2] Liberar Acesso Convidado/Senha em Branco na Rede (SMB2)
echo  [3] Limpar Cache de Rede e Reiniciar Spooler
echo  [4] Aplicar Tudo de Uma Vez (Recomendado no Cliente)
echo  [5] Conectar ao Servidor Agora (Digitar \\hostname)
echo  [6] Voltar ao Menu Principal
echo ----------------------------------------------------------------------
echo  LEMBRETE AO PEDIR USUARIO E SENHA DO SERVIDOR:
echo  * Usuario: digite o NOME REAL DO USUARIO do servidor (nao o nome do PC).
echo  * Senha:   se estiver em branco, deixe vazio e so aperte ENTER.
echo ======================================================================
echo.
set "opcao_cli="
set /p opcao_cli=Escolha uma opcao (1-6): 

if "%opcao_cli%"=="1" goto cli_opcao1
if "%opcao_cli%"=="2" goto cli_opcao2
if "%opcao_cli%"=="3" goto cli_opcao3
if "%opcao_cli%"=="4" goto cli_opcao4
if "%opcao_cli%"=="5" goto cli_opcao5
if "%opcao_cli%"=="6" goto menu_principal
goto menu_cliente

:cli_opcao1
echo.
echo Aplicando: Corrigindo Erro RPC (0x0000011b) no Cliente...
reg add "HKLM\System\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
pause
goto menu_cliente

:cli_opcao2
echo.
echo Aplicando: Liberando acesso de convidado/senha em branco (LanmanWorkstation)...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters" /v AllowInsecureGuestAuth /t REG_DWORD /d 1 /f
pause
goto menu_cliente

:cli_opcao3
echo.
echo Aplicando: Limpando sessoes antigas de rede e reiniciando Spooler...
net use * /delete /y >nul 2>&1
gpupdate /force
net stop spooler
net start spooler
pause
goto menu_cliente

:cli_opcao4
echo.
echo Aplicando todas as correcoes no CLIENTE...
reg add "HKLM\System\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters" /v AllowInsecureGuestAuth /t REG_DWORD /d 1 /f
net use * /delete /y >nul 2>&1
gpupdate /force
net stop spooler
net start spooler
echo.
echo ======================================================================
echo  SOLUCAO COMPLETA APLICADA NO CLIENTE!
echo  Use a opcao [5] para digitar o \\hostname do servidor e conectar.
echo ======================================================================
echo.
pause
goto menu_cliente

:cli_opcao5
echo.
set "srv_host="
set /p srv_host=Digite o nome ou IP do PC Servidor (ex: PC-CAIXA): 
if "%srv_host%"=="" goto menu_cliente
:: Remove barras caso o usuario ja tenha digitado \\ antes do nome
set "srv_host=%srv_host:\=%"
echo.
echo Abrindo \\%srv_host% ...
echo LEMBRETE: Digite o NOME DO USUARIO do servidor (nao o nome do PC).
echo           Se a senha for em branco, deixe vazio e aperte ENTER.
echo.
start "" "\\%srv_host%"
pause
goto menu_cliente

:sair
exit
