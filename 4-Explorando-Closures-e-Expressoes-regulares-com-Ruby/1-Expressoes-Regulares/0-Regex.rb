# Expressões Regulares (Regex) em Ruby
#
# Uma Expressão Regular (Regex) é um objeto que define um padrão de texto.
# Elas são usadas para pesquisar, validar, extrair e substituir partes 
# específicas de strings.

# 1. Como criar um Regex
# A forma mais comum é usar barras inclinadas / /

padrao = /ruby/
# Ou usando a classe Regexp
padrao_2 = Regexp.new('ruby')

# 2. Operador de Comparação (=~)
# O operador =~ retorna a posição (índice) onde o padrão foi encontrado, 
# ou 'nil' se não houver correspondência.

frase = "Eu estou aprendendo ruby hoje."

if frase =~ /ruby/
  puts "Padrão encontrado na posição: #{frase =~ /ruby/}"
else
  puts "Padrão não encontrado."
end

# 3. O método .match
# Retorna um objeto MatchData que contém mais informações sobre a busca.

match = /([a-z]+)@([a-z]+).com/.match("meu email é teste@gmail.com")
if match
  puts "Texto completo: #{match[0]}"
  puts "Usuário: #{match[1]}"
  puts "Domínio: #{match[2]}"
end

# 4. Metacaracteres Comuns
# - \d : Qualquer dígito (0-9)
# - \D : Qualquer coisa que NÃO seja dígito
# - \w : Caracteres de palavra (letras, números e _)
# - \s : Espaços em branco (espaço, tab, nova linha)
# - .  : Qualquer caractere (exceto nova linha)
# - ^  : Início da linha
# - $  : Fim da linha

# Exemplo: Validando um formato de data (00/00/0000)
data_regex = /^\d{2}\/\d{2}\/\d{4}$/
puts "Data válida!" if "19/05/2026" =~ data_regex

# 5. Quantificadores
# - *   : 0 ou mais vezes
# - +   : 1 ou mais vezes
# - ?   : 0 ou 1 vez
# - {n} : Exatamente n vezes
# - {n,}: n ou mais vezes

# Exemplo: Validando um telefone fixo (00) 0000-0000
telefone_regex = /\(\d{2}\) \d{4}-\d{4}/
puts "Telefone encontrado!" if "(11) 4002-8922" =~ telefone_regex

# 6. Caracteres Especiais (Escape)
# Para buscar caracteres que têm significado no Regex (como . , ? , / , ( ), [ ]), 
# você deve usar a contra-barra \ antes deles.
# Exemplo: /\?/ para buscar um ponto de interrogação literal.

# Resumo:
# - Regex é uma ferramenta poderosa para manipulação de strings.
# - Em Ruby, são objetos da classe Regexp.
# - Use sites como Rubular.com para testar seus padrões Regex em Ruby.
