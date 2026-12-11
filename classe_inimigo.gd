class_name Inimigo
extends RefCounted

var nome: String
var vida : int
var vida_max : int
var mana: int
var mana_max: int
var ataques: Array
var tipo : String
var iniciativa := 0
var defensiva_ativa := ""
var valor_defensiva : int
var validades_efeitos := []
var efeitos := []

func _init(inimigo:String) -> void:
	nome = inimigo
	vida = Inimigos.inim[inimigo]["vida"]
	vida_max = Inimigos.inim[inimigo]["vida"]
	mana = Inimigos.inim[inimigo]["estâmina"]
	mana_max = Inimigos.inim[inimigo]["estâmina"]
	ataques = Inimigos.inim[inimigo]["ataques"].duplicate()
	tipo = Inimigos.inim[inimigo]["tipo"]
	
func descansar() -> String:
	
	var recuperada := randi_range(1, 20)
	if mana + recuperada > mana_max:
		mana = mana_max
		
	else:
		mana += recuperada
	
	if tipo == "Mago":
		return "%s fez uma breve pausa para meditar..." % nome
		
	elif tipo == "Máquina":
		return "%s fez uma breve pausa para recarregar um pouco da energia de suas células mágicas..." % nome
		
	else: # se o tipo for "Criatura" ou "Não-Mago"
		return "%s fez uma breve pausa para descansar um pouco..." % nome
	
func rolar_iniciativa():
	iniciativa = randi_range(1, 100)
