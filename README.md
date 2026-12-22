# Bancada de TI

Repositório colaborativo de conhecimentos práticos para manutenção de hardware, diagnóstico de impressoras e configuração de sistemas operacionais.

O conteúdo nasceu da experiência real em assistência técnica e da necessidade de registrar procedimentos de bancada para que possam ser consultados, validados e aperfeiçoados por outros técnicos.

> Este projeto é um ponto de partida para diagnóstico e manutenção. Os procedimentos aqui publicados podem exigir adaptações conforme modelo, revisão da placa, firmware e política da empresa. Sempre confirme os dados técnicos antes de gravar firmware ou alterar componentes.

## Objetivos

- Registrar soluções que foram testadas em bancada.
- Reduzir retrabalho em problemas recorrentes.
- Compartilhar procedimentos claros com técnicos iniciantes e experientes.
- Criar uma base de conhecimento aberta à colaboração.
- Relacionar sintomas, causas prováveis e validações finais.

## Conteúdo disponível

### Impressoras

#### Configuração e testes

- [GoDEX BPX520 - configuração para fita de cetim](Impressoras/configuraçoes%20para%20testes/GoDEX%20BPX520%20(Fita%20de%20Cetim).md)  
  Configuração de mídia contínua, ribbon de resina, temperatura, velocidade, impressão térmica e manutenção.

#### Solução de problemas

- [Bematech MP-4200 TH - recuperação de firmware e spooler](Impressoras/troubleshoting/bematech%204200/pop-bematech-mp4200-th-adv-recuperacao-firmware.md)  
  Diagnóstico para placas Standard e ADV, recuperação via SAM-BA, sensores ópticos e configuração do Windows.

- [Elgin i9/i9 FULL - sensor, guilhotina e firmware](Impressoras/troubleshoting/elgin%20i9/firmaware.md)  
  Procedimento para erros após atualização, travamento da guilhotina e incompatibilidade de firmware.

### Sistemas operacionais

- [Windows 11 - acesso direto ao modo local](Sistemas%20Operacionais/windows11.md)  
  Comando para evitar a exigência de conta Microsoft durante determinados cenários de configuração.

- [Remapeamento ABNT2 no Windows](Sistemas%20Operacionais/troubleshooting-remapeamento-teclado-abnt2.md)  
  Troca de scancodes com SharpKeys ou registro do Windows para teclados com matriz ou teclas incompatíveis.

## Estrutura do repositório

```text
Bancada/
├── README.md
├── Impressoras/
│   ├── configuraçoes para testes/
│   ├── rede/
│   └── troubleshoting/
│       ├── bematech 4200/
│       └── elgin i9/
└── Sistemas Operacionais/
```

## Como usar a documentação

1. Identifique o equipamento, modelo e revisão da placa.
2. Confira o sintoma observado antes de trocar componentes ou gravar arquivos.
3. Faça backup das configurações e registre os parâmetros existentes.
4. Siga os passos na ordem indicada e documente cada alteração.
5. Valide o reparo com testes simples antes da entrega.
6. Atualize o guia caso encontre uma causa, efeito ou etapa que não estava descrita.

## Como contribuir

Contribuições são bem-vindas, especialmente quando incluem procedimentos validados em situação real.

Ao adicionar ou corrigir um documento:

- Use título, equipamento e versão do firmware ou software.
- Separe sintomas, diagnóstico, procedimento e validação.
- Inclua comandos completos e indique quando exigirem acesso administrativo.
- Registre pré-requisitos, riscos e pontos de atenção.
- Não publique senhas, dados de clientes, informações pessoais ou licenças.
- Prefira uma estrutura organizada por categorias: hardware, impressoras, sistemas operacionais e rede.
- Use nomes de arquivos simples e links relativos no README.
- Informe no texto quais informações ainda não foram confirmadas.

### Modelo sugerido para novos POPs

```markdown
# Nome do equipamento - problema ou procedimento

## Equipamentos e pré-requisitos

- Modelo e revisão:
- Ferramentas:
- Software ou firmware necessário:
- Backup ou configuração anterior:

## Sintomas

## Diagnóstico e causa provável

## Procedimento

1. ...
2. ...

## Validação

- [ ] Teste funcional realizado
- [ ] Configuração registrada
- [ ] Equipamento liberado

## Riscos e observações

```

## Cuidados importantes

- Desligue e desconecte a alimentação antes de abrir equipamentos.
- Use pulseira antiestática em componentes sensíveis.
- Não grave firmware de uma revisão em outra placa sem confirmar compatibilidade.
- Preserve o firmware original antes de substituir ou atualizar.
- Não use ferramentas metálicas próximas à cabeça térmica ou circuitos expostos.
- Reinicie somente após concluir alterações que exigem persistência no sistema ou EEPROM.

## Situação do projeto

Este repositório está em construção contínua. Novas experiências, correções e melhorias são parte do objetivo do projeto.
