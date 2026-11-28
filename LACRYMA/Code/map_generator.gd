class_name MapGenerator
extends RefCounted

static func generate(starting_level: int = 9, max_per_layer: int = 4, x_spacing: float = 210.0, y_spacing: float = 120.0) -> Array[Array]:
	var layers: Array[Array] = []
	
	for i in range(starting_level):
		var current_level := starting_level - i
		var current_layer: Array = []
		
		var target_count: int
		if i == 0 or i == starting_level - 1:
			target_count = 1
		else:
			var prev_size: int = layers[i - 1].size()
			if prev_size == 1:
				target_count = randi_range(2, 3)
			elif prev_size >= max_per_layer:
				target_count = randi_range(2, 3)
			else:
				target_count = clampi(prev_size + randi_range(-1, 1), 2, max_per_layer)
				
		for j in range(target_count):
			var node := MapNode.new()
			node.layer_index = i
			node.column = j
			node.combat_level = current_level
			current_layer.append(node)
			
		if i > 0:
			_connect_layers(layers[i - 1], current_layer, i - 1, starting_level - 1)
			
		layers.append(current_layer)
		
	_calculate_positions(layers, x_spacing, y_spacing)
	return layers

static func _connect_layers(prev_layer: Array, current_layer: Array, step_index: int, total_steps: int) -> void:
	for i in range(prev_layer.size()):
		var ratio := float(i) / maxi(1, prev_layer.size() - 1)
		var target_idx := roundi(ratio * (current_layer.size() - 1))
		_add_edge(prev_layer[i], current_layer[target_idx], step_index, total_steps)
		
		if randf() < 0.45 and current_layer.size() > 1:
			var offset := 1 if randf() > 0.5 else -1
			var extra_idx := clampi(target_idx + offset, 0, current_layer.size() - 1)
			_add_edge(prev_layer[i], current_layer[extra_idx], step_index, total_steps)

	# Ensure every node in current_layer has at least one incoming edge
	for j in range(current_layer.size()):
		var has_parent := false
		for p_node in prev_layer:
			for edge in p_node.outgoing_edges:
				if edge.target_node == current_layer[j]:
					has_parent = true
					break
		if not has_parent:
			var parent_idx := clampi(j, 0, prev_layer.size() - 1)
			_add_edge(prev_layer[parent_idx], current_layer[j], step_index, total_steps)

static func _add_edge(from_node: MapNode, to_node: MapNode, step_index: int, total_steps: int) -> void:
	for existing in from_node.outgoing_edges:
		if existing.target_node == to_node:
			return
			
	var progress := float(step_index) / maxi(1.0, float(total_steps - 1))
	var reward_count := 1
	if progress >= 0.66:
		reward_count = 3
	elif progress >= 0.33:
		reward_count = 2
		
	var edge := MapEdge.new()
	edge.target_node = to_node
	edge.rewards = _roll_rewards(reward_count, from_node.outgoing_edges)
	from_node.outgoing_edges.append(edge)

static func _roll_rewards(count: int, sibling_edges: Array[MapEdge]) -> Array[int]:
	var bundle: Array[int] = []
	
	for attempt in range(5):
		bundle.clear()
		for k in range(count):
			var picked: Manage.RewardType = Manage.RewardType.values().pick_random()
			bundle.append(picked)
		bundle.sort()
		
		var is_duplicate := false
		for sibling in sibling_edges:
			if sibling.rewards == bundle:
				is_duplicate = true
				break
		if not is_duplicate:
			break
			
	return bundle

static func _calculate_positions(layers: Array[Array], x_spacing: float, y_spacing: float) -> void:
	for i in range(layers.size()):
		var layer: Array = layers[i]
		var total_height := (layer.size() - 1) * y_spacing
		for j in range(layer.size()):
			var x := i * x_spacing + randf_range(-10.0, 10.0)
			var y := (j * y_spacing) - (total_height / 2.0) + randf_range(-10.0, 10.0)
			layer[j].position = Vector2(x, y)
