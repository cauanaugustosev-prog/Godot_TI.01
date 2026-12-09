
extends Node3D

@export var velocidade: float = 6.0
@export var comprimento_mapa: float = 5.97
@export var espacamento_z: float = 3.5

@onready var mapas = [$Map1, $Map2, $Map3]

var modelos: Array = []
var posicoes_x: Array = []
var posicoes_y: Array = []

var limite: float


func _ready() -> void:

	limite = mapas[0].position.z + comprimento_mapa

	# Guarda os modelos e suas compensações individuais.
	for mapa in mapas:

		modelos.append(mapa.duplicate())

		posicoes_x.append(mapa.position.x)
		posicoes_y.append(mapa.position.y)


func _process(delta: float) -> void:

	# Movimento original no eixo Z positivo.
	for mapa in mapas:
		mapa.position.z += velocidade * delta

	for i in range(mapas.size()):

		var mapa = mapas[i]

		if mapa.position.z >= limite:

			# Sorteia o próximo modelo.
			var indice = randi_range(0, modelos.size() - 1)

			var novo = modelos[indice].duplicate() as Node3D

			add_child(novo)

			# Recupera a compensação individual do modelo.
			novo.position.x = posicoes_x[indice]
			novo.position.y = posicoes_y[indice]

			# Mantém o reposicionamento original no Z.
			novo.position.z = mapa.position.z - espacamento_z * mapas.size()

			mapas[i] = novo

			mapa.queue_free()


func _exit_tree() -> void:

	for modelo in modelos:
		modelo.free()
