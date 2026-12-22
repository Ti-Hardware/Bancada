# 🔧 Remapeamento de Teclas via Registro do Windows (SharpKeys)

Guia rápido de contingência para solucionar falhas físicas em teclas específicas ou incompatibilidades de matriz elétrica em teclados de notebooks (padrão ABNT2) sem necessidade de manter softwares rodando em segundo plano.

---

## 📋 Cenários de Aplicação

1. **Incompatibilidade de matriz após troca de teclado:** A tecla física `/?°` envia o *scancode* de `Right Ctrl` (`E0_1D`) devido à revisão da peça de reposição.
2. **Falha física em tecla essencial (ex.: `Left Ctrl` inoperante):** Necessidade de transferir a função para uma tecla secundária funcional (como `AltGr` ou `Caps Lock`).

---

## 🛠️ Passo a Passo via SharpKeys

1. **Execução:** Abra o **SharpKeys** como **Administrador** (necessário para gravar em `HKEY_LOCAL_MACHINE`).
2. **Novo Mapeamento:** Na tela inicial, clique em **Add**.
3. **Tecla de Origem (*Map this key* — coluna da esquerda):**
   - Utilize o botão **Type Key** e pressione a tecla física que será usada, ou selecione manualmente na lista pelo código hexadecimal.
4. **Tecla de Destino (*To this key* — coluna da direita):**
   - Selecione a função desejada conforme a tabela de referência abaixo.
5. **Aplicação:**
   - Clique em **OK** para confirmar o par.
   - Na tela principal, clique em **Write to Registry**.
   - **Reinicie o sistema** para que o Windows carregue o novo mapa de *scancodes*.

---

## 🗺️ Tabela de Referência (Scancodes ABNT2)

| Caso de Uso | Origem (*Map this key*) | Destino (*To this key*) | Observação |
| :--- | :--- | :--- | :--- |
| **Tecla `/?°` enviando Ctrl** | `Special: Right Ctrl (E0_1D)` | `Unknown: 0x0073 (00_73)` | Não usar `00_35` (no ABNT2 resulta em `; :`). |
| **Usar `AltGr` como `Ctrl`** | `Special: Right Alt (E0_38)` | `Special: Left Ctrl (00_1D)` | Substitui a terceira função pela tecla Ctrl. |
| **Usar `Caps Lock` como `Ctrl`** | `Special: Caps Lock (00_3A)` | `Special: Left Ctrl (00_1D)` | Alternativa ergonômica; usar `osk.exe` se precisar de caixa alta. |

---

## ⚡ Via Linha de Comando (Sem Interface Gráfica)

Caso prefira aplicar o mapeamento diretamente no Registro do Windows via **Prompt de Comando (CMD)** ou **PowerShell** como Administrador:

### 1. Mapear `Right Ctrl` (`E0_1D`) para `/?°` (`00_73`)
```powershell
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layout" /v "Scancode Map" /t REG_BINARY /d 00000000000000000200000073001de000000000 /f
```

### 2. Mapear `AltGr` (`E0_38`) para `Left Ctrl` (`00_1D`)
```powershell
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layout" /v "Scancode Map" /t REG_BINARY /d 0000000000000000020000001d0038e000000000 /f
```

### 3. Reverter todas as alterações (Restaurar padrão)
```powershell
reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layout" /v "Scancode Map" /f
```

> **Nota:** Em todos os métodos via registro, é obrigatório **reiniciar o computador** para aplicar ou desfazer as alterações.
