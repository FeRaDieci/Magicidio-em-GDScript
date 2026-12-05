class_name Inimigo
extends RefCounted

var nome: String
var vida : int
var vida_max : int
var estamina: int
var estamina_max: int
var magias: Array
var iniciativa := 0

func _init(inimigo:String) -> void:
	nome = inimigo
	vida = Inimigos.inim[inimigo]["vida"]
	vida_max = Inimigos.inim[inimigo]["vida"]
	estamina = Inimigos.inim[inimigo]["estâmina"]
	estamina_max = Inimigos.inim[inimigo]["estâmina"]
	magias = Inimigos.inim[inimigo]["magias"].duplicate()
	
func rolar_iniciativa():
	iniciativa = randi_range(1, 100)
