# Comandos Básicos do Ruby on Rails
# Este arquivo contém uma lista dos comandos mais utilizados no dia a dia de um desenvolvedor Rails.

# 1. Criar um novo projeto
# O comando 'new' cria toda a estrutura de pastas e arquivos necessária para iniciar uma aplicação.
# rails new nome_do_projeto
# Exemplo:
# rails new minha_loja_virtual

# 2. Iniciar o Servidor
# O comando 'server' (ou apenas 's') inicia o servidor web local (geralmente o Puma).
# rails server
# rails s
# Após rodar, a aplicação estará disponível em: http://localhost:3000

# 3. Rails Console
# O 'console' (ou apenas 'c') abre um ambiente interativo onde você pode interagir com o seu código e banco de dados.
# rails console
# rails c
# Exemplo de uso dentro do console:
# > User.count
# > product = Product.first
# > product.name = "Novo Nome"
# > product.save

# 4. Geradores (Generators)
# O comando 'generate' (ou apenas 'g') automatiza a criação de arquivos.
# rails generate [TEMPLATE] [NOME] [ATRIBUTOS]

# Gerar um Controller:
# rails g controller Welcome index
# (Cria o controller Welcome com a action index)

# Gerar um Model:
# rails g model Category name:string description:text
# (Cria o modelo Category e a migração correspondente)

# Gerar um Scaffold (Gera CRUD completo: Model, View, Controller e Migrations):
# rails g scaffold Post title:string body:text

# 5. Banco de Dados e Migrações
# Comandos para gerenciar o esquema do banco de dados.

# Executar migrações pendentes:
# rails db:migrate

# Verificar o status das migrações:
# rails db:migrate:status

# Desfazer a última migração:
# rails db:rollback

# Criar o banco de dados (definido no database.yml):
# rails db:create

# 6. Rotas
# O comando 'routes' lista todas as rotas configuradas na aplicação.
# rails routes

# Dica: Para filtrar uma rota específica:
# rails routes | grep posts

# 7. Testes
# Executa a suíte de testes da aplicação.
# rails test

# 8. Limpeza e Destruição
# O comando 'destroy' (ou apenas 'd') desfaz o que o 'generate' criou.
# rails destroy scaffold Post
# (Remove todos os arquivos gerados pelo scaffold do Post)
