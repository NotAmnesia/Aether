# Aether

**A large-scale modular Roblox scripting framework.**

Clean architecture. Production-oriented patterns. Built to scale.

---

## Overview

Aether provides a solid foundation of reusable systems so you can focus on actual game logic instead of rewriting the same utilities repeatedly.

### Goals
- Clean separation of concerns
- Easy to extend
- Minimal magic
- Useful out of the box
- Suitable for both small games and larger experiences

---

## Structure

```
Aether/
├── src/
│   ├── Core/              # Bootstrap + service locator
│   ├── Network/           # Remote wrappers
│   ├── Data/              # DataStore + sessions
│   ├── UI/                # Notifications + button factory
│   ├── Admin/             # Command system + basic commands
│   ├── Character/         # Character utilities
│   ├── Security/          # Validation helpers
│   ├── Inventory/         # Inventory system
│   ├── Camera/            # Camera shake, FOV, look-at
│   ├── Effects/           # VFX helpers
│   ├── Sound/             # Sound playback helpers
│   ├── Player/            # Player utilities
│   ├── Config/            # Central settings
│   └── Util/              # Maid, Signal, Table, Math, Cooldown, Raycast
├── docs/
└── examples/
```

---

## Modules

| Module | Description |
|--------|-------------|
| **Core** | Service locator + lifecycle |
| **Network** | RemoteEvent / RemoteFunction helpers |
| **Data** | Session + DataStore wrapper |
| **UI** | Notifications + Button factory |
| **Admin** | Command framework + basic commands |
| **Character** | Humanoid / character helpers |
| **Security** | Argument validation |
| **Inventory** | Simple item inventory system |
| **Camera** | Shake, FOV, LookAt |
| **Effects** | Flash, Pulse, SpawnPart, FadeOut |
| **Sound** | Play / PlayAt helpers |
| **Player** | Common player lookups |
| **Config** | Central settings table |
| **Util** | Maid, Signal, Table, Math, Cooldown, Raycast |

---

## Quick Start

```lua
local Aether = require(path.to.Aether.Core)

-- Register systems you want
local CommandService = require(path.to.Admin.CommandService)
Aether:Register("Commands", CommandService)

local BasicCommands = require(path.to.Admin.Commands.BasicCommands)
BasicCommands.Register(CommandService)

Aether:Start()
```

---

## Philosophy

- Explicit over implicit
- Avoid god modules
- One-way dependencies
- Easy to delete what you don’t need
- Validate everything coming from the client

---

## Status

Actively expandable foundation.  
More systems (combat, parties, vehicles, etc.) can be layered on top cleanly.

---

## License

MIT

---

Built by [x3](https://github.com/NotAmnesia)