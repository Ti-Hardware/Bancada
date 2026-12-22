# 🛠️ Troubleshooting & POP: Recuperação de Firmware, Sensores e Driver — Bematech MP-4200 TH (Standard e ADV)

> **Objetivo:** Guia completo de diagnóstico e recuperação em bancada para impressoras térmicas Bematech MP-4200 TH (revisões Standard e ADV). Cobre desde placas travadas sem comunicação USB até falhas de Spooler no Windows e falsos erros de sensor óptico.

---

## 🔍 1. Matriz de Troubleshooting (Diagnóstico Rápido)
Identifique abaixo o sintoma apresentado pelo equipamento na bancada para ir direto à solução:

| Sintoma Observado | Causa Raiz | Solução / Passo |
| :--- | :--- | :--- |
| **Apenas LED verde (D10) aceso**, botões de avanço/corte travados e sem comunicação USB/impressão. | Firmware principal corrompido ou apagado na DataFlash (`AT45DB641E`). | Executar **Seção 2 e 3** (Apagamento via jumper + gravação base v1.5 via SAM-BA). |
| **USB não reconhece como impressora**, mas enumera em *Portas (COM e LPT)* ou como dispositivo desconhecido após jumper. | Falta do driver USB CDC da Atmel (`atm6124_cdc`) ou placa aguardando gravação de boot. | Instalar driver `atm6124_cdc.inf` (**Seção 2**) e regravar firmware (**Seção 3**). |
| **Erro de "Unique ID" ou "Arquivo Corrompido"** ao tentar gravar firmware. | Divergência de revisão: tentativa de usar o *Gravador ADV* (`.bin` v4.x) em placa *Standard* (ou vice-versa). | Validar modelo na etiqueta/placa: usar **SAM-BA** na *Standard* e **Gravador ADV Rev 1.3** (em USB 3.0) na *ADV*. |
| **Imprime no *Bematech User Software*, mas não imprime pelo Windows** (Spooler trava ou ignora). | Placa configurada em **`ESC/POS`** após reset/gravação, enquanto o driver Spooler exige **`ESC/Bema`** (ou porta `COM` desalinhada). | Alterar protocolo para **`ESC/Bema`**, reiniciar a impressora e alinhar a porta `COM` em `control printers` (**Seção 5**). |
| **Erro persistente de "Sem Papel" / LED de erro piscando**, mesmo com bobina cheia e sensor trocado. | Reflexo ou excesso de luminosidade incidindo no sensor óptico superior que passa por cima da tampa. | Aplicar bloqueio físico com papel fosco + fita isolante preta (**Seção 4**). |
| **Dispositivo desconhecido `UMDF\BemaUni`** no Gerenciador de Dispositivos (linha ADV). | Driver legado de porta virtual serial bloqueado por assinatura no Windows 10/11. | Alternar a interface USB da placa para modo nativo (*USB Printer Class*) via *User Software* e usar porta `USB00x`. |

---

## 2. Preparação de Ambiente, Jumper e Driver Serial (`AT91` / SAM-BA)
Para placas que perderam a comunicação lógica ou precisam de gravação limpa:

1. **Apagamento da Memória Flash (Modo Boot):**
   * Com a impressora desligada e aberta, feche o contato do **jumper de apagamento** na placa lógica (conforme diagrama técnico do fabricante anexado no repositório).
   * Energize a impressora por **5 a 10 segundos** para limpar a memória flash.
   * Desligue a alimentação e **abra o jumper** antes de conectar o cabo USB ao computador.
2. **Instalação do Driver USB CDC (`atm6124_cdc`):**
   * Se o Windows exibir dispositivo desconhecido ao conectar o USB, localize a pasta contendo o par de arquivos **`atm6124_cdc.inf`** e **`atm6124_cdc.cat`** (devem estar juntos no mesmo diretório).
   * Clique com o botão direito sobre `atm6124_cdc.inf` > **Instalar** (ou aponte manualmente via *Gerenciador de Dispositivos > Atualizar Driver > Procurar no computador > Com Disco*).
   * Confirme em **Portas (COM e LPT)** se a placa subiu corretamente como **`AT91 USB to Serial Converter (COMx)`** e anote o número da `COM`.
3. **Isolamento de Porta:**
   * Feche o *Bematech User Software* e pare o serviço de impressão (`net stop spooler` no CMD como Administrador) para evitar que o Windows prenda a porta `COMx` durante a gravação.

---

## 3. Recuperação de Placa MP-4200 TH Standard (Via SAM-BA)
> **⚠️ Atenção:** Quando a placa Standard está com a flash apagada, o *Bematech User Software* retorna **"Erro de comunicação"** ao tentar enviar arquivos `.zip`. Além disso, **não envie arquivos `.elf` brutos** manualmente no SAM-BA, pois o cabeçalho ELF trava o boot (deixando apenas o LED D10 aceso). Utilize o pacote automatizado com a imagem binária base **v1.5**.

1. **Gravação da Imagem Base (`v1.5`):**
   * Extraia o pacote **`Procedimento-de-gravacao-do-firmware-de-placas-MP-4200-TH-standard.zip`**.
   * Instale o utilitário **SAM-BA** (v2.12) e execute o procedimento automatizado (conforme PDF/script do pacote) apontando para a conexão `\USBserial\COMx` e placa `at91sam9260-ek` para gravar a imagem binária **v1.5 (`.bin`)**.
2. **Reinicialização e Validação Mecânica:**
   * Concluída a escrita, feche o SAM-BA, desligue a impressora no botão físico, desconecte o cabo USB, aguarde 5 segundos e ligue-a novamente.
   * A guilhotina fará o movimento de *homing* (descendo automaticamente) e a placa sairá do modo `AT91`, subindo como impressora normal no Windows.
3. **Atualização Final para Última Versão (`01.23.zip`):**
   * Com a base v1.5 rodando na placa, abra o **Bematech User Software**.
   * Clique em **Atualizar** ao lado de **Porta**, selecione a nova porta `COM` atribuída à impressora, carregue o pacote **`MP4200_TH_01.23.zip`** (compactado) e clique em **Atualizar** para restaurar todas as fontes e tabelas de *codepage*.

---

## 4. Inspeção de Sensores e Correção Física (Bancada)
Com a impressora ainda aberta na bancada, abra a aba **Status** do *Bematech User Software* e valide os sensores em tempo real:

* **Verificação Lógica:** Os indicadores de **Tampa**, **Fim de Papel** e **Pouco Papel** devem ficar todos **verdes**.
* **Correção Definitiva para Falso Erro no Sensor de Papel (Tampa):**
  * **Problema:** Erro persistente de falta de papel provocado por passagem de brilho/reflexo no sensor óptico superior da tampa (ocorre mesmo após a troca do sensor).
  * **Solução (100% de eficácia):** Coloque um pequeno pedaço de papel fosco sobre o sensor que passa por cima da tampa para bloquear a luminosidade externa e vede completamente com **fita isolante preta**.

---

## 5. Configuração de Driver Spooler e Protocolo (`ESC/POS` $\rightarrow$ `ESC/Bema`)
Após regravar firmware (especialmente na linha **ADV**), a placa retorna de fábrica configurada em **ESC/POS**, o que faz com que imprima pelo *User Software*, mas ignore a fila de impressão do Windows.

1. **Alterar Protocolo de Comandos:**
   * No **Bematech User Software**, acesse a aba **Comandos Adicionais** (ou parâmetros).
   * Mude o conjunto de comandos de **`ESC/POS`** para **`ESC/Bema`** e clique em **Aplicar**.
2. **Reinicialização Obrigatória:**
   * Desligue a impressora no botão físico, aguarde 5 segundos e ligue novamente para salvar a alteração na EEPROM.
3. **Alinhar Porta no Windows (`control printers`):**
   * Confira no **Gerenciador de Dispositivos** (`Portas COM e LPT`) qual número de porta `COM` a impressora assumiu após reiniciar.
   * Acesse `control printers` (Painel de Controle > Dispositivos e Impressoras), localize a impressora instalada (geralmente a última da lista), clique com o botão direito > **Propriedades da impressora** > aba **Portas**.
   * Selecione exatamente a porta **`COM` da Bematech** correspondente (ou `USB00x` se configurada como *USB Printer Class*), clique em **Aplicar** e mande a **Página de Teste**.

---

## ✅ Checklist Final de Liberação (QA de Bancada)
- [ ] Firmware gravado e atualizado (`v1.5` via SAM-BA $\rightarrow$ `v01.23` via User Software na STD; `v4.07` na ADV).
- [ ] Guilhotina executando ciclo de corte completo e retornando ao repouso.
- [ ] Sensores de tampa e papel verdes no *User Software* (vedação com papel fosco + fita isolante aplicada se necessário).
- [ ] Protocolo definido em **`ESC/Bema`** e impressora reiniciada fisicamente.
- [ ] Página de teste do Windows (`control printers`) impressa na porta correta.
