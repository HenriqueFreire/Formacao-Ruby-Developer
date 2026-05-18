# ==============================================================================
# O que é Polimorfismo em Ruby?
# ==============================================================================
# A palavra Polimorfismo vem do grego e significa "muitas formas". 
# Na POO, ele permite que diferentes objetos respondam ao MESMO método de 
# formas diferentes.
#
# Isso é poderoso porque permite escrever códigos mais genéricos que funcionam
# com diversos tipos de objetos, desde que eles sigam a mesma "interface".
# ==============================================================================

# 1. Definindo a Interface Comum
# ------------------------------------------------------------------------------
# No Ruby, o polimorfismo muitas vezes é feito através da Herança ou apenas
# seguindo o "Duck Typing" (Se ele anda como um pato e faz quack, é um pato).

class Instrumento
  def tocar
    # Este método será sobrescrito pelas classes filhas
    raise NotImplementedError, "A subclasse deve implementar o método 'tocar'"
  end
end


# 2. Implementações Diferentes (Muitas Formas)
# ------------------------------------------------------------------------------

class Piano < Instrumento
  def tocar
    puts "O piano está tocando uma melodia clássica: Plim Plim!"
  end
end

class Guitarra < Instrumento
  def tocar
    puts "A guitarra está tocando um solo de rock: Weeeeee!"
  end
end

class Bateria < Instrumento
  def tocar
    puts "A bateria está marcando o ritmo: Tum Dum Chá!"
  end
end


# 3. Polimorfismo em Ação
# ------------------------------------------------------------------------------
# Podemos ter uma lista de instrumentos variados e pedir para todos tocarem,
# sem nos preocuparmos com o tipo específico de cada um.

def iniciar_concerto(instrumentos)
  puts "--- O Concerto Vai Começar! ---"
  instrumentos.each do |instrumento|
    instrumento.tocar # O mesmo método 'tocar' se comporta de formas diferentes
  end
end

meu_piano = Piano.new
minha_guitarra = Guitarra.new
minha_bateria = Bateria.new

lista_instrumentos = [meu_piano, minha_guitarra, minha_bateria]

iniciar_concerto(lista_instrumentos)


# 4. Duck Typing (Polimorfismo sem Herança)
# ------------------------------------------------------------------------------
# No Ruby, você não precisa herdar obrigatoriamente para ter polimorfismo. 
# Basta que o objeto tenha o método esperado.

class Alarme
  def tocar
    puts "BIIIP BIIIP! O alarme está tocando!"
  end
end

# Mesmo que Alarme NÃO herde de Instrumento, ele pode entrar no concerto 
# porque possui o método 'tocar'.
iniciar_concerto([Alarme.new])


# ==============================================================================
# RESUMO:
# - Polimorfismo: Mesma mensagem (método), respostas diferentes.
# - Flexibilidade: Você pode adicionar novos tipos de instrumentos sem mudar 
#   a função 'iniciar_concerto'.
# - Interface: O que importa é que o objeto saiba responder ao método chamado.
# ==============================================================================
