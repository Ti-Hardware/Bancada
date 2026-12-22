# POP: Configuração, Teste e Manutenção — GoDEX BPX520 (Fita de Cetim)

* **Equipamento:** Impressora Térmica GoDEX BPX520 (203 DPI)
* **Software:** GoLabel v2 + Driver Windows GoDEX
* **Mídia:** Fita de cetim (22 mm) + Ribbon de Resina (ou Misto)

---

## 1. Preparação Física (Hardware e Suprimentos)

* **Posicionamento do Cetim:** Instalar o rolo com o **lado brilhante/liso voltado para cima** (em contato direto com o ribbon) e o lado fosco (onde vem a marcação de fábrica, ex: *"Fita de Progresso"*) voltado para baixo.
* **Posicionamento do Ribbon:** Instalar o ribbon (preferencialmente **Resina**) garantindo que a **face entintada** encoste no lado brilhante do cetim.
  * *Validação rápida:* Pressionar fita adesiva na face inferior do ribbon; deve soltar tinta.
* **Alinhamento do Sensor Móvel:** Deslizar o sensor óptico (peça com triângulo transparente localizada atrás do rolo tracionador) para o **centro exato da fita de 22 mm**. Se ficar deslocado, a impressora acusará erro de mídia.
* **Guias e Trava:** Ajustar as guias laterais sem pressionar as bordas do cetim (evita enrugamento) e travar a cabeça de impressão até ouvir o clique dos dois lados.

---

## 2. Configuração do Driver (Windows) e Software (GoLabel)

Para evitar conflito de parâmetros entre o sistema operacional e o aplicativo, configurar ambos:

* **Tipo de Mídia (Media Type):** Alterar de `Label with gaps` para **Continuous (Contínuo)** tanto no *Page Setup* do GoLabel quanto nas *Preferências de Impressão* do Windows. *(O cetim não possui espaçamento/gap entre etiquetas).*
* **Dimensões da Página (Page Setup):**
  * **Largura (Width):** `22 mm`
  * **Altura (Height):** Comprimento desejado para a faixa (ex: `150 mm` a `800 mm`).
* **Parâmetros Térmicos (Printer Setup):**
  * **Modo de Impressão:** `Thermal Transfer` (Transferência Térmica — mantém o sensor de movimento do ribbon ativo).
  * **Velocidade (Speed):** `2 ips` (velocidade baixa garante aderência na trama sintética e evita deslizamento).
  * **Temperatura / Escuridão (Darkness):** Entre `14` e `18` (o cetim exige mais calor que o papel comum para fundir a resina).

---

## 3. Otimização de Layout e Nitidez (203 DPI)

* **Tipografia:** Evitar `Internal Font` (fonte bitmap quadriculada da impressora). Utilizar o objeto **Windows Text** ou selecionar **True Type Font / Open Type Font** nas propriedades do texto.
* **Espessura e Contraste:** Ativar **Negrito (B)** para evitar falhas de traço na trama do tecido e desativar pontilhamento (`Halftone/Dithering = None`).
* **Orientação:** Configurar **Rotation** em `90°` ou `270°` para que o texto acompanhe o comprimento da fita.

---

## 4. Matriz de Troubleshooting (Falhas Comuns)

| Sintoma Observado | Causa Raiz | Ação Corretiva |
| :--- | :--- | :--- |
| **Fita avança e LED laranja pisca 4x em loop** | Erro de leitura de mídia (*Media Error*): sensor fora da fita ou driver buscando *Gap*. | Centralizar o sensor físico sob os 22 mm, mudar mídia para **Continuous** no Windows/GoLabel e limpar a fila de impressão. |
| **Fita avança sem erro, mas sai totalmente em branco** | Lado do ribbon invertido (poliéster encostando no cetim) ou cetim virado ao contrário. | Inverter o ribbon (validar com fita adesiva) e garantir o lado brilhante do cetim para cima. |
| **Impressão muito clara ou falhada** | Temperatura insuficiente para fundir a resina no cetim ou uso de ribbon de cera. | Elevar *Darkness* para `15–18`, reduzir *Speed* para `2` e confirmar uso de ribbon de **Resina**. |
| **Letras serrilhadas ou borradas nas bordas** | Uso de fonte interna (*bitmap*) ou excesso de calor espalhando a tinta. | Trocar para fonte *True Type* com Negrito e reduzir *Darkness* em 1 ou 2 pontos até limpar o contorno. |

---

## 5. Manutenção Preventiva e Boas Práticas

* **Limpeza da Cabeça Térmica:** A cada troca de rolo de ribbon, desligar a impressora e passar uma haste flexível (cotonete) ou lenço sem fiapos umedecido com **álcool isopropílico (99,8%)** na linha escura da cabeça de impressão. Aguardar 2 minutos para evaporação antes de religar.
* **Rolo Tracionador (Platen Roller):** Limpar o cilindro de borracha preto com álcool isopropílico para remover resíduos de cola ou fiapos de cetim que causam deslizamento e falhas no avanço da mídia.
* **Proteção Mecânica:** Nunca utilizar objetos metálicos ou pontiagudos para remover etiquetas presas na cabeça térmica (risco de queimar os pixels de aquecimento).
* **Calibração:** Não executar *Auto Calibration* com fita de cetim instalada, pois a ausência de gaps gera erro falso de mídia.
