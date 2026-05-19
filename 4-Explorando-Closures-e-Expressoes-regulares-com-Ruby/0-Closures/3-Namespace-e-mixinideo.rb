# Namespaces e Mixins em Ruby
#
# Em Ruby, Módulos (Modules) têm duas funções principais além de agrupar 
# métodos: servir como Namespaces e permitir a criação de Mixins.

# --- 1. NAMESPACES ---
# Um Namespace é uma forma de agrupar classes, métodos ou constantes sob um 
# nome específico para evitar conflitos de nomes (colisões).

module Pagamentos
  class Operacao
    def status
      "Operação de pagamento concluída."
    end
  end
end

module Gestao
  class Operacao
    def status
      "Operação de gestão em andamento."
    end
  end
end

# Sem o Namespace, a segunda classe 'Operacao' sobrescreveria a primeira.
# Com o Namespace, acessamos usando o operador '::'
p1 = Pagamentos::Operacao.new
p2 = Gestao::Operacao.new

puts p1.status
puts p2.status

# --- 2. MIXINS ---
# Como Ruby não permite herança múltipla (uma classe herdar de várias), 
# usamos Mixins para compartilhar comportamentos entre classes diferentes.

module Loggable
  def log(msg)
    puts "[LOG - #{Time.now}]: #{msg}"
  end
end

class Usuario
  include Loggable # Adiciona métodos do módulo como métodos de INSTÂNCIA
  
  def criar_conta
    log("Criando conta de usuário...")
  end
end

class Produto
  include Loggable
  
  def estoque_baixo
    log("Alerta: Estoque baixo!")
  end
end

user = Usuario.new
user.criar_conta

prod = Produto.new
prod.estoque_baixo

# --- Include vs Extend ---

# Include: Métodos do módulo tornam-se métodos de INSTÂNCIA.
# Extend: Métodos do módulo tornam-se métodos de CLASSE.

module AdminTools
  def info
    "Ferramentas de administração v1.0"
  end
end

class Relatorio
  extend AdminTools
end

# Chamamos direto na classe, não no objeto
puts Relatorio.info 

# Resumo:
# - Namespace: Organiza o código e evita que nomes iguais se batam.
# - Mixin: Forma de "injetar" funcionalidades em classes (contorna a herança única).
