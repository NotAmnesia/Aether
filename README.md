# Aether

**A large-scale modular Roblox scripting framework.**

Clean architecture. Production-oriented patterns. Built to scale.

---

## Overview

Aether is a modular framework designed for serious Roblox development.  
It provides a solid foundation of reusable systems so you can focus on game logic instead of rewriting the same utilities over and over.

### Core Goals
- Clean separation of concerns
- Strict typing where useful
- Easy to extend
- Minimal magic, maximum clarity
- Ready for both small games and large experiences

---

## Structure

```
Aether/
├── src/
│   ├── Core/           # Bootstrap, services, lifecycle
│   ├── Network/        # RemoteEvent/Function wrappers
│   ├── Data/           # DataStore + session management
│   ├── UI/             # UI components & utilities
│   ├── Admin/          # Command system & moderation tools
│   ├── Character/      # Character & humanoid helpers
│   ├── Security/       # Anti-exploit helpers & validation
│   ├── Camera/         # Camera utilities
│   ├── Effects/        # VFX / feedback helpers
│   └── Util/           # Shared utilities
├── docs/
└── examples/
```

---

## Modules (Current)

| Module | Description |
|--------|-------------|
| **Core** | Service locator, lifecycle, bootstrap |
| **Network** | Safe remote wrappers + rate limiting patterns |
| **Data** | DataStore2-style session + autosave helpers |
| **UI** | Lightweight component system + notifications |
| **Admin** | Extensible command framework |
| **Character** | Character loading, humanoid utilities |
| **Security** | Sanity checks, remote validation helpers |
| **Util** | Signal, Maid, Table, String, Math helpers |

More systems will be added over time.

---

## Getting Started

1. Place the `src` folder into your game (ReplicatedStorage or a shared location).
2. Require the main bootstrap from a Server Script and Client Script.
3. Start registering your own systems on top of Aether.

Example (Server):
```lua
local Aether = require(path.to.Aether)
Aether:Start()
```

---

## Philosophy

- Prefer explicit over implicit
- Avoid god modules
- Keep dependencies one-way
- Document public APIs
- Make it easy to delete what you don’t need

---

## Status

Early but ambitious.  
The foundation is being built properly so it can grow without collapsing.

---

## License

MIT

---

Built by [x3](https://github.com/NotAmnesia) / NotAmnesia