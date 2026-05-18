# ==============================================================================
# O que é o 'require' no Ruby?
# ==============================================================================
# No Ruby, o método 'require' é utilizado para carregar bibliotecas externas, 
# extensões ou outros arquivos de código para dentro do arquivo atual.
# Ele é essencial para organizar projetos grandes em múltiplos arquivos.
# ==============================================================================

# 1. require (Para Bibliotecas e Gems)
# ------------------------------------------------------------------------------
# Usado principalmente para carregar Gems instaladas ou bibliotecas padrão do Ruby.
# Ele procura o arquivo nos diretórios do sistema (LOAD_PATH).

require 'json' # Carrega a biblioteca padrão para manipular JSON
require 'date' # Carrega a biblioteca para trabalhar com datas

puts "Data de hoje: #{Date.today}"


# 2. require_relative (Para Arquivos Locais)
# ------------------------------------------------------------------------------
# É a forma mais comum de carregar um arquivo que você mesmo criou e que está
# no mesmo projeto. Ele busca o arquivo em relação ao local do arquivo atual.

# Exemplo (Supondo que existam os arquivos 'carro.rb' e 'pessoa.rb'):
# require_relative 'carro'
# require_relative 'lib/utilidades'


# 3. Diferença entre require e load
# ------------------------------------------------------------------------------
# - require: Carrega o arquivo apenas UMA vez, mesmo se chamado várias vezes.
#   É ideal para carregar classes e módulos.
# - load: Carrega o arquivo TODA VEZ que for chamado. Útil para quando o 
#   conteúdo do arquivo muda dinamicamente.


# 4. Por que usar?
# ------------------------------------------------------------------------------
# - Organização: Você pode ter uma classe por arquivo (ex: conta.rb, cliente.rb).
# - Reuso: Uma biblioteca criada uma vez pode ser "requerida" em vários projetos.
# - Performance: O código só é carregado quando você realmente precisa dele.


# ==============================================================================
# EXEMPLO PRÁTICO (Simulado)
# ==============================================================================
# Se tivéssemos um arquivo chamado 'animal.rb' com a classe Animal:
#
# # Arquivo: app.rb
# require_relative 'animal'
#
# gato = Animal.new
# gato.fazer_som
# ==============================================================================
