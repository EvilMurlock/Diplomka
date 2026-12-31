extends Resource
class_name Attack_Data

var attacker:CharacterId = null
@export var damage:float = 0
@export var hitstop:float = 0
@export var knockback:float = 0

func Attack_Data(_attacker:Node, _damage:float, _hitstop:float, _knockback:float):
	attacker = _attacker
	damage = _damage
	hitstop = _hitstop
	knockback = _knockback
