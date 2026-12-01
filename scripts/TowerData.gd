extends Resource
class_name TowerData

@export_group("Base Stats")
@export var tower_name: String = "Башня"
@export var base_damage: float = 10.0
@export var base_fire_rate: float = 1.0
@export var base_range: float = 250.0
@export var base_projectiles: int = 1
@export var base_pierce: int = 1

@export_group("Upgrade Paths")
@export var path_1_upgrades: Array[UpgradeData] = []
@export var path_2_upgrades: Array[UpgradeData] = []
@export var path_3_upgrades: Array[UpgradeData] = []
