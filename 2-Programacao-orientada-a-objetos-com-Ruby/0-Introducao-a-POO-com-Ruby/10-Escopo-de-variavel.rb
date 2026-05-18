# ==============================================================================
# Escopo de Variáveis em Ruby
# ==============================================================================
# O escopo define onde uma variável pode ser acessada dentro do código. 
# No Ruby, o tipo de variável é definido pelo seu prefixo (caractere inicial).
# ==============================================================================

# 1. Variável Local (Nome em minúsculo ou _)
# ------------------------------------------------------------------------------
# É visível apenas no local onde foi criada (dentro de um método, bloco ou classe).
# Quando o método termina, a variável deixa de existir.

def exemplo_local
  nome = "Henrique" # Variável Local
  puts "Dentro do método: #{nome}"
end

exemplo_local
# puts nome # ERRO: undefined local variable or method 'nome'


# 2. Variável de Instância (@)
# ------------------------------------------------------------------------------
# É visível apenas dentro de um objeto específico. Ela guarda o "estado" 
# do objeto e está disponível para todos os métodos desse objeto.

class Usuario
  def initialize(nome)
    @nome = nome # Variável de Instância
  end

  def saudar
    puts "Olá, #{@nome}!"
  end
end

user1 = Usuario.new("Alice")
user1.saudar


# 3. Variável de Classe (@@)
# ------------------------------------------------------------------------------
# É compartilhada entre todas as instâncias (objetos) de uma mesma classe. 
# Se um objeto mudar o valor, todos os outros verão a mudança.

class Contador
  @@total = 0 # Variável de Classe

  def initialize
    @@total += 1
  end

  def self.exibir_total
    puts "Total de objetos criados: #{@@total}"
  end
end

Contador.new
Contador.new
Contador.exibir_total # Saída: 2


# 4. Variável Global ($)
# ------------------------------------------------------------------------------
# É visível em qualquer lugar do seu programa, em qualquer arquivo ou classe.
# Cuidado: O uso excessivo de globais é considerado uma má prática (anti-pattern).

$versao_sistema = "1.0.5" # Variável Global

class Sistema
  def mostrar_versao
    puts "Versão global: #{$versao_sistema}"
  end
end

Sistema.new.mostrar_versao


# 5. Constantes (NOME_MAIUSCULO)
# ------------------------------------------------------------------------------
# Devem ser usadas para valores que não devem mudar. O Ruby permite mudar, 
# mas emitirá um aviso (warning).

PI = 3.1415
# PI = 3.14 # Ruby avisará que a constante já foi inicializada


# ==============================================================================
# RESUMO:
# - local    : apenas no bloco/método atual.
# - @nome    : em todos os métodos do objeto (instância).
# - @@nome   : compartilhada por todos os objetos da classe.
# - $nome    : em qualquer lugar do programa.
# - NOME     : valor fixo (constante).
# ==============================================================================
