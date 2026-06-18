extends CanvasLayer

var tempo_decorrido: float = 0.0

func _process(delta):
	tempo_decorrido += delta
	var minutos = int(tempo_decorrido) / 60
	var segundos = int(tempo_decorrido) % 60
	$TimerLabel.text = "%02d:%02d" % [minutos, segundos]
