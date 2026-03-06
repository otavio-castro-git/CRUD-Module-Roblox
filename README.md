# CRUD DataStore Module — Roblox

Um módulo Lua para **Roblox Studio** que simplifica o uso do `DataStoreService`, oferecendo operações de **Criar, Ler, Atualizar, Incrementar e Deletar** dados de jogadores de forma segura e versátil.

---

## Funcionalidades

- ✅ Todas as operações protegidas com `pcall`
- ✅ Aceita **string** ou **tabela** como parâmetro de dados
- ✅ `UpdateData` cria automaticamente se a chave não existir
- ✅ Logs de erro detalhados no output do Studio
- ✅ Tipagem com Luau (type annotations)

---

## Instalação

1. Abra o **Roblox Studio**
2. No painel **Explorer**, clique com o botão direito em `ServerScriptService`
3. Selecione **Insert Object → ModuleScript**
4. Renomeie para `CRUD_Module`
5. Cole o conteúdo do arquivo `CRUD_Module.lua` dentro do ModuleScript

---

## Como usar

No topo do seu Script, importe o módulo:

```lua
local CRUD_Module = require(game.ServerScriptService.CRUD_Module)
```

---

## Documentação das Funções

---

### `CreateData` — Criar dados

Cria/sobrescreve um dado no DataStore.

```lua
-- Com string
CRUD_Module.CreateData(Player, "Coins", 500)

-- Com tabela (múltiplos dados de uma vez)
CRUD_Module.CreateData(Player, {
    ["Coins"] = 500,
    ["XP"]    = 0,
    ["Level"] = 1
})
```

> ⚠️ Use `CreateData` para inicializar dados de um jogador pela primeira vez.

---

### `ReadData` — Ler dados

Lê um ou mais dados do DataStore.

```lua
-- Lendo um único dado (retorna o valor diretamente)
local coins = CRUD_Module.ReadData(Player, "Coins")
print(coins) -- 500

-- Lendo múltiplos dados (retorna uma tabela)
local dados = CRUD_Module.ReadData(Player, {"Coins", "XP", "Level"})
print(dados["Coins"]) -- 500
print(dados["XP"])    -- 0
print(dados["Level"]) -- 1
```

---

### `UpdateData` — Atualizar dados

Atualiza um dado existente. **Se não existir, cria automaticamente.**

```lua
-- Atualizando um único dado
CRUD_Module.UpdateData(Player, "Coins", 1000)

-- Atualizando múltiplos dados de uma vez
CRUD_Module.UpdateData(Player, {
    ["Coins"] = 1000,
    ["Level"] = 2
})
```

> ⚠️ Prefira `UpdateData` no lugar de `CreateData` no dia a dia — ele é mais seguro pois usa `UpdateAsync` internamente.

---

### `IncrementData` — Incrementar dados numéricos

Soma um valor a um dado numérico existente de forma **atômica** (seguro para múltiplos servidores).

```lua
-- Adicionando 50 coins
CRUD_Module.IncrementData(Player, "Coins", 50)

-- Incrementando múltiplos dados
CRUD_Module.IncrementData(Player, {
    ["Coins"] = 50,
    ["XP"]    = 120,
    ["Kills"] = 1
})
```

> ⚠️ Funciona **apenas com valores numéricos**. Usar em strings vai causar erro no DataStore.

---

### `DeleteData` — Deletar dados

Remove um ou mais dados do DataStore permanentemente.

```lua
-- Deletando um único dado
CRUD_Module.DeleteData(Player, "Coins")

-- Deletando múltiplos dados (aceita lista simples ou tabela com valores)
CRUD_Module.DeleteData(Player, {"Coins", "XP", "Level"})

CRUD_Module.DeleteData(Player, {
    ["Coins"] = 500, -- o valor é ignorado, só a chave importa
    ["XP"]    = 0
})
```

> ⚠️ Esta operação é **irreversível**. Use com cuidado.

---


### Quando chamar cada função?

| Situação | Função recomendada |
|---|---|
| Jogador entrou no jogo pela primeira vez | `CreateData` |
| Jogador ganhou coins, XP, kills... | `IncrementData` |
| Jogador trocou de arma, roupa, nivel... | `UpdateData` |
| Ler o progresso para exibir na tela | `ReadData` |
| Resetar progresso do jogador | `DeleteData` |

### Salvar ao sair do jogo

O módulo não faz autosave — **você decide quando salvar.** O recomendado é sempre salvar quando o jogador ganhar algo novo e também ao sair:

```lua
local Players = game:GetService("Players")

Players.PlayerRemoving:Connect(function(Player)
    CRUD_Module.UpdateData(Player, {
        ["Coins"] = leaderboard.Coins.Value,
        ["XP"]    = leaderboard.XP.Value,
        ["Level"] = leaderboard.Level.Value
    })
end)
```

### Salvar ao ganhar XP

```lua
-- Dentro do seu sistema 
local function GiveXP(Player, amount)
    CRUD_Module.IncrementData(Player, "XP", amount)
end
```


---

## 🔧 Requisitos

- Roblox Studio
- `DataStoreService` habilitado nas configurações do jogo
  - *File → Game Settings → Security → Enable Studio Access to API Services*
