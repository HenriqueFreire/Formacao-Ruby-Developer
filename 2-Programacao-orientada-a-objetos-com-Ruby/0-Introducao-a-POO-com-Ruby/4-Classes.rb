# ==============================================================================
# O que é uma Classe em Ruby?
# ==============================================================================
# Uma classe é como um "molde", uma "planta baixa" ou um "projeto". 
# Ela define quais características (atributos) e quais ações (métodos) 
# os objetos criados a partir dela terão.
# ==============================================================================

# 1. Anatomia de uma Classe
# ------------------------------------------------------------------------------
# No Ruby, definimos uma classe usando a palavra-chave 'class' seguida pelo 
# nome da classe em CamelCase (primeira letra maiúscula).

class Pessoa
  # O método 'initialize' é o construtor. Ele é chamado quando fazemos Pessoa.new
  def initialize(nome, idade)
    @nome = nome   # @nome é uma variável de instância (atributo)
    @idade = idade
  end

  # Um método que define um comportamento
  def apresentar
    puts "Olá, meu nome é #{@nome} e eu tenho #{@idade} anos."
  end
end


# 2. Criando Objetos (Instanciação)
# ------------------------------------------------------------------------------
# Um objeto é uma "instância" real da classe. Cada objeto tem seus próprios dados.

pessoa1 = Pessoa.new("Ana", 25)
pessoa2 = Pessoa.new("Carlos", 30)

pessoa1.apresentar # Saída: Olá, meu nome é Ana e eu tenho 25 anos.
pessoa2.apresentar # Saída: Olá, meu nome é Carlos e eu tenho 30 anos.


# 3. Atributos e Acessores (attr_accessor)
# ------------------------------------------------------------------------------
# Para ler ou alterar atributos de fora da classe, usamos os acessores.
# - attr_reader: apenas leitura
# - attr_writer: apenas escrita
# - attr_accessor: leitura e escrita

class Produto
  attr_accessor :nome, :preco

  def initialize(nome, preco)
    @nome = nome
    @preco = preco
  end
end

meu_produto = Produto.new("Teclado", 150.0)
puts "Produto: #{meu_produto.nome} | Preço: R$#{meu_produto.preco}"

# Alterando o preço diretamente graças ao attr_accessor
meu_produto.preco = 135.0
puts "Novo preço promocional: R$#{meu_produto.preco}"


# 4. Métodos de Instância vs. Métodos de Classe
# ------------------------------------------------------------------------------
# - Métodos de Instância: agem sobre um objeto específico (ex: apresentar).
# - Métodos de Classe: agem sobre a classe em si (usam 'self.').

class Calculadora
  # Método de Classe (não precisa de .new para ser usado)
  def self.somar(a, b)
    a + b
  end
end

puts "Soma rápida: #{Calculadora.somar(10, 5)}"


# ==============================================================================
# RESUMO:
# - Classe: É o molde (blueprint).
# - Objeto: É a peça real criada pelo molde (instância).
# - Atributos: São as características (variáveis @).
# - Métodos: São as ações (comportamentos).
# ==============================================================================
