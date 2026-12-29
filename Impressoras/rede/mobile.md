# Troubleshooting: Impressora Wi-Fi não aparece para impressão em aplicativos no Android (Ex: Excel)

- **Categoria:** Suporte Técnico / Redes e Impressão Mobile
- **Ambiente:** Android (Samsung One UI / Android Padrão)
- **Autor / Colaboração:** eSoft — Equipe de TI

---

## 1. Descrição do Problema
O dispositivo móvel reconhece e imprime normalmente através do aplicativo proprietário do fabricante (ex: *Epson iPrint*, *HP Smart*, *Brother iPrint&Scan*), porém, ao tentar imprimir diretamente de aplicativos terceiros (como Microsoft Excel, Word, Navegadores ou Leitores de PDF), a tela do sistema permanece em *"Procurando impressoras"* e o equipamento não é listado.

## 2. Causa Raiz
Aplicativos utilitários de fabricantes operam de forma isolada e não registram um serviço de *spooler* nativo no sistema operacional Android. Para que aplicativos externos enxerguem a impressora na rede local, o Android exige um **Plugin de Serviço de Impressão** (*Print Service Plugin*) ativo no gerenciador do sistema.

## 3. Procedimento de Resolução (Passo a Passo)

1. **Instalação do Plugin do Fabricante:**
   - Acesse a **Google Play Store** no dispositivo.
   - Baixe e instale o plugin oficial correspondente à marca da impressora:
     - **Epson:** *Epson Print Enabler*
     - **HP:** *Plugin de Serviço de Impressão HP*
     - **Brother:** *Brother Print Service Plugin*
     - **Canon:** *Canon Print Service*

2. **Ativação no Gerenciador de Impressão do Android:**
   - Abra as **Configurações** do aparelho.
   - Acesse **Conexões** > **Mais configurações de conexão** > **Impressão** *(Nota: em algumas versões do Android, o caminho é Configurações > Dispositivos conectados > Preferências de conexão > Impressão)*.
   - Localize o plugin recém-instalado na lista e altere a chave para **Ativado**.
   - Certifique-se de que o **Serviço de impressão padrão** do sistema também esteja habilitado.

3. **Validação e Teste:**
   - Garanta que o smartphone e a impressora estejam na **mesma sub-rede Wi-Fi** (evitar redes de convidados isoladas).
   - Retorne ao aplicativo de origem (ex: Excel), acione o comando **Imprimir** e aguarde a descoberta automática do dispositivo na lista.

## 4. Solução de Contorno (Workaround)
Caso haja restrição de instalação de pacotes ou falha na descoberta via mDNS/Bonjour na rede local:
- Exportar ou salvar o documento localmente no aparelho e iniciar a impressão diretamente de dentro do aplicativo oficial do fabricante (ex: *Epson iPrint* > *Imprimir Documentos*).
