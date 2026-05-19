# Blocks (Blocos) em Ruby
#
# Um bloco é um trecho de código anônimo que pode ser passado para métodos.
# Eles são uma das funcionalidades mais poderosas do Ruby, permitindo
# personalizar o comportamento de um método.

# 1. Sintaxe
# Existem duas formas de definir um bloco:

# Usando chaves { } (Geralmente para blocos de uma única linha)
5.times { puts "Executando com chaves" }

# Usando do...end (Geralmente para blocos de múltiplas linhas)
5.times do
  puts "Executando com do...end"
end

# 2. Passando parâmetros para o bloco
# Parâmetros ficam entre barras verticais | |
sum = 0
numbers = [1, 2, 3, 4, 5]
numbers.each do |number|
  sum += number
end
puts "Soma: #{sum}"

# 3. O comando 'yield'
# O 'yield' é usado dentro de um método para executar o bloco que foi passado.

def simple_method
  puts "Início do método"
  yield # O controle passa para o bloco aqui
  puts "Fim do método"
end

simple_method { puts "--- Eu sou o conteúdo do bloco! ---" }

# 4. yield com parâmetros
# Você pode passar valores do método para o bloco através do yield.

def greet(name)
  yield(name)
end

greet("Henrique") { |n| puts "Olá, #{n}!" }

# 5. Verificando se um bloco foi passado (block_given?)
# É uma boa prática verificar se o bloco existe antes de chamar o yield.

def optional_block
  if block_given?
    yield
  else
    puts "Nenhum bloco foi fornecido."
  end
end

optional_block
optional_block { puts "Bloco fornecido com sucesso!" }

# Resumo:
# - Blocos não são objetos (ao contrário de Procs e Lambdas).
# - Eles são "pedaços" de código que você "injeta" em um método.
# - São amplamente usados em iteradores (each, map, select).
