---@class PMCompoundEntityUtility : event_handler
local compound_util = {}
compound_util.events = {}--[[@as event_handler.events]]

---@alias unit_number uint64
---@alias object_registration uint64

---@class CompoundInfo
---@field entities table<object_registration,LuaEntity>
---@field surface LuaSurface
---@field position MapPosition

---@class (partial) PeriodicStorage
---@field compound_entities table<object_registration, CompoundInfo>

--MARK: Validation

local belt_type_types = {
	["linked-belt"] = true,
	["loader"] = true,
	["loader-1x1"] = true,
	["underground-belt"] = true,
}

local true_or_nil = {
	["boolean"] = true,
	["nil"] = true,
}

---@type table<defines.inventory,true>
local valid_inventory_index = {}
for _, inv in pairs(defines.inventory) do
	valid_inventory_index[inv] = true
end

---@param msg string
---@param entity data.EntityName
---@param index integer
---@param placement PlacementData
---@return never
local function placement_error_v(msg, entity, index, placement)
	error(msg..": "..entity.." ["..index.."]-> "..serpent.block(placement), 2)
end

---@class PlacementProxyValidationBuffer
---@field target defines.inventory
---@field target_index uint
---@field source_placement PlacementData
---@field source_index uint
---@field source_entity data.EntityName

---@param proxy_buffer PlacementProxyValidationBuffer
---@param target_entity LuaEntityPrototype
local function validate_proxy_target(proxy_buffer, target_entity)

	if target_entity.type == "proxy-container" then
		placement_error_v("Proxy index, '"..target_entity.name.."' ["..proxy_buffer.target_index.."], is a proxy container. They cannot be chained",
			proxy_buffer.source_entity, proxy_buffer.source_index, proxy_buffer.source_placement
		)
	end

	local is_inv = target_entity.get_inventory_size(proxy_buffer.target, "normal")
	if not is_inv then
		placement_error_v("Proxy target must be for a valid inventory index on the target entity, '"..target_entity.name.."'",
			proxy_buffer.source_entity, proxy_buffer.source_index, proxy_buffer.source_placement
		)
	end
end

compound_util.map = prototypes.mod_data["pm-compound-entity-placement"]--[[@as LuaModData<PMCompoundEntityPlacementData>]].data

for entity_name, placement_array in pairs(compound_util.map) do
	if not prototypes.entity[entity_name] then
		log("PMMultiEnergySourceModData contained an entry for a non-existent entity: "..entity_name)
		compound_util.map[entity_name] = nil
		goto continue
	end

	---@type table<uint, PlacementProxyValidationBuffer?>
	local proxy_buffer_map = {}
	---@type {entity:LuaEntityPrototype, placement:PlacementData}[]
	local entity_buffer = {}

	---@type BeltConnectionType?
	local linked_type
	---@type int?
	local linked_source_index
	---@type PlacementData?
	local linked_source_placement
	for index, placement in pairs(placement_array) do
		local placement_error = function (msg)
			return placement_error_v(msg, entity_name, index, placement)
		end

		if not PM.validate.uint(index - 1) then
			placement_error("The array of placement data had an invalid key")
		elseif not type(placement) == "table" then
			placement_error("A non-table entry was found within the array of placement data")
		end

		if not PM.validate.mapposition(placement.position) then
			placement_error("A valid placement position must be defined")
		end
		---@diagnostic disable-next-line: param-type-mismatch
		if not PM.validate.int_range(placement.direction, defines.direction.north, defines.direction.south * 2 - 1) then
			placement_error("A valid placement direction must be defined")
		end

		local placed_entity = prototypes.entity[placement.entity_name]
		if not placed_entity then
			placement_error("The placement entry was for an entity that does not exist")
		end

		if placement.belt_type and not belt_type_types[placed_entity.type] then
			placement_error("The placement entry had a belt type for an entity type that doesn't support it")
		elseif placement.belt_type and placement.belt_type ~= "input" and placement.belt_type ~= "output" then
			placement_error("Invalid value for belt_type")
		end

		if placement.proxy_target then
			if placed_entity.type ~= "proxy-container" then
				placement_error("Non-proxy containers cannot have a proxy target")
			end

			local proxy_index = placement.proxy_index or index + 1
			if not PM.validate.uint(proxy_index) then
				placement_error("Proxy index needs to be a uint")
			end
			if not placement_array[proxy_index] then
				placement_error("Proxy index needs to be within the array")
			end
			if not valid_inventory_index[placement.proxy_target] then
				placement_error("Proxy target must be a valid inventory index")
			end

			local proxy_buffer = {
				target = placement.proxy_target,
				target_index = index,
				source_placement = placement,
				source_index = index,
				source_entity = placement.entity_name,
			}

			if proxy_index < index then
				local target_placement = placement_array[proxy_index]
				local target_entity = prototypes.entity[target_placement.entity_name]
				validate_proxy_target(proxy_buffer, target_entity)
			else
				proxy_buffer_map[proxy_index] = proxy_buffer
			end
		end

		local proxy_buffer = proxy_buffer_map[index]
		proxy_buffer_map[index] = nil
		if proxy_buffer then
			validate_proxy_target(proxy_buffer, placed_entity)
		end

		if not true_or_nil[type(placement.is_fluid)] then
			placement_error("is_fluid needs to be a boolean")
		elseif not true_or_nil[type(placement.is_linked_belt)] then
			placement_error("is_linked_belt needs to be a boolean")
		-- elseif not true_or_nil[type(placement.is_hidden_surface)] then
		-- 	placement_error("is_hidden_surface needs to be a boolean")
		end

		if placed_entity.type == "linked-belt" or placement.is_linked_belt then
			if placed_entity.type ~= "linked-belt" or not placement.is_linked_belt then
				placement_error("A placed entity of type 'linked-belt' must set is_linked_belt to true")
			end
		end

		if placement.is_linked_belt then
			if not placement.belt_type then
				placement_error("A linked belt must define the belt type")
			end
			if linked_type then
				if linked_type == placement.belt_type then
					placement_error("Two linked belts must of different belt types to connect")
				end
				linked_type = nil
				linked_source_index = nil
				linked_source_placement = nil
			else
				linked_type = placement.belt_type
				linked_source_index = index
				linked_source_placement = placement
			end
		end
	end

	local _, unused_proxy = next(proxy_buffer_map)
	if unused_proxy then
		placement_error_v("Proxy in buffer was not used?",
			unused_proxy.source_entity, unused_proxy.source_index, unused_proxy.source_placement
		)
	end

	if linked_type then
		assert(linked_source_index and linked_source_placement)
		placement_error_v("There must be an even number of linked belts so they can all be connected", 
			entity_name, linked_source_index, linked_source_placement
		)
	end

	::continue::
end

--MARK: Placement

---@param entity LuaEntity
---@param placement_list PlacementData[]
---@return table<object_registration, LuaEntity>
---@return LuaEntity?
function compound_util.place(entity, placement_list)
	local surface = entity.surface
	local force = entity.force
	local position = entity.position
	local quality = entity.quality

	local main_reg = script.register_on_object_destroyed(entity)
	---@type table<uint64, LuaEntity>
	local entities = {
		[main_reg] = entity
	}
	local compound_data = {
		entities = entities,
		surface = surface,
		position = position,
	}
	storage.compound_entities[main_reg] = compound_data

	---@type table<uint, LuaEntity>
	local entity_buffer = {}

	---@type LuaEntity?
	local last_fluid_entity
	---@type LuaEntity?
	local linked_belt_entity
	---@type {source:LuaEntity,target:defines.inventory}[]
	local proxy_buffer = {}

	for cur_index, placement_info in pairs(placement_list) do
		local cur_position = PM.add_vector(position, placement_info.position)
		local cur_entity = surface.create_entity({
			name = placement_info.entity_name,
			position = cur_position,
			direction = placement_info.direction,
			quality = quality,
			force = force,
			cause = entity, -- :shrug:, might as well.
			type = placement_info.belt_type,
		})
		if not cur_entity then
			error("Creation of compound entity failed")
		end
		local reg_id = script.register_on_object_destroyed(cur_entity)

		if placement_info.is_linked_belt then
			if not linked_belt_entity then
				linked_belt_entity = cur_entity
			else
				linked_belt_entity.connect_linked_belts(cur_entity)
				linked_belt_entity = nil
			end
		end

		if placement_info.proxy_target then
			local proxy_index = placement_info.proxy_index or cur_index + 1
			if proxy_index < cur_index then
				local target_entity = entity_buffer[proxy_index]
				cur_entity.proxy_target_entity = target_entity
				cur_entity.proxy_target_inventory = placement_info.proxy_target
			else
				proxy_buffer[proxy_index] = {
					source = cur_entity,
					target = placement_info.proxy_target
				}
			end
		elseif proxy_buffer[cur_index] then
			local proxy_source = proxy_buffer[cur_index]
			proxy_buffer[cur_index] = nil
			local source_entity = proxy_source.source
			source_entity.proxy_target_entity = cur_entity
			source_entity.proxy_target_inventory = proxy_source.target
		end

		if placement_info.is_fluid then
			if last_fluid_entity then
				last_fluid_entity.add_fluid_box_linked_connection(2, cur_entity, 1)
			end
			last_fluid_entity = cur_entity
		end

		entities[reg_id] = cur_entity
		entity_buffer[cur_index] = entity
		storage.compound_entities[reg_id] = compound_data
	end

	return entities, last_fluid_entity
end

-- MARK: Event Plumbing
function compound_util.events.on_object_destroyed(event)
	local data = storage.compound_entities[event.registration_number]
	if not data then return end

	for reg_id, entity in pairs(data.entities) do
		storage.compound_entities[reg_id] = nil
		if not entity.valid then goto continue end

		-- Spill any contents
		for i = 1, entity.get_max_inventory_index() do
			local inv = entity.get_inventory(i--[[@as defines.inventory]])
			if inv then
				data.surface.spill_inventory{
					inventory = inv,
					position = data.position,
					allow_belts = false,
					enable_looted = true,
				}
			end
		end

		entity.destroy()
		::continue::
	end
end

local function setup_storage()
	storage.compound_entities = storage.compound_entities or {}
end

compound_util.on_init = setup_storage
compound_util.on_configuration_changed = setup_storage

return compound_util