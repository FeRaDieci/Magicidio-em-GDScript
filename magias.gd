extends Node

var magias_texto = FileAccess.get_file_as_string("res://Arquivos-JSON/magias.json")
var ma = JSON.parse_string(magias_texto)

func cura(magia: String, usuario: Mago) -> String:
	var regeneracao = randi_range(ma[magia]["valores do efeito"][0], ma[magia]["valores do efeito"][1])
	var custo = roundi(regeneracao * ma[magia]["multiplicador do custo"])
	
	if custo > usuario.mana:
		usuario.mana = 0
		return "%s tentou usar %s, mas sua mana se esgotou antes que conseguisse liberá-la! Agora %s deve meditar para recuperar sua mana." % [usuario.nome, magia, usuario.nome]

	elif usuario.vida == usuario.vida_max:
		usuario.mana -= custo
		return "%s tentou regenerar a vida que já estava completa e gastou mana à toa!" % usuario.nome

	elif usuario.vida + regeneracao >= usuario.vida_max:
		usuario.mana -= custo
		usuario.vida = usuario.vida_max
		return "%s usou %s e recuperou sua vida completamente!" % [usuario.nome, magia]
	
	else:
		usuario.vida += regeneracao
		usuario.mana -= custo
		return "%s usou %s e recuperou sua vida em %d!" % [usuario.nome, magia, regeneracao]

func resistencia(magia: String, usuario: Mago) -> String:
	var efeito = randi_range(ma[magia]["valores do efeito"][0], ma[magia]["valores do efeito"][1])
	var custo = roundi(efeito * ma[magia]["multiplicador do custo"])
	
	if custo > usuario.mana:
		usuario.mana = 0
		return "%s tentou usar %s, mas sua mana se esgotou antes que conseguisse liberá-la! Agora %s deve meditar para recuperar sua mana." % [usuario.nome, magia, usuario.nome]
		
	else:
		usuario.defensiva_ativa = magia
		usuario.valor_defensiva = efeito
		usuario.mana -= custo
		return "%s usou %s. Todos os ataques contra %s são reduzidos em 25%%! %s aguenta até %d de dano no total!" % [usuario.nome, magia, usuario.nome, magia, efeito]
