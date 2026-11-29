extends Node

var inimigos_texto = FileAccess.get_file_as_string("res://Arquivos-JSON/inimigos.json")
var inim = JSON.parse_string(inimigos_texto)
