# CRUD DataStore Module — Roblox

A Lua module for **Roblox Studio** that simplifies the use of `DataStoreService`, providing **Create, Read, Update, Increment and Delete** operations for player data in a safe and versatile way.

---

## Features

- ✅ All operations protected with `pcall`
- ✅ Accepts both **string** or **table** as data parameter
- ✅ `UpdateData` automatically creates the key if it doesn't exist
- ✅ Detailed error logs in the Studio output
- ✅ Luau type annotations

---

## Installation

1. Open **Roblox Studio**
2. In the **Explorer** panel, right-click `ServerScriptService`
3. Select **Insert Object → ModuleScript**
4. Rename it to `CRUD_Module`
5. Paste the contents of `CRUD_Module.lua` into the ModuleScript

---

## Usage

At the top of your Script, require the module:

```lua
local CRUD_Module = require(game.ServerScriptService.CRUD_Module)
```

---

## Function Reference

---

### `CreateData` — Create data

Creates or overwrites a value in the DataStore.

```lua
-- Single key
CRUD_Module.CreateData(Player, "Coins", 500)

-- Multiple keys at once
CRUD_Module.CreateData(Player, {
    ["Coins"] = 500,
    ["XP"]    = 0,
    ["Level"] = 1
})
```

> ⚠️ Use `CreateData` to initialize a player's data for the first time.

---

### `ReadData` — Read data

Reads one or more values from the DataStore.

```lua
-- Single key (returns the value directly)
local coins = CRUD_Module.ReadData(Player, "Coins")
print(coins) -- 500

-- Multiple keys (returns a dictionary)
local data = CRUD_Module.ReadData(Player, {"Coins", "XP", "Level"})
print(data["Coins"]) -- 500
print(data["XP"])    -- 0
print(data["Level"]) -- 1
```

---

### `UpdateData` — Update data

Updates an existing value. **Automatically creates it if it doesn't exist.**

```lua
-- Single key
CRUD_Module.UpdateData(Player, "Coins", 1000)

-- Multiple keys at once
CRUD_Module.UpdateData(Player, {
    ["Coins"] = 1000,
    ["Level"] = 2
})
```

> 💡 Prefer `UpdateData` over `CreateData` in day-to-day use — it's safer as it uses `UpdateAsync` internally.

---

### `IncrementData` — Increment numeric data

Adds a value to an existing numeric key **atomically** (safe across multiple servers).

```lua
-- Single key
CRUD_Module.IncrementData(Player, "Coins", 50)

-- Multiple keys at once
CRUD_Module.IncrementData(Player, {
    ["Coins"] = 50,
    ["XP"]    = 120,
    ["Kills"] = 1
})
```

> ⚠️ Works **only with numeric values**. Using it on strings will cause a DataStore error.

---

### `DeleteData` — Delete data

Permanently removes one or more keys from the DataStore.

```lua
-- Single key
CRUD_Module.DeleteData(Player, "Coins")

-- Multiple keys — accepts both formats below
CRUD_Module.DeleteData(Player, {"Coins", "XP", "Level"})

CRUD_Module.DeleteData(Player, {
    ["Coins"] = 500, -- value is ignored, only the key matters
    ["XP"]    = 0
})
```

> ⚠️ This operation is **irreversible**. Use with caution.

---

## Best Practices

### When to call each function?

| Situation | Recommended function |
|---|---|
| Player joins for the first time | `CreateData` |
| Player earns coins, XP, kills... | `IncrementData` |
| Player changes weapon, outfit, level... | `UpdateData` |
| Reading progress to display on screen | `ReadData` |
| Resetting a player's progress | `DeleteData` |

### Saving on player leave

The module does not autosave — **you decide when to save.** The recommended approach is to always save when the player earns something new and also when they leave:

```lua
local Players = game:GetService("Players")

Players.PlayerRemoving:Connect(function(Player)
    CRUD_Module.UpdateData(Player, {
        ["Coins"] = leaderstats.Coins.Value,
        ["XP"]    = leaderstats.XP.Value,
        ["Level"] = leaderstats.Level.Value
    })
end)
```

### Saving on XP gain

```lua
local function GiveXP(Player, amount)
    CRUD_Module.IncrementData(Player, "XP", amount)
end
```

---

## Requirements

- Roblox Studio
- `DataStoreService` enabled in your game settings
  - *File → Game Settings → Security → Enable Studio Access to API Services*

---

## 🚧 Work in Progress

This module is still under active development. Features, function signatures, or behaviors **may change in future updates**. Contributions and suggestions are welcome — feel free to open an issue or pull request.
