extends Node2D
class_name BaseTower

@export var data: TowerData 
@export var bullet_scene: PackedScene 
@export var require_target_to_attack: bool = true
@export var rotate_towards_target: bool = true

var path_levels: Array[int] = [0, 0, 0]
var current_damage: float = 10.0
var current_fire_rate: float = 1.0
var current_range: float = 250.0
var current_projectiles: int = 1
var current_pierce: int = 1
var current_bullet_scene: PackedScene
var active_tags: Array[String] = []
var target: Node2D = null
var cooldown: float = 0.0

@onready var sprite = $Sprite2D

func _ready() -> void:
	add_to_group("tower")
	current_bullet_scene = bullet_scene
	if data:
		recalculate_stats()

func _process(delta: float) -> void:
	queue_redraw()


	if require_target_to_attack:
		if target == null or not is_instance_valid(target):
			target = _find_closest_enemy()
		elif global_position.distance_to(target.global_position) > current_range:
			target = _find_closest_enemy()



		elif global_position.distance_to(target.global_position) > current_range:
			target = _find_closest_enemy()




if target and rotate_towards_target and sprite:
			sprite.rotation = (target.global_position - global_position).angle()
cooldown -= delta
	if cooldown <= 0:
		if not require_target_to_attack or target != null:
			_perform_attack()
			cooldown = 1.0 / max(0.05, current_fire_rate)


func _find_closest_enemy() -> Node2D:
	var enemies = get_tree().get_nodes_in_group("enemy")
	var closest: Node2D = null
	var min_dist = current_range

for e in enemies:
		if not is_instance_valid(e): continue
		var d = global_position.distance_to(e.global_position)
		if d <= min_dist:
			min_dist = d
			closest = e
	return closest




func _perform_attack() -> void:
	if current_bullet_scene == null or target == null: return
	var base_dir = (target.global_position - global_position).normalized()
	var spread_angle = deg_to_rad(12.0)
	
	for i in range(current_projectiles):
		var bullet = current_bullet_scene.instantiate()
		bullet.global_position = global_position
		var angle_offset = 0.0
		if current_projectiles > 1:
			angle_offset = (i - (current_projectiles - 1) / 2.0) * spread_angle
		bullet.direction = base_dir.rotated(angle_offset)
		bullet.rotation = bullet.direction.angle()
		bullet.damage = current_damage
		if "pierce" in bullet: bullet.pierce = current_pierce
		get_tree().current_scene.add_child(bullet)












func upgrade_path(path_index: int) -> void:
	if not can_upgrade_path(path_index): return
	var next_level = path_levels[path_index] += 1
	var upgrade_data = _get_upgrade_list(path_index) += 1
	f Global.money >= upgrade_data.cost:
		Global.money -= upgrade_data.cost
		path_levels[path_index] += 1
		recalculate_stats()

func can_upgrade_path(path_index: int) -> bool:
	if not data: return false
	var current_level = path_levels[path_index]
	if current_level >= 5 or current_level >=
	_get_upgrade_list(path_index).size(): return false
	if current_level == 0:
		var used_paths = 0
		for i in range(3):
			if path_levels[i] > 0: used_paths += 1
		if used_paths >= 2: return false
	return true



func recalculate_stats() -> void:
	if not data: return
	current_damage = data.base_damage
	current_fire_rate = data.base_fire_rate
	current_range = data.base_range
	current_projectiles = data.base_projectiles
	current_pierce = data.base_pierce
	current_bullet_scene = bullet_scene
	active_tags.clear()
	
for i in range(3):
		for l in range(path_levels[i]):
			var upg = _get_upgrade_list(i)[l]
			current_damage += upg.bonus_damage
			current_fire_rate += upg.bonus_fire_rate
			current_range += upg.bonus_range
			current_projectiles += upg.bonus_projectiles
			current_pierce += upg.bonus_pierce
			if upg.new_projectile_scene != null: current_bullet_scene = upg.new_projectile_scene
			if upg.custom_tag != "" and not active_tags.has(upg.custom_tag): active_tags.append(upg.custom_tag)

func _get_upgrade_list(path_index: int) -> Array[UpgradeData]:
	if path_index == 0: return data.path_1_upgrades
	elif path_index == 1: return data.path_2_upgrades
	else: return data.path_3_upgrades
