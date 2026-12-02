class_name Inimigo
extends RefCounted

var nome: String
var vida: int
var estamina: int
var magias: Array

func _init(inimigo:String) -> void:
	nome = inimigo
	vida = Inimigos.inim[inimigo]["vida"]
	estamina = Inimigos.inim[inimigo]["estâmina"]
	magias = Inimigos.inim[inimigo]["magias"].duplicate()
	
