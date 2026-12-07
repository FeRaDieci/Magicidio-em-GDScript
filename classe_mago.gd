class_name Mago
extends RefCounted

var vida := 100
var vida_max := 100
var mana := 80
var mana_max := 80
var nome: String
var estado_magias := {}
var iniciativa := 0
var defensiva_ativa := ""
var valor_defensiva : int
var validades_efeitos := []
var efeitos := []

func _init(parametro_nome: String) -> void:
	nome = parametro_nome
	for magia in Magias.ma:
		estado_magias[magia] = {"desbloqueada": Magias.ma[magia]["inicial"], "equipada": Magias.ma[magia]["inicial"]}


func meditar() -> String:
	if mana == mana_max:
		return nome + " tentou meditar, mas a mana já está totalmente recarregada."
	var recuperada := randi_range(1, 20)
	if mana + recuperada > mana_max:
		mana = mana_max
		return nome + " meditou e recarregou a mana completamente."
	else:
		mana += recuperada
		return nome + " meditou e recuperou " + str(recuperada) + " de mana."

func rolar_iniciativa():
	iniciativa = randi_range(1, 100)
