class_name Inimigo
extends RefCounted

var nome: String
var vida: int
var estâmina: int
var magias: Array

func _init(dados: Dictionary) -> void:
	nome = dados["nome"]
	vida = int(dados["vida"])
	estâmina = int(dados["estâmina"])
	magias = dados["magias"].duplicate()
