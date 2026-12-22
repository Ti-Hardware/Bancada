# Recuperação Elgin i9 / i9 FULL — Erro de Sensor de Papel, Travamento da Guilhotina e 3 Piscadas após Atualização

## 1. Sintomas Observados
* **Após gravação de firmware incompatível:** A impressora passa a apitar continuamente acusando falha no sensor de papel (mesmo após a troca física dos sensores ópticos).
* **Falha mecânica/lógica na inicialização:** Ao ligar, a guilhotina avança de forma descontrolada e trava fisicamente na tampa, impedindo o fechamento e o boot normal.
* **Comportamento no modo de gravação (Avançar + Ligar):** A guilhotina emite sinal/pulso, o botão Avançar não acende, não há bipe sonoro, o LED de Papel dá **3 piscadas seguidas de pausa** e o computador não estabelece comunicação com a impressora.

## 2. Diagnóstico (Causa Raiz)
O problema não é defeito físico nos sensores ópticos, mas **incompatibilidade de firmware / mapeamento de hardware (GPIO)**:
1. A gravação de um firmware de revisão divergente altera o mapeamento lógico dos pinos do microcontrolador.
2. O processador passa a ler invertido o estado do sensor de papel e envia pulso incorreto para o motor da guilhotina, fazendo a lâmina avançar e travar na tampa.
3. Com o firmware errado/incompleto, a inicialização da interface USB fica bloqueada e a placa entra em loop de erro de inicialização (3 piscadas no LED de papel).

## 3. Solução Aplicada
1. **Recuo manual da guilhotina (se travada na tampa):** Com a impressora desligada, recuar a engrenagem da guilhotina manualmente para liberar o curso e permitir o fechamento correto da tampa.
2. **Regravação com o pacote de firmware original correto:** Utilizar o arquivo de firmware original extraído do pacote oficial unificado (**Bematech / Elgin linha i7, i8, i9**), garantindo a compatibilidade exata com a revisão da placa lógica.
3. **Finalização da atualização:** Concluir a gravação do `.FW` e a carga das tabelas/fontes padrão para restabelecer o mapeamento correto dos sensores e da guilhotina.

## 4. Lições Aprendidas (Boas Práticas de Bancada)
* **Isolamento de causa:** Quando um erro de sensor ou atuador surge imediatamente após alteração de software/firmware, validar a integridade e a procedência do pacote `.FW` antes de substituir componentes de hardware.
* **Pacote oficial:** Sempre utilizar o firmware original contido no pacote completo da linha (**i7 / i8 / i9**) correspondente à família da placa para evitar divergência de pinagem e travamento de bootloader.
