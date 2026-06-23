# ComponentManager

Automatically loads and manages components using `CollectionService` tags.

When a tagged instance is added, the corresponding component is created automatically. When the instance is removed, the component is destroyed.

## Usage

```lua
local ComponentManager = require(Framework.Shared.ComponentManager)

ComponentManager.Load(script.Components)
```

Folder structure:

```text
Components
├── Coin.lua
├── NPC.lua
├── Interactable.lua
└── ...
```

Each component module must define a unique `Tag` matching a `CollectionService` tag.

---

## Methods

### `ComponentManager.Load(folder: Folder)`

Loads all component modules inside the provided folder.

For each module:

- Existing tagged instances are initialized immediately.
- New tagged instances are initialized automatically.
- Removed tagged instances are destroyed automatically.

#### Parameters

| Name | Type | Description |
|--------|--------|-------------|
| `folder` | `Folder` | Folder containing component modules. |

#### Example

```lua
local Components = script.Components

ComponentManager.Load(Components)
```

---

## Component Module

A component module represents the behavior for a specific `CollectionService` tag.

### Requirements

Every component module should contain:

- `Tag` property
- `new(instance)` constructor
- `Destroy()` method

---

### Example Component

```lua
--// Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--// Variables
local Framework = ReplicatedStorage.Framework
local Utils = Framework.Utils

--// Modules
local Janitor = require(Utils.Janitor)

--// Component
local Component = {
	Tag = "Coin"
}

Component.__index = Component

function Component.new(instance: Instance)
	local self = setmetatable({}, Component)

	self.Instance = instance
	self.Janitor = Janitor.new()

	print("Component created:", instance.Name)

	return self
end

function Component:Destroy()
	print("Component destroyed:", self.Instance.Name)

	self.Janitor:Destroy()
end

return Component
```

---

## Lifecycle

### Creation

When an instance receives the component's tag:

```lua
CollectionService:AddTag(part, "Coin")
```

The manager automatically calls:

```lua
Component.new(part)
```

---

### Cleanup

When the tagged instance is removed:

```lua
part:Destroy()
```

The manager automatically calls:

```lua
Component:Destroy()
```

---

## Notes
- Components are instantiated for all existing tagged instances during loading.
- Components are instantiated automatically for future tagged instances.
- Components should clean up all connections, instances, and resources inside `Destroy()`
- Studio warnings will be printed for tags that do not have a matching component module.
