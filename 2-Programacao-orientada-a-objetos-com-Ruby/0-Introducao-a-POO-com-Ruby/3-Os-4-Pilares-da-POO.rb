# ==============================================================================
# Os 4 Pilares da Programação Orientada a Objetos (POO)
# ==============================================================================
# Estes quatro conceitos são a base para construir sistemas robustos, 
# organizados e fáceis de manter.
# ==============================================================================

# 1. ABSTRAÇÃO
# ------------------------------------------------------------------------------
# É o processo de simplificar um objeto complexo do mundo real, focando apenas
# nas características e ações que são importantes para o seu sistema.
# Exemplo: Em um sistema de oficina, um "Carro" precisa de modelo e marca. 
# Não precisamos mapear a cor dos parafusos internos do motor.

class Carro
  attr_accessor :marca, :modelo

  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def ligar
    puts "O carro #{@modelo} está pronto para rodar!"
  end
end


# 2. ENCAPSULAMENTO
# ------------------------------------------------------------------------------
# É a técnica de esconder os detalhes internos de como um objeto funciona e 
# proteger seus dados. Usamos métodos públicos para interagir com o objeto e
# métodos privados para a lógica interna que ninguém de fora deve mexer.

class ContaBancaria
  def initialize(saldo_inicial)
    @saldo = saldo_inicial
  end

  # Método Público: O mundo exterior pode usar.
  def depositar(valor)
    @saldo += valor
    confirmar_transacao # Chama um método privado
  end

  def exibir_saldo
    puts "Seu saldo atual é: R$#{@saldo}"
  end

  private

  # Método Privado: Só a própria classe pode usar.
  def confirmar_transacao
    puts "Transação processada internamente com segurança."
  end
end


# 3. HERANÇA
# ------------------------------------------------------------------------------
# Permite que uma classe (Filha) herde características e comportamentos de 
# outra classe (Pai). Isso evita repetição de código (DRY - Don't Repeat Yourself).

class Animal
  def comer
    puts "O animal está comendo..."
  end
end

# Cachorro herda de Animal
class Cachorro < Animal
  def latir
    puts "Au Au!"
  end
end

# Gato herda de Animal
class Gato < Animal
  def miar
    puts "Miau!"
  end
end


# 4. POLIMORFISMO
# ------------------------------------------------------------------------------
# É a capacidade de diferentes classes responderem ao mesmo método de formas 
# diferentes. Literalmente significa "várias formas".

class Instrumento
  def tocar
    puts "Tocando música..."
  end
end

class Violao < Instrumento
  def tocar
    puts "O violão está emitindo um som dedilhado."
  end
end

class Tambor < Instrumento
  def tocar
    puts "O tambor está emitindo um som de percussão."
  end
end

# Exemplo de Polimorfismo em ação:
instrumentos = [Violao.new, Tambor.new]

puts "\n--- Demonstrando Polimorfismo ---"
instrumentos.each do |instrumento|
  instrumento.tocar # O mesmo método 'tocar' se comporta de formas diferentes
end

# ==============================================================================
# RESUMO:
# - Abstração: Simplifica a realidade.
# - Encapsulamento: Protege os dados (segurança).
# - Herança: Reutiliza código (hierarquia).
# - Polimorfismo: Mesma ação, comportamentos diferentes.
# ==============================================================================
