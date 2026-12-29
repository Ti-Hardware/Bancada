@echo off
title Ferramentas de Rede e Impressao - Modulos Servidor, Cliente e Excecoes

:: ==============================================================================
:: DICA DE ACESSO (APOS RODAR O SCRIPT E ACESSAR \HOSTNAME):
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
    echo  o Registro do Windows, criar portas TCP/IP e reiniciar o Spooler.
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
echo  Este PC: \%COMPUTERNAME%  ^|  Usuario atual: %USERNAME%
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
echo  * Caminho de rede: \%COMPUTERNAME%
echo  * Usuario real:    %USERNAME%
echo ----------------------------------------------------------------------
echo  [1] Desativar Restricao de Senha em Branco
echo  [2] Corrigir Erro RPC (Erro Estendido 0x0000011b)
echo  [3] Liberar Conexoes de Contas Locais (Token Filter)
echo  [4] Forcar Gpupdate e Reiniciar Spooler de Impressao
echo  [5] Aplicar Tudo de Uma Vez (Recomendado no Servidor)
echo ----------------------------------------------------------------------
echo  [6] [EXCECAO] Nao deu certo? Erro 0x00000709 (Protocolo Named Pipes)
echo  [7] Voltar ao Menu Principal
echo ----------------------------------------------------------------------
echo  DICA DE CONEXAO (ao abrir \%COMPUTERNAME% no outro PC e pedir login):
echo  * Usuario: digite o NOME REAL DO USUARIO acima (%USERNAME%), nao o PC.
echo  * Senha:   se estiver em branco, deixe vazio e so aperte ENTER.
echo ======================================================================
echo.
set "opcao="
set /p opcao=Escolha uma opcao (1-7): 

if "%opcao%"=="1" goto srv_opcao1
if "%opcao%"=="2" goto srv_opcao2
if "%opcao%"=="3" goto srv_opcao3
if "%opcao%"=="4" goto srv_opcao4
if "%opcao%"=="5" goto srv_opcao5
if "%opcao%"=="6" goto srv_excecao
if "%opcao%"=="7" goto menu_principal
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
echo Aplicando todas as correcoes padrao no SERVIDOR...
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
echo  Agora va no PC Cliente e acesse: \%COMPUTERNAME%
echo  - Usuario: %USERNAME% (nao coloque o nome do computador)
echo  - Senha:   deixe em branco e so aperte ENTER (se nao tiver senha)
echo.
echo  * NOTA: Se ainda der erro 0x00000709 no Windows 11, use a opcao [6]!
echo ======================================================================
echo.
pause
goto menu_servidor

:srv_excecao
cls
echo ======================================================================
echo    [EXCECAO - SERVIDOR] ERRO 0x00000709 / PROTOCOLO RPC QUIC vs PIPES
echo ======================================================================
echo  Use esta opcao APENAS se a opcao [5] nao resolveu e o Windows 11
echo  continuar bloqueando a conexao com erro 0x00000709.
echo.
echo  O que sera feito: Forcar RPC sobre Named Pipes (desativa QUIC/TCP)
echo  e reiniciar o Spooler de Impressao.
echo ======================================================================
echo.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcUseNamedPipeProtocol /t REG_DWORD /d 1 /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcProtocols /t REG_DWORD /d 0x7 /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v ForceKerberosForRpc /t REG_DWORD /d 0 /f
net stop spooler
net start spooler
echo.
echo [OK] Protocolo RPC alterado para Named Pipes no Servidor!
echo Lembre-se de aplicar esta mesma excecao no PC Cliente tambem.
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
echo  [5] Conectar ao Servidor Agora (Digitar \hostname)
echo ----------------------------------------------------------------------
echo  [6] [EXCECAO] Nao deu certo? Erro 0x00000709 ou Impressora IP Direto
echo  [7] Voltar ao Menu Principal
echo ----------------------------------------------------------------------
echo  LEMBRETE AO PEDIR USUARIO E SENHA DO SERVIDOR:
echo  * Usuario: digite o NOME REAL DO USUARIO do servidor (nao o nome do PC).
echo  * Senha:   se estiver em branco, deixe vazio e so aperte ENTER.
echo ======================================================================
echo.
set "opcao_cli="
set /p opcao_cli=Escolha uma opcao (1-7): 

if "%opcao_cli%"=="1" goto cli_opcao1
if "%opcao_cli%"=="2" goto cli_opcao2
if "%opcao_cli%"=="3" goto cli_opcao3
if "%opcao_cli%"=="4" goto cli_opcao4
if "%opcao_cli%"=="5" goto cli_opcao5
if "%opcao_cli%"=="6" goto menu_excecoes_cliente
if "%opcao_cli%"=="7" goto menu_principal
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
echo Aplicando todas as correcoes padrao no CLIENTE...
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
echo  Use a opcao [5] para digitar o \hostname do servidor e conectar.
echo.
echo  * NOTA: Se nao der certo (Erro 0x00000709, Acesso Negado ou Impressora
echo    com IP proprio na rede), acesse a opcao [6] EXCECOES!
echo ======================================================================
echo.
pause
goto menu_cliente

:cli_opcao5
echo.
set "srv_host="
set /p srv_host=Digite o nome ou IP do PC Servidor (ex: PC-CAIXA): 
if "%srv_host%"=="" goto menu_cliente
set "srv_host=%srv_host:\=%"
echo.
echo Abrindo \%srv_host% ...
echo LEMBRETE: Digite o NOME DO USUARIO do servidor (nao o nome do PC).
echo           Se a senha for em branco, deixe vazio e aperte ENTER.
echo.
start "" "\\%srv_host%"
pause
goto menu_cliente

:: ==============================================================================
:: SUBMENU DE EXCECOES DO CLIENTE (QUANDO O PADRAO NAO RESOLVE)
:: ==============================================================================
:menu_excecoes_cliente
cls
echo ======================================================================
echo    [EXCECOES - CLIENTE] QUANDO A CONFIGURACAO PADRAO NAO RESOLVE
echo ======================================================================
echo  Escolha o cenario de falha que esta acontecendo agora:
echo.
echo  [1] Erro 0x00000709 no Windows 11 (Forcar Protocolo RPC Named Pipes)
echo      - Use quando o compartilhamento \PC\impressora falha mesmo apos
echo        rodar a opcao [4] no Cliente e [5] no Servidor.
echo.
echo  [2] Impressora de Rede Direta / Erro de Sistema 64 (Porta TCP/IP 9100)
echo      - Use quando a impressora (ex: Zebra) tem IP proprio na rede
echo        (cabo/Wi-Fi) e nao e compartilhada via USB de outro PC.
echo.
echo  [3] Voltar ao Menu do Cliente
echo ======================================================================
echo.
set "exc_cli="
set /p exc_cli=Escolha uma excecao (1-3): 

if "%exc_cli%"=="1" goto cli_exc_rpc
if "%exc_cli%"=="2" goto cli_exc_tcpip
if "%exc_cli%"=="3" goto menu_cliente
goto menu_excecoes_cliente

:cli_exc_rpc
echo.
echo ======================================================================
echo  Aplicando Excecao 1: Forcando RPC sobre Named Pipes (Erro 0x00000709)
echo ======================================================================
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcUseNamedPipeProtocol /t REG_DWORD /d 1 /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcProtocols /t REG_DWORD /d 0x7 /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v ForceKerberosForRpc /t REG_DWORD /d 0 /f
net stop spooler
net start spooler
echo.
echo [OK] Protocolo RPC alterado para Named Pipes no Cliente!
echo Teste conectar novamente pela opcao [5] do menu anterior.
echo.
pause
goto menu_excecoes_cliente

:cli_exc_tcpip
cls
echo ======================================================================
echo  Aplicando Excecao 2: Impressora de Rede Direta (Porta TCP/IP RAW 9100)
echo ======================================================================
echo  Use quando der "Erro de sistema 64" ou quando a impressora tiver
echo  cabo de rede / Wi-Fi proprio (sem depender de outro PC ligado).
echo ----------------------------------------------------------------------
echo.
set "imp_ip="
set /p imp_ip=Digite o endereco IP da impressora (ex: 192.168.1.162): 
if "%imp_ip%"=="" goto menu_excecoes_cliente

echo.
echo [1/3] Testando resposta de rede (Ping) em %imp_ip%...
ping -n 2 %imp_ip% | find "TTL=" >nul
if %errorLevel% neq 0 (
    echo [AVISO] O IP %imp_ip% nao respondeu ao Ping! Verifique o cabo/Wi-Fi.
) else (
    echo [OK] Ping respondeu com sucesso!
)

echo.
echo [2/3] Testando comunicacao na Porta RAW 9100 via PowerShell...
powershell -NoProfile -Command "$t = Test-NetConnection -ComputerName '%imp_ip%' -Port 9100 -WarningAction SilentlyContinue; if ($t.TcpTestSucceeded) { Write-Host '[OK] Porta 9100 ABERTA e pronta para impressao!' -ForegroundColor Green } else { Write-Host '[ERRO] Porta 9100 FECHADA ou inacessivel neste IP.' -ForegroundColor Red }"

echo.
echo [3/3] Criando porta TCP/IP "IP_%imp_ip%" no Windows...
powershell -NoProfile -Command "if (Get-PrinterPort -Name 'IP_%imp_ip%' -ErrorAction SilentlyContinue) { Write-Host '[INFO] A porta IP_%imp_ip% ja existia no sistema.' -ForegroundColor Yellow } else { Add-PrinterPort -Name 'IP_%imp_ip%' -PrinterHostAddress '%imp_ip%'; Write-Host '[OK] Porta IP_%imp_ip% criada com sucesso!' -ForegroundColor Green }"

echo.
echo ======================================================================
echo  PORTA CONFIGURADA: IP_%imp_ip%
echo ----------------------------------------------------------------------
echo  COMO VINCULAR O DRIVER AGORA:
echo  1. Abra Dispositivos e Impressoras (control printers)
echo  2. Adicionar impressora ^> "A impressora que eu quero nao esta na lista"
echo  3. Marque "Adicionar uma impressora local ou de rede (manual)"
echo  4. Em "Usar uma porta existente", escolha: IP_%imp_ip%
echo  5. Selecione o driver Zebra/ZDesigner (ou Generic / Text Only)
echo ======================================================================
echo.
set "abrir_painel="
set /p abrir_painel=Deseja abrir Dispositivos e Impressoras agora? (S/N): 
if /i "%abrir_painel%"=="S" control printers
goto menu_excecoes_cliente

:sair
exit
