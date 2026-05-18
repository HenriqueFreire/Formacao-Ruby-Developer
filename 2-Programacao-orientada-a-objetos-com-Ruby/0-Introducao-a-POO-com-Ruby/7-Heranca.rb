# ==============================================================================
# O que é Herança em Ruby?
# ==============================================================================
# A Herança permite que uma classe (chamada de Classe Filha ou Subclasse) 
# herde atributos e métodos de outra classe (chamada de Classe Pai ou Superclasse).
#
# O principal objetivo é o Reuso de Código e a criação de hierarquias lógicas.
# No Ruby, utilizamos o símbolo '<' para indicar herança.
# ==============================================================================

# 1. A Classe Pai (Superclasse)
# ------------------------------------------------------------------------------
# Define comportamentos genéricos que servirão para todos os "filhos".

class Funcionario
  attr_accessor :nome, :salario

  def initialize(nome, salario)
    @nome = nome
    @salario = salario
  end

  def bater_ponto
    puts "Ponto batido para o funcionário #{@nome} às #{Time.now.strftime('%H:%M')}."
  end
end


# 2. As Classes Filhas (Subclasses)
# ------------------------------------------------------------------------------
# Elas herdam tudo da classe pai, mas podem ter seus próprios métodos e 
# comportamentos específicos.

class Gerente < Funcionario
  def gerenciar_equipe
    puts "O gerente #{@nome} está organizando uma reunião de equipe."
  end
end

class Desenvolvedor < Funcionario
  def codar
    puts "O desenvolvedor #{@nome} está transformando café em código Ruby!"
  end
end


# 3. O uso do 'super'
# ------------------------------------------------------------------------------
# O método 'super' é usado para chamar a implementação original do método na 
# classe pai, permitindo que a classe filha estenda essa lógica em vez de 
# apenas substituí-la.

class Diretor < Funcionario
  def initialize(nome, salario, bonus)
    # Chama o initialize da classe Funcionario (Pai) para setar nome e salario
    super(nome, salario) 
    @bonus = bonus
  end

  def exibir_info
    puts "Diretor: #{@nome} | Salário Base: #{@salario} | Bônus: #{@bonus}"
  end
end


# ==============================================================================
# NA PRÁTICA
# ==============================================================================

dev = Desenvolvedor.new("Henrique", 5000)
gerente = Gerente.new("Ana", 8000)

puts "--- Ações do Desenvolvedor ---"
dev.bater_ponto # Método herdado da classe pai
dev.codar       # Método exclusivo da classe filha

puts "\n--- Ações do Gerente ---"
gerente.bater_ponto
gerente.gerenciar_equipe

# ==============================================================================
# RESUMO:
# - Classe Pai (<): Fornece a base comum.
# - Classe Filha: Herda a base e adiciona especializações.
# - DRY (Don't Repeat Yourself): Evitamos repetir o método 'bater_ponto' em 
#   todas as classes de funcionários.
# ==============================================================================
