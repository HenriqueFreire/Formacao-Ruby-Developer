# Lambda em Ruby
#
# Uma Lambda é um tipo especial de objeto Proc. Ela é basicamente um
# bloco de código que pode ser armazenado em uma variável e reutilizado.

# 1. Sintaxe
# Existem duas formas principais de criar uma lambda:

# Usando a palavra-chave 'lambda'
first_lambda = lambda { puts "Olá, eu sou uma lambda!" }
first_lambda.call

# Usando a sintaxe literal (chamada de 'stabby lambda' ->)
second_lambda = -> { puts "Olá, eu sou uma stabby lambda!" }
second_lambda.call

# 2. Parâmetros em Lambdas
# Elas podem receber argumentos como qualquer método.
greet = -> (name) { puts "Olá, #{name}!" }
greet.call("Henrique")

# 3. Características Importantes (Diferenças de Procs)

# A) Verificação Estrita de Argumentos
# Se você passar o número errado de argumentos, uma Lambda lançará um erro (ArgumentError).
# (Diferente de Procs, que ignoram argumentos extras ou atribuem nil aos faltantes).

begin
  greet.call # Erro: esperado 1, recebeu 0
rescue ArgumentError => e
  puts "Erro detectado: #{e.message}"
end

# B) Comportamento do 'return'
# Quando uma Lambda executa um 'return', ela retorna apenas de dentro dela mesma,
# permitindo que o método que a chamou continue executando.

def test_lambda
  my_lambda = -> { return "Retorno da Lambda" }
  result = my_lambda.call
  puts result
  return "Fim do método test_lambda"
end

puts test_lambda

# 4. Lambdas como argumentos de métodos
def run_twice(code)
  code.call
  code.call
end

my_code = -> { puts "Executando código..." }
run_twice(my_code)

# Resumo:
# - Lambdas são objetos (da classe Proc).
# - São mais parecidas com métodos "anônimos".
# - São mais seguras que Procs devido à verificação de argumentos.
