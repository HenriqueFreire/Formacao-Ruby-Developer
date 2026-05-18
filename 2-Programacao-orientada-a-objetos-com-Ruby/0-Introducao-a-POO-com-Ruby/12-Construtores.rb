# ==============================================================================
# O que é um Construtor no Ruby?
# ==============================================================================
# O construtor é um método especial que é executado automaticamente sempre que 
# criamos uma nova instância (objeto) de uma classe através do método .new.
# No Ruby, esse método deve obrigatoriamente se chamar 'initialize'.
# ==============================================================================

# 1. Para que serve o Construtor?
# ------------------------------------------------------------------------------
# Ele serve para definir o "estado inicial" do objeto, ou seja, garantir que
# o objeto já nasça com as informações necessárias para funcionar.

class Game
  attr_accessor :nome, :plataforma

  # O Construtor
  def initialize(nome, plataforma)
    @nome = nome
    @plataforma = plataforma
    puts "Instanciando um novo jogo: #{@nome}..."
  end
end

# Quando chamamos .new, o Ruby chama o 'initialize' por trás das cenas.
meu_jogo = Game.new("The Witcher 3", "PC")


# 2. Construtores com Valores Padrão
# ------------------------------------------------------------------------------
# Podemos definir valores iniciais caso o usuário não passe nenhum argumento.

class Personagem
  attr_accessor :nome, :vida

  def initialize(nome, vida = 100) # vida tem 100 como padrão
    @nome = nome
    @vida = vida
  end
end

heroi = Personagem.new("Arthur") # Vida será 100
vilao = Personagem.new("Boss", 500) # Vida será 500


# 3. Lógica dentro do Initialize
# ------------------------------------------------------------------------------
# O construtor também pode executar cálculos ou validações no momento da criação.

class Conta
  def initialize(saldo_inicial)
    if saldo_inicial < 0
      puts "AVISO: Criando conta com saldo negativo!"
    end
    @saldo = saldo_inicial
    @data_criacao = Time.now
  end
end

minha_conta = Conta.new(-50)


# ==============================================================================
# RESUMO:
# - Nome: O método deve ser 'def initialize'.
# - Gatilho: É disparado pelo 'Classe.new'.
# - Estado Inicial: Serve para preencher as variáveis de instância (@).
# - Argumentos: Pode receber quantos parâmetros forem necessários.
# ==============================================================================
