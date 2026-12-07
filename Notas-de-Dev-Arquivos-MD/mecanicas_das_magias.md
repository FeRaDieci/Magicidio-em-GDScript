# Mecânicas das Magias
## Chave "inicial" nas magias
As magias possuem uma chave chamada "inicial" ela literalmente define se a magia é inicial e, se o jogador começar a jogar agora, elas são desbloqueadas e equipadas automaticamente

## RNG no efeito de cada magia
As magias têm valor mínimo e máximo onde o valor do efeito **naquele** uso da magia será um valor pseudo-aleatório dentro dessa margem. Em "***[Tipos de magias e seus multiplicadores](#tipos-de-magias-e-seus-multiplicadores)***" é falado sobre o custo da magia, que é imposto sobre o valor aleatório, e não fixo para cada magia. Em "***[Padrões nos efeitos](#padrões-nos-efeitos)***" é falado sobre os padrões nos efeitos que possuem uma base: dados de RPG de mesa. Em "***[Se o custo de mana de uma magia superar a mana que o mago possui](#se-o-custo-de-mana-de-uma-magia-superar-a-mana-que-o-mago-possui)***" é destacada o maior risco das magias e da mana na batalha

## Tipos de magias e seus multiplicadores
As magias possuem tipos, que definem uma categoria à elas tecnicamente, em lore e mecanicamente no sentido de que cada tipo possui um multiplicador, que define qual será o custo de mana baseada no resultado aleatório do efeito da magia, por exemplo: Projétil Mágico causa 5 de dano (resultado aleatório) o multiplicador para magias do tipo DANO é 1.2, -> 5 * 1.2 = 6 -> 6 é o custo de mana daquele uso específico da magia, não necessariamente será o mesmo valor já que o valor do **efeito** é aleatório

### Tipos:

| Tipo | Multiplicador |
|-|-|
| DANO | 1.2 |
| REGENERATIVO | 1.35 |
| DEFENSIVO | 1.3 |
| STATUS | 1.25|

## Padrões nos efeitos
As magias possuem um padrão imposto na margem dos danos: dados de RPG de mesa, esse padrão é refletido tanto no mínimo quanto no máximo. Abaixo, uma tabela com as magias, os dados usados de referência e a quantidade de dados pseudo-rolados, o valor mínimo e o máximo (nos valores mínimos e máximos, em parênteses, está os valores pseudo-rolados na lógica dos dados)

### Magias iniciais e como dados de RPG de mesa as influenciam

| Magia | Quantidade de dados/Dado | Mínimo | Máximo | 
|-|-|-|-|
| Projétil Mágico | 3d4 | 3 (1, 1, 1) | 12 (4, 4, 4) |
| Cura | 1d10 | 1 (1) | 10 (10) |
| Resistência | 1d8 | 1 (1) | 8 (8) |
| Chamejar | 1d4 | 1 (1) | 4 (4) |

## Se o custo de mana de uma magia superar a mana que o mago possui
Se isso acontecer, a magia simplesmente não sai e a mana se esgota, como se o mago tivesse usado as últimas forças em vão

# Atributos para magias DEFENSIVAS
1. ### **defensiva_ativa**: guarda o nome da magia defensiva que foi usada, fica com valor até a magia acabar, seja lá qual for o jeito dela acabar

2. ### **valor_defensiva**: guarda o valor inteiro rolado pseudo-aleatoriamente no uso daquela magia defensiva, fica com valor até a magia acabar

esses atributos servem para:
1. mostrar na tela do jogo qual magia defensiva tá sendo usada

2. quanto de dano, por exemplo, a magia ainda aguenta (exemplo: Resistência pode ter 1 a 8 de vida, o valor que cair é o valor guardado em valor_defensiva)

**Uma magia defensiva usada com uma defensiva já ativa sobrescreve a antiga**

# Atributos para magias de STATUS
1. ### **efeitos**: uma lista que guarda todos os efeitos que o mago está sofrendo, independente se são buffs (efeitos positivos) ou debuffs (efeitos negativos)

2. ### **validades_efeitos** uma lista que guarda na mesma ordem dos efeitos que o mago está sofrendo, qual será a última rodada que esse efeito vai funcionar
