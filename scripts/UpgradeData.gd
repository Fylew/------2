extends Resource
class_name UpgradeData

@export_group("Visuals")
@export var upgrade_name: String = "Улучшение"
@export var description: String = ""
@export var icon: Texture2D

@export_group("Economy")
@export var cost: int = 50

@export_group("Base Stat Bonuses")
@export var bonus_damage: float = 0.0
@export var bonus_fire_rate: float = 0.0
@export var bonus_range: float = 0.0

@export_group("Special Mechanics")
@export var bonus_projectiles: int = 0
@export var bonus_pierce: int = 0
@export var bonus_slow_power: float = 0.0
@export var bonus_slow_duration: float = 0.0
@export var new_projectile_scene: PackedScene
@export var custom_tag: String = ""
