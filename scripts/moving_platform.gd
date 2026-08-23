extends AnimatableBody2D

@export var percurso := 40.0
@export var velocidade := 30.0

var origem: Vector2
var avanco := 0.0

func _ready() -> void:
    origem = position

func _physics_process(delta: float) -> void:
    avanco += delta * velocidade
    position.x = origem.x + sin(avanco / percurso) * percurso
