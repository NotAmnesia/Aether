# Aether

**A large-scale modular Roblox scripting framework.**

Clean architecture. Production-oriented patterns. Built to scale.

---

## Overview

Aether is a modular framework designed for serious Roblox development. It gives you a solid foundation of reusable systems so you can focus on game logic instead of rewriting the same utilities over and over.

---

## Full Module List

### Core Systems
| Module | Description |
|--------|-------------|
| **Core** | Service locator + bootstrap lifecycle |
| **Network** | RemoteEvent / RemoteFunction wrappers |
| **Data** | Session system + DataStore wrapper |
| **Config** | Central settings |

### Gameplay
| Module | Description |
|--------|-------------|
| **Combat** | DamageService, Hitbox, Weapon template |
| **Inventory** | Full item inventory system |
| **Party** | Party / squad system |
| **Vehicle** | Enter / exit + occupancy tracking |
| **Character** | Humanoid & character utilities |
| **Player** | Player lookup helpers |

### UI & Feedback
| Module | Description |
|--------|-------------|
| **UI** | Notifications, Button, Panel |
| **Camera** | Shake, FOV, LookAt |
| **Effects** | Flash, Pulse, SpawnPart, FadeOut |
| **Sound** | Play / PlayAt helpers |
| **Dialogue** | Data-driven dialogue system |
| **Prompt** | ProximityPrompt factory |

### Admin & Security
| Module | Description |
|--------|-------------|
| **Admin** | Command framework + Basic + Moderation commands |
| **Security** | Argument validation helpers |

### Utilities
| Module | Description |
|--------|-------------|
| **Util** | Maid, Signal, Table, Math, Cooldown, Raycast, String, Number |

---

## Structure

```
src/
├── Core/
├── Network/
├── Data/
├── UI/
├── Admin/
│   └── Commands/
├── Character/
├── Security/
├── Inventory/
├── Camera/
├── Effects/
├── Sound/
├── Player/
├── Combat/
├── Party/
├── Dialogue/
├── Vehicle/
├── Prompt/
├── Config/
└── Util/
```

---

## Philosophy

- Explicit over implicit
- Avoid god modules
- One-way dependencies
- Easy to delete what you don’t need
- Always validate client data

---

## Status

Large foundation, ready to be extended further for specific game genres.

---

## License

MIT

---

Built by [x3](https://github.com/NotAmnesia)