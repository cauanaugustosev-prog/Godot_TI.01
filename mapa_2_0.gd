extends Node3D

@export var velocidade: float = 3
@export var comprimento_mapa: float = 5.9888
@onready var mapas = [$Map1, $Map2, $Map3]

var modelos: Array = []
var limite: float

func _ready():
	limite = mapas[0].position.z + comprimento_mapa

	# Guarda cópias dos três modelos para os sorteios.
	for mapa in mapas:
		modelos.append(mapa.duplicate())

func _process(delta):
	for mapa in mapas:
		mapa.position.z += velocidade * delta

	for i in range(mapas.size()):
		var mapa = mapas[i]

		if mapa.position.z >= limite:
			var indice = randi_range(0, modelos.size() - 1)
			var novo = modelos[indice].duplicate() as Node3D

			add_child(novo)
			novo.position = mapa.position
			novo.position.z -= comprimento_mapa * mapas.size()

			mapas[i] = novo
			mapa.queue_free()

func _exit_tree():
	for modelo in modelos:
		modelo.free()
