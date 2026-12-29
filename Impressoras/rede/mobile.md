# Impressoras Wi-Fi (Epson / HP / Brother / Canon) - Falha de detecção em aplicativos no Android (Ex: Excel)

## Equipamentos e pré-requisitos
- **Modelo e revisão:** Impressoras multifuncionais/tanque de tinta com conectividade Wi-Fi (Ex: Epson EcoTank, HP DeskJet/Smart Tank, Brother, Canon) e dispositivos móveis com Android.
- **Ferramentas:** Acesso às configurações de rede/conexões do smartphone e acesso à Google Play Store.
- **Software ou firmware necessário:** Aplicativo oficial do fabricante (ex: *Epson iPrint*) + **Plugin de Serviço de Impressão** (*Print Service Plugin*) correspondente à marca.
- **Backup ou configuração anterior:** Verificar se a impressora e o celular já estão conectados à mesma sub-rede Wi-Fi.

## Sintomas
- O dispositivo móvel localiza a impressora e realiza impressões normalmente através do aplicativo proprietário do fabricante (ex: *Epson iPrint*, *HP Smart*).
- Ao acionar a opção de imprimir diretamente por aplicativos externos (Microsoft Excel, Word, Navegadores, Leitores de PDF), a interface do sistema permanece presa em *"Procurando impressoras"* e o equipamento não é listado.

## Diagnóstico e causa provável
- **Isolamento do app utilitário:** Os aplicativos oficiais dos fabricantes operam como ferramentas fechadas e não registram um serviço de *spooler* nativo no sistema operacional Android.
- **Ausência de Plugin de Sistema:** Para que aplicativos de terceiros descubram impressoras na rede local via gerenciador nativo do Android, é obrigatório que o **Plugin de Serviço de Impressão** do fabricante esteja instalado e explicitamente ativado nas configurações de conexão do aparelho.

## Procedimento

1. **Instalação do Plugin do Fabricante:**
   - Acesse a **Google Play Store** no smartphone.
   - Baixe e instale o plugin oficial correspondente à marca do equipamento:
     - **Epson:** *Epson Print Enabler*
     - **HP:** *Plugin de Serviço de Impressão HP*
     - **Brother:** *Brother Print Service Plugin*
     - **Canon:** *Canon Print Service*

2. **Ativação no Gerenciador de Impressão do Android:**
   - Abra as **Configurações** do sistema Android.
   - Navegue até **Conexões** > **Mais configurações de conexão** > **Impressão** *(Em versões puras do Android: Configurações > Dispositivos conectados > Preferências de conexão > Impressão)*.
   - Localize o plugin instalado na lista e altere a chave para **Ativado**.
   - Confirme se o **Serviço de impressão padrão** do sistema também está ativado na mesma tela.

3. **Descoberta no Aplicativo de Origem:**
   - Retorne ao aplicativo desejado (ex: Excel), acesse o menu de impressão e aguarde a varredura automática listar a impressora na rede.

## Validação
- [ ] Teste funcional realizado (impressão disparada diretamente pelo Excel/navegador concluída com sucesso)
- [ ] Configuração registrada (plugin ativado nas configurações de impressão do Android)
- [ ] Equipamento liberado

## Riscos e observações
- **Sub-redes e Isolamento de Cliente (AP Isolation):** Caso a impressora continue invisível mesmo com o plugin ativo, verifique se o roteador não está bloqueando a comunicação mDNS/Bonjour entre dispositivos Wi-Fi ou se o celular está conectado em uma rede de convidados.
- **Solução de Contorno (Workaround):** Em aparelhos com restrição de instalação de pacotes na Play Store, salve o arquivo localmente (PDF/XLSX) e importe-o diretamente de dentro do aplicativo oficial do fabricante (ex: *Epson iPrint* > *Imprimir Documentos*).
- **Colaboração:** eSoft — Equipe de TI.
