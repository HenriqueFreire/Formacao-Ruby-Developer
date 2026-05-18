# ==============================================================================
# O que é um Objeto em Ruby?
# ==============================================================================
# Se a Classe é o "molde", o Objeto é a peça que saiu do molde.
# Um objeto é uma "instância" de uma classe. Ele possui as características 
# (atributos) preenchidas com dados reais e pode executar as ações (métodos) 
# definidos na sua classe.
# ==============================================================================

# Usando o que aprendemos sobre 'require_relative' para importar a classe Pessoa
require_relative '4-Classes'

# 1. Instanciação: Criando objetos reais
# ------------------------------------------------------------------------------
# Quando usamos o método '.new', o Ruby reserva um espaço na memória para aquele
# objeto específico.

# Criamos dois objetos distintos a partir da MESMA classe.
ana = Pessoa.new("Ana Julia", 22)
marcos = Pessoa.new("Marcos Silva", 35)


# 2. Identidade do Objeto
# ------------------------------------------------------------------------------
# Mesmo que dois objetos tenham os mesmos dados, eles são únicos na memória.
# O Ruby dá um 'object_id' único para cada um.

puts "ID do objeto 'ana': #{ana.object_id}"
puts "ID do objeto 'marcos': #{marcos.object_id}"


# 3. Comportamento e Estado
# ------------------------------------------------------------------------------
# Cada objeto "sabe" seus próprios dados (Estado) e "sabe" o que fazer (Métodos).

puts "\n--- Interagindo com os Objetos ---"
ana.apresentar    # O objeto 'ana' usa seus dados internos
marcos.apresentar # O objeto 'marcos' usa seus dados internos


# 4. Tudo no Ruby é um Objeto!
# ------------------------------------------------------------------------------
# Diferente de outras linguagens, no Ruby quase tudo é um objeto, incluindo 
# números e strings. Eles também possuem classes e métodos.

puts "\n--- Tudo é Objeto ---"
puts "Classe do número 10: #{10.class}"
puts "Métodos disponíveis para uma String: #{"teste".methods.take(5)}..."


# ==============================================================================
# RESUMO:
# - Objeto: É a representação concreta de algo no sistema.
# - Instância: É outro nome para o objeto criado a partir de uma classe.
# - Estado: São os valores das variáveis (@nome, @idade) naquele momento.
# - Comportamento: São os métodos que o objeto pode executar.
# ==============================================================================
