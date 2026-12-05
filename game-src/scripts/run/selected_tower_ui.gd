extends VBoxContainer

@onready var damage_val: Label = $Damage/Value
@onready var fire_rate_val: Label = $FireRate/Value
@onready var range_val: Label = $Range/Value

func _on_selected_tower_update(has_selected_tower: bool, tower: Control) -> void:
	if has_selected_tower:
		_update_stat_display(tower)
		show()
	else:
		hide()

func _update_stat_display(tower: Control) -> void:
	damage_val.text = str(tower.damage)
	fire_rate_val.text = str(tower.fire_rate)
	range_val.text = str(tower.range)
