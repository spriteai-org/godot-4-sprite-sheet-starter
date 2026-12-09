extends SceneTree
## Run after import with godot --headless --path . --script scripts/smoke_test.gd.

var failures := 0


func _initialize() -> void:
	call_deferred("_test")


func _expect(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error(message)


func _key(demo: Node, keycode: Key) -> void:
	var event := InputEventKey.new()
	event.keycode = keycode
	event.pressed = true
	demo._unhandled_input(event)


func _test() -> void:
	var packs: Array = JSON.parse_string(
		FileAccess.get_file_as_string("res://assets/sprites/index.json")
	)
	var scene: PackedScene = load("res://scenes/demo.tscn")
	var demo := scene.instantiate()
	root.add_child(demo)
	await process_frame
	var sprite: AnimatedSprite2D = demo.get_node("Character")
	var title: Label = demo.get_node("CharacterName")
	_expect(sprite.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "The sprite must use nearest filtering")
	_expect(ProjectSettings.get_setting("rendering/textures/canvas_textures/default_texture_filter") == 0, "Project default filtering")
	_expect(ProjectSettings.get_setting("rendering/2d/snap/snap_2d_transforms_to_pixel"), "Transform pixel snap")
	_expect(ProjectSettings.get_setting("rendering/2d/snap/snap_2d_vertices_to_pixel"), "Vertex pixel snap")

	var checked_frames := 0
	for pack in packs:
		_expect(title.text == pack["name"], "Right arrow must advance to " + pack["name"])
		var sprite_frames := sprite.sprite_frames
		_expect(sprite_frames.get_animation_names().size() == pack["moves"].size(), "All pack animations are available")
		for move in pack["moves"]:
			var name := StringName(move["move"])
			var atlas_path := "res://assets/sprites/%s/%s.json" % [pack["id"], name]
			var atlas: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(atlas_path))
			var frames: Array = atlas["frames"].values()
			_expect(sprite_frames.get_frame_count(name) == move["frames"], "Frame count for " + String(name))
			_expect(sprite_frames.get_animation_loop(name) == (name not in [&"jump", &"attack"]), "Animation loop setting")
			var speed := sprite_frames.get_animation_speed(name)
			_expect(is_equal_approx(speed, 1000.0 / float(move["ms"])), "Animation FPS")
			for index in range(frames.size()):
				var texture := sprite_frames.get_frame_texture(name, index) as AtlasTexture
				var source: Dictionary = frames[index]["frame"]
				var region := Rect2(source["x"], source["y"], source["w"], source["h"])
				_expect(texture.region == region and texture.filter_clip, "Frame region must match the atlas")
				_expect(texture.atlas.get_width() >= region.end.x and texture.atlas.get_height() >= region.end.y, "Frame is inside its texture")
				var duration := 1000.0 * sprite_frames.get_frame_duration(name, index) / speed
				_expect(is_equal_approx(duration, float(frames[index]["duration"])), "Frame duration in milliseconds")
				checked_frames += 1
		if pack["moves"].size() > 1:
			var current := sprite.animation
			_key(demo, KEY_SPACE)
			_expect(sprite.animation != current and sprite.is_playing(), "Space switches to a playing motion")
			_key(demo, KEY_UP)
			_expect(sprite.animation == current, "Up switches back to the previous motion")
			_key(demo, KEY_DOWN)
			_expect(sprite.animation != current, "Down advances to the next motion")
		_key(demo, KEY_RIGHT)

	_expect(title.text == packs[0]["name"], "Character list wraps to the first pack")
	_key(demo, KEY_LEFT)
	_expect(title.text == packs[-1]["name"], "Left arrow wraps to the last pack")
	print("Checked %d packs and %d frames with %d failures." % [packs.size(), checked_frames, failures])
	quit(1 if failures > 0 else 0)
