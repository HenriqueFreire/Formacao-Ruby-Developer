# Segurança da Informação no Ruby on Rails
# 
# Ruby on Rails foi projetado com a segurança em mente ("Secure by Default").
# Isso significa que muitas proteções contra ataques comuns na web já vêm 
# configuradas automaticamente.

# 1. O que é Segurança da Informação no Rails?
# É o conjunto de práticas e ferramentas embutidas no framework para proteger
# a aplicação contra vulnerabilidades, garantindo a integridade dos dados,
# a privacidade dos usuários e a disponibilidade do sistema.

# --- Principais Proteções Automáticas ---

# 2. Cross-Site Request Forgery (CSRF)
# O Rails protege contra ataques onde um site malicioso tenta realizar ações 
# em nome de um usuário autenticado. Ele faz isso gerando tokens de segurança
# únicos para cada sessão.
# Verifique em seu `app/controllers/application_controller.rb`:
# protect_from_forgery with: :exception

# 3. Cross-Site Scripting (XSS)
# O Rails escapa automaticamente qualquer conteúdo HTML inserido em suas Views.
# Se um usuário tentar injetar um script malicioso, o Rails o exibirá como 
# texto simples em vez de executá-lo.
# Exemplo: <%= @user_input %> # Seguro por padrão

# 4. SQL Injection
# Ao usar o Active Record de forma correta, o Rails sanitiza as entradas.
# ❌ Perigoso (evite): User.where("name = '#{params[:name]}'")
# ✅ Seguro (use):    User.where(name: params[:name])

# 5. Mass Assignment
# Protege contra usuários maliciosos que tentam alterar campos sensíveis
# (como 'admin: true') através de formulários.
# O Rails utiliza o "Strong Parameters" nos Controllers:
# def post_params
#   params.require(:post).permit(:title, :description)
# end

# 6. Session Management e Cookies
# Por padrão, o Rails armazena sessões em cookies criptografados e 
# assinados, impedindo que o usuário altere o conteúdo da sessão no navegador.

# --- Link Oficial da Documentação ---
# Para um guia completo sobre como manter sua aplicação segura:
# https://guides.rubyonrails.org/security.html

puts "Estude o guia oficial de segurança: https://guides.rubyonrails.org/security.html"
