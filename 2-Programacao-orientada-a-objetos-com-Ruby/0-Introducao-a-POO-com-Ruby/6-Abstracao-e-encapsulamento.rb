# ==============================================================================
# Abstração e Encapsulamento em Ruby
# ==============================================================================
# Estes dois pilares trabalham juntos para criar códigos mais limpos, 
# seguros e fáceis de entender.
# ==============================================================================

# 1. ABSTRAÇÃO: "O que é importante para o sistema?"
# ------------------------------------------------------------------------------
# Abstrair significa ignorar detalhes irrelevantes e focar apenas no que 
# importa. No código, isso se traduz em criar classes que representam apenas
# o essencial de um objeto real.

# Exemplo: Se estamos criando um sistema para uma Cafeteria, o objeto "Café"
# precisa de: tipo de grão, tamanho e preço. Não precisamos saber a 
# temperatura exata da água na plantação de onde o grão veio.

class PedidoCafe
  attr_accessor :tipo, :tamanho

  def initialize(tipo, tamanho)
    @tipo = tipo
    @tamanho = tamanho
  end

  def preparar
    puts "Preparando um #{@tipo} tamanho #{@tamanho}..."
  end
end


# 2. ENCAPSULAMENTO: "Como proteger meus dados?"
# ------------------------------------------------------------------------------
# Encapsular é "esconder" a complexidade interna e proteger as variáveis de 
# alterações indevidas. Fazemos isso usando métodos públicos para a interface 
# e métodos privados para a lógica interna.

class MaquinaDeLavar
  def initialize
    @nivel_agua = 0
  end

  # Método Público: O usuário só aperta o botão "Lavar".
  def lavar_roupas
    preencher_agua
    bater_roupas
    esvaziar
    puts "Roupas lavadas com sucesso!"
  end

  private

  # Métodos Privados: O usuário NÃO precisa (e nem deve) chamar estes métodos.
  # Eles são detalhes de implementação da máquina.
  
  def preencher_agua
    @nivel_agua = 100
    puts "Enchendo o tanque..."
  end

  def bater_roupas
    puts "Agitando as roupas para remover a sujeira."
  end

  def esvaziar
    @nivel_agua = 0
    puts "Drenando a água suja."
  end
end


# ==============================================================================
# NA PRÁTICA
# ==============================================================================

puts "--- Demonstrando Abstração ---"
meu_cafe = PedidoCafe.new("Cappuccino", "Grande")
meu_cafe.preparar

puts "\n--- Demonstrando Encapsulamento ---"
minha_maquina = MaquinaDeLavar.new

# O usuário interage apenas com o que é simples e público:
minha_maquina.lavar_roupas 

# Tentar chamar um método privado causaria um erro:
# minha_maquina.preencher_agua # => NoMethodError (private method called)

# ==============================================================================
# RESUMO:
# - Abstração: Foca no "O QUE" o objeto faz (Interface).
# - Encapsulamento: Foca no "COMO" o objeto faz (Implementação/Segurança).
# ==============================================================================
