# Proc em Ruby
#
# Um Proc (abreviação de Procedure) é um objeto que encapsula um bloco de 
# código. Diferente de um bloco comum, um Proc pode ser armazenado em 
# uma variável, passado como argumento e chamado em diferentes partes do código.

# 1. Criando um Proc
# Você pode usar 'Proc.new' ou o método utilitário 'proc'.

hello_proc = Proc.new { puts "Olá de dentro do Proc!" }
# ou
another_proc = proc { puts "Olá de outra forma!" }

# Para executar, usamos o método .call
hello_proc.call

# 2. Argumentos em Procs
# Procs são flexíveis (lenientes) com argumentos.
# Se você passar mais ou menos argumentos do que o esperado, ele não lançará erro.

greet = proc { |name| puts "Olá, #{name}!" }

greet.call("Henrique")
greet.call             # Funciona: atribui nil ao parâmetro name
greet.call("A", "B")   # Funciona: ignora os argumentos extras

# 3. Diferença Crucial de Comportamento: O 'return'
# Um 'return' dentro de um Proc encerra não apenas o Proc, mas também o 
# método que o chamou. Isso é chamado de "retorno de escopo superior".

def test_proc
  my_proc = proc { return "Retorno do Proc" }
  my_proc.call
  "Este texto nunca será exibido!" # O método morre na linha de cima
end

puts test_proc # Saída: "Retorno do Proc"

# 4. Blocos para Procs (&)
# Você pode converter um bloco recebido em um método em um Proc usando o símbolo '&'.

def run_block(&block)
  puts "Tipo do argumento: #{block.class}"
  block.call
end

run_block { puts "Sou um bloco transformado em Proc" }

# 5. Por que usar Procs?
# - Para reutilizar lógica sem repetir código.
# - Para criar "fábricas" de funções (métodos que retornam Procs).

def multiplier(n)
  proc { |x| x * n }
end

double = multiplier(2)
triple = multiplier(3)

puts double.call(5) # 10
puts triple.call(5) # 15

# Resumo:
# - Procs são objetos.
# - São menos rigorosos com argumentos que Lambdas.
# - O 'return' no Proc interrompe o método chamador.
