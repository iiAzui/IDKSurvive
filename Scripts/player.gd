extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var RulerSpeed = 5

var swingruler = false

func _ready():
	match Global.Player:
		"Bob":
			Global.currentweapons[0] = "Ruler"
			
func _physics_process(delta: float) -> void:
	var xdirection := Input.get_axis("left", "right")
	if xdirection:
		velocity.x = xdirection * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	var ydirection := Input.get_axis("up", "down")
	if ydirection:
		velocity.y = ydirection * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)


	if swingruler == true:
		$Ruler.rotation_degrees = move_toward($Ruler.rotation_degrees, 45, RulerSpeed)
		if $Ruler.rotation_degrees == 45:
			swingruler = false
			await get_tree().create_timer(0.3).timeout
			$Ruler.rotation_degrees = -45
	move_and_slide()


func _on_ruler_timer_timeout() -> void:
	if "Ruler" in Global.currentweapons:
		swingruler = true
