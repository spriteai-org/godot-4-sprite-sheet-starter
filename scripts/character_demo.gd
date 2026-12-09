extends Node2D

const PACKS = [
	preload("res://resources/pixel-wren.tres"),
	preload("res://resources/wren.tres"),
	preload("res://resources/slime.tres"),
	preload("res://resources/goblin.tres"),
]
const NAMES = ["Pixel Wren", "Wren", "Slime", "Goblin"]

@onready var sprite: AnimatedSprite2D = $Character
@onready var character_name: Label = $CharacterName
@onready var motion_name: Label = $MotionName

var pack_index := 0
var motion_index := 0
var motions: PackedStringArray


func _ready() -> void:
	_select_character(0)


func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or event.is_echo() or not event.is_pressed():
		return
	match event.keycode:
		KEY_LEFT:
			_select_character(pack_index - 1)
		KEY_RIGHT:
			_select_character(pack_index + 1)
		KEY_UP:
			_select_motion(motion_index - 1)
		KEY_DOWN, KEY_SPACE:
			_select_motion(motion_index + 1)
		_:
			return
	get_viewport().set_input_as_handled()


func _select_character(index: int) -> void:
	pack_index = wrapi(index, 0, PACKS.size())
	sprite.stop()
	sprite.sprite_frames = PACKS[pack_index]
	motions = sprite.sprite_frames.get_animation_names()
	character_name.text = NAMES[pack_index]
	_select_motion(maxi(0, motions.find("walk")))


func _select_motion(index: int) -> void:
	motion_index = wrapi(index, 0, motions.size())
	var motion := StringName(motions[motion_index])
	var frame_size := sprite.sprite_frames.get_frame_texture(motion, 0).get_size()
	var factor := maxf(1.0, floorf(192.0 / maxf(frame_size.x, frame_size.y)))
	sprite.scale = Vector2.ONE * factor
	sprite.offset = Vector2(0.0, -frame_size.y * 0.5)
	sprite.stop()
	sprite.play(motion)
	motion_name.text = "%s  ·  %d / %d" % [
		String(motion).capitalize(), motion_index + 1, motions.size()
	]
