# ==============================================================================
# Os 4 Domínios no Desenvolvimento de Software
# ==============================================================================
# Ao projetar sistemas com POO, é comum dividirmos as responsabilidades em 
# "domínios". Isso ajuda a organizar onde cada parte do código deve morar.
# ==============================================================================

# 1. DOMÍNIO DE NEGÓCIO (Business Domain)
# ------------------------------------------------------------------------------
# É o coração do sistema. Aqui ficam as regras que existiriam mesmo sem o software.
# Exemplos: 
# - Em um banco: Calcular juros, verificar se há saldo para saque.
# - Em uma loja: Calcular o valor total de um carrinho com descontos.
# - Foco: O "QUE" o sistema faz e quais são as regras vitais.

# 2. DOMÍNIO DE APLICAÇÃO (Application Domain)
# ------------------------------------------------------------------------------
# É a camada que expõe as funcionalidades do sistema para o mundo exterior.
# Ela coordena as ações, mas não decide as regras de negócio sozinha.
# Exemplos:
# - Uma interface de linha de comando (CLI) que pede o nome do usuário.
# - Um controlador de um site que recebe um clique em "Comprar".
# - Foco: "COMO" o usuário interage com o sistema.

# 3. DOMÍNIO DE ARQUITETURA (Architecture Domain)
# ------------------------------------------------------------------------------
# Define como as peças do sistema se conectam e como o código é organizado.
# É a estrutura que sustenta a aplicação.
# Exemplos:
# - O uso do padrão MVC (Model-View-Controller).
# - A decisão de usar Microserviços ou Monolito.
# - Definição de como os erros serão tratados globalmente.
# - Foco: A "ESTRUTURA" e organização do projeto.

# 4. DOMÍNIO DE BASE (Foundation/Infrastructure Domain)
# ------------------------------------------------------------------------------
# São as ferramentas técnicas e de infraestrutura que suportam os outros domínios.
# Geralmente lida com o que é externo ao código Ruby puro.
# Exemplos:
# - O Banco de Dados (MySQL, PostgreSQL).
# - Bibliotecas externas (Gems) para enviar e-mails ou gerar PDFs.
# - Logs do sistema e configurações de rede.
# - Foco: As "FERRAMENTAS" e o suporte técnico.

# ==============================================================================
# EXEMPLO PRÁTICO: Sistema de Biblioteca
# ==============================================================================

# --- Domínio de Negócio (Regra: Um livro só pode ser emprestado se estiver disponível)
class Livro
  attr_accessor :titulo, :disponivel

  def initialize(titulo)
    @titulo = titulo
    @disponivel = true
  end

  def emprestar
    if @disponivel
      @disponivel = false
      return true
    else
      return false
    end
  end
end

# --- Domínio de Aplicação (Interação com o bibliotecário via Terminal)
puts "--- SISTEMA DE BIBLIOTECA ---"
meu_livro = Livro.new("Ruby para Iniciantes")

print "Deseja alugar o livro '#{meu_livro.titulo}'? (s/n): "
# resposta = gets.chomp # Simulação de entrada

# Lógica de coordenação da aplicação
if meu_livro.emprestar
  puts "Sucesso: Livro alugado!"
else
  puts "Erro: Livro indisponível no momento."
end

# --- Domínio de Arquitetura: 
# Imaginamos que este código está em pastas separadas: /models, /controllers, etc.

# --- Domínio de Base:
# Imaginamos que, após 'emprestar', o status seria salvo em um banco SQL.
# ==============================================================================
