# ==============================================================================
# Atributos em Ruby (Getters e Setters)
# ==============================================================================
# Atributos são as características de um objeto (seu estado). No Ruby, os 
# atributos são guardados em variáveis de instância (começadas com @).
#
# Por padrão, variáveis de instância são PRIVADAS. Para acessá-las ou alterá-las
# de fora da classe, precisamos de métodos "Acessores".
# ==============================================================================

# 1. A Forma Manual (O que acontece por trás dos panos)
# ------------------------------------------------------------------------------
class Produto
  def initialize(nome)
    @nome = nome
  end

  # Getter (Método de leitura)
  def nome
    @nome
  end

  # Setter (Método de escrita)
  def nome=(novo_nome)
    @nome = novo_nome
  end
end


# 2. A Forma Ruby (attr_*)
# ------------------------------------------------------------------------------
# O Ruby oferece atalhos para não precisarmos escrever os métodos acima manualmente.

class Cliente
  # Cria apenas o método de leitura (Getter)
  attr_reader :id 

  # Cria apenas o método de escrita (Setter)
  attr_writer :senha 

  # Cria AMBOS: leitura e escrita (Getter e Setter)
  attr_accessor :nome, :email

  def initialize(id, nome)
    @id = id
    @nome = nome
  end
end


# 3. Exemplo Prático: Gerenciando um Carro
# ------------------------------------------------------------------------------

class Carro
  attr_accessor :marca, :modelo, :cor

  def initialize(marca, modelo, cor)
    @marca = marca
    @modelo = modelo
    @cor = cor
  end

  def exibir_detalhes
    puts "Carro: #{@marca} #{@modelo} | Cor: #{@cor}"
  end
end

meu_carro = Carro.new("Toyota", "Corolla", "Preto")

# Usando o Accessor para ler (Getter)
puts "A marca do meu carro é: #{meu_carro.marca}"

# Usando o Accessor para alterar (Setter)
meu_carro.cor = "Branco"
meu_carro.exibir_detalhes


# ==============================================================================
# RESUMO:
# - Atributos: São as variáveis @nome, @preco, etc.
# - attr_reader: Cria o método para LER o valor.
# - attr_writer: Cria o método para ALTERAR o valor.
# - attr_accessor: Faz os dois ao mesmo tempo.
# - Encapsulamento: Usamos estes métodos para controlar como os dados entram 
#   e saem da nossa classe.
# ==============================================================================
