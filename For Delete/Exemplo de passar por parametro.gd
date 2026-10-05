extends Node
@export var numeroai = 1
@export var textoai:String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	chamar(int(numeroai),String(textoai))
	print("eu deveria vir primeiro")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func chamar(numero: int,text: String):
	print("chamou")
	numero *= 2
	print(numero)
	print(text)
	chamar2()
	pass
func chamar2():
	print("chamou o 2")
	pass
