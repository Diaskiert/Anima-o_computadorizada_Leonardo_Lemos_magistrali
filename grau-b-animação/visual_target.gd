extends Node3D

@export var health: float

func take_damage(damage: float):
	print(self.name + ": OUCH! I took " +str(damage) + " damage!" )
	health -= damage
	detect_health()

func detect_health():
	print("my health is at " + str(health))
	if health <= 0:
		self.queue_free()
		print("Blegh... X-X")
