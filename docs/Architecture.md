# Architecture

Aether follows a simple modular approach:

1. **Core** acts as a lightweight service locator and bootstrap.
2. Systems register themselves and can depend on other systems via `Aether:Get("Name")`.
3. Prefer one-way dependencies (higher-level systems depend on lower-level ones).
4. Cleanup is handled with Maid where needed.
5. Network boundaries are explicit — never trust the client.

## Adding a new system

1. Create a module under the appropriate folder.
2. Register it from your bootstrap:
   ```lua
   local MyService = require(...)
   Aether:Register("MyService", MyService)
   ```
3. Optionally implement `Init()` and `Start()` methods.

## Design Rules

- Keep modules focused
- Avoid circular requires
- Document public functions
- Prefer pure functions when possible
- Validate all remote data