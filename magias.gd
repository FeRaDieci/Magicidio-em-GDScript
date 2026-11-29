extends Node

var magias_texto = FileAccess.get_file_as_string("res://Arquivos-JSON/magias.json")
var ma = JSON.parse_string(magias_texto)
