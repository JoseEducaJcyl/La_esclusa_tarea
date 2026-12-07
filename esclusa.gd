extends Node2D

var activaciones: int = 0
var baterias: int = 0
var terminado: bool = false

func _ready() -> void:
	for bateria: Area2D in [$BateriaA, $BateriaB, $BateriaC, $BateriaD]:
		bateria.body_entered.connect(_recoger_bateria.bind(bateria))
	$Dron/AreaDeteccion.body_entered.connect(_on_dron_tocado)	
	$Salida.body_entered.connect(_on_salida_body_entered)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reiniciar"):
		get_tree().reload_current_scene()

func _on_sensor_body_entered(cuerpo: Node2D) -> void:
	if (baterias == 4):
		activaciones += 1
		$Puerta/Forma.set_deferred("disabled", true)
		$Puerta.hide()
		$Estado.text = "%s ha activado el sensor." % cuerpo.name
		_actualizar_marcador()
	else:
		$Estado.text = "Te faltan baterías. Recógelas y vuelve a entrar."
		return 	

func _recoger_bateria(_cuerpo: Node2D, bateria: Area2D) -> void:
	bateria.queue_free()
	baterias += 1
	$Estado.text = "Batería recogida."
	_actualizar_marcador()

func _on_salida_body_entered(_cuerpo: Node2D) -> void:
	terminado = true
	$Jugador.rapidez = 0
	$Estado.text = "Entrega completada. Pulsa R para repetir."

func _actualizar_marcador() -> void:
	$Marcador.text = "Baterías %d/4     ·     Activaciones %d" % [baterias, activaciones]

func _on_dron_tocado(cuerpo: Node2D) -> void:
	if terminado or cuerpo.name != "Jugador":
		return
	perder_partida()
	
func perder_partida() -> void:
	if terminado:
		return
	terminado = true
	$Estado.text = "¡Te ha tocado el dron! Has perdido. Pulsa R para reiniciar."
	$Jugador.rapidez = 0
	
