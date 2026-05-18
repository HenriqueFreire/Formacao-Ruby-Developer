# ==============================================================================
# O que é Programação Orientada a Objetos (POO)?
# ==============================================================================
# A POO é um paradigma de programação que utiliza "objetos" para representar 
# dados e métodos. Ela aproxima a programação do mundo real, onde lidamos com 
# objetos que possuem características (atributos) e ações (métodos).
#
# Os 4 Pilares da POO:
# 1. Abstração: Simplificar um objeto real para o que é essencial ao sistema.
# 2. Encapsulamento: Esconder detalhes internos e expor apenas o necessário.
# 3. Herança: Reutilizar características de uma classe pai em uma classe filha.
# 4. Polimorfismo: Permitir que diferentes classes respondam ao mesmo método de 
#    formas diferentes.
# ==============================================================================

# --- Exemplo Prático: A Classe 'Computador' ---

# 1. Classe: É o "molde" ou "planta baixa". Define o que o objeto terá.
class Computador
  # 2. Atributos (Estado): São as características. 
  # O 'attr_accessor' cria automaticamente métodos para ler e escrever dados.
  attr_accessor :marca, :modelo, :ligado

  # 3. Inicialização (Constructor): O método que roda quando criamos o objeto.
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
    @ligado = false
  end

  # 4. Métodos (Comportamento): São as ações que o objeto pode realizar.
  def ligar
    @ligado = true
    puts "O computador #{@marca} #{@modelo} está ligando..."
  end

  def desligar
    @ligado = false
    puts "O computador está desligando."
  end

  def status
    estado = @ligado ? "Ligado" : "Desligado"
    puts "Marca: #{@marca} | Modelo: #{@modelo} | Status: #{estado}"
  end
end

# --- Criando Objetos (Instanciação) ---

# Aqui estamos criando "instâncias" reais a partir do molde (Classe).
meu_pc = Computador.new("Apple", "MacBook Air")
pc_trabalho = Computador.new("Dell", "Latitude")

# Usando os métodos
meu_pc.ligar
meu_pc.status

pc_trabalho.status

# Alterando um atributo diretamente (graças ao attr_accessor)
pc_trabalho.modelo = "Precision"
puts "Novo modelo do PC de trabalho: #{pc_trabalho.modelo}"

# ==============================================================================
# Por que usar POO?
# - Organização: O código fica dividido em blocos lógicos.
# - Reuso: Classes podem ser reaproveitadas em diversos lugares.
# - Manutenção: É mais fácil encontrar e corrigir problemas em objetos isolados.
# ==============================================================================
