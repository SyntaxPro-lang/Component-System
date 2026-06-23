local ComponentManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")

local Framework = ReplicatedStorage.Framework
local Utils = Framework.Utils
local Shared = Framework.Shared

local Loader = require(Utils.Loader)

function ComponentManager.Load(folder: Folder)
	if game:GetService("RunService"):IsStudio() then
		for i, tag in CollectionService:GetAllTags() do
			if folder:FindFirstChild(tag) then
				continue
			end
			warn(tag, "does not have a component module")
		end
	end
	for i, v in folder:GetChildren() do
		local Module = require(v)
		if Module.Tag == nil then continue end
		for i, component in CollectionService:GetTagged(Module.Tag) do
			Module.new(component)
		end
		CollectionService:GetInstanceAddedSignal(Module.Tag):Connect(function(addedComponent)
			Module.new(addedComponent)
		end)
		CollectionService:GetInstanceRemovedSignal(Module.Tag):Connect(function(removedComponent)
			Module:Destroy(removedComponent)
		end)
	end
end

return ComponentManager
