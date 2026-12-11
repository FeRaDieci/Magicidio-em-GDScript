extends Node

var magias_texto = FileAccess.get_file_as_string("res://Arquivos-JSON/magias.json")
var ma = JSON.parse_string(magias_texto)

func cura(magia: String, usuario) -> String:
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

func resistencia(magia: String, usuario) -> String:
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

func reducao_resistencia(dano, alvo, percentual = 0.25) -> int:
	var reducao = dano * percentual
	var reduzido = roundi(dano - reducao)
	if alvo.valor_defensiva - reduzido <= 0:
		reduzido -= alvo.valor_defensiva
		alvo.valor_defensiva = 0
		alvo.defensiva_ativa = ""
		
	else:
		alvo.valor_defensiva -= reduzido
		reduzido = 0
	
	return reduzido

func projetil_magico(magia: String, usuario, alvo) -> String:
	var dano = randi_range(ma[magia]["valores do efeito"][0], ma[magia]["valores do efeito"][1])
	var custo = roundi(dano * ma[magia]["multiplicador do custo"])
	
	if custo > usuario.mana:
		usuario.mana = 0
		return "%s tentou usar %s contra %s, mas sua mana se esgotou antes que conseguisse liberá-la! Agora %s deve meditar para recuperar sua mana." % [usuario.nome, magia, alvo.nome, usuario.nome]
	
	elif alvo.defensiva_ativa:
		usuario.mana -= custo
		var defensiva_do_alvo = alvo.defensiva_ativa
		var dano_final = verificar_defensiva_alvo(alvo, dano)
		
		if not dano_final and alvo.valor_defensiva:
			return "%s usou %s contra %s! Mas a magia %s de %s superou o %s de %s, que no fim, causou %d de dano!" % [usuario.nome, magia, alvo.nome, defensiva_do_alvo, alvo.nome, magia, usuario.nome, dano_final]
		
		elif not dano_final and not alvo.valor_defensiva:
			return "%s usou %s contra %s! A magia %s de %s absorveu todos os danos, mas foi derrubada! Agora %s está sem nenhuma magia defensiva ativa e no fim recebeu %d de dano!" % [usuario.nome, magia, alvo.nome, defensiva_do_alvo, alvo.nome, alvo.nome, dano_final]
		
		else:
			alvo.vida -= dano_final
			
			if alvo.vida <= 0:
				alvo.vida = 0
				
			return "%s usou %s contra %s! Superando a magia %s de %s e causando %d de dano!" % [usuario.nome, magia, alvo.nome, defensiva_do_alvo, alvo.nome, dano_final]
		
	else:
		usuario.mana -= custo
		alvo.vida -= dano
		
		if alvo.vida <= 0:
			alvo.vida = 0
			
		return "%s usou %s contra %s! Causando %d de dano!" % [usuario.nome, magia, alvo.nome, dano]

func verificar_defensiva_alvo(alvo, dano: int) -> int:
	if alvo.defensiva_ativa == "Resistência":
		return reducao_resistencia(dano, alvo)
	else:
		return dano
