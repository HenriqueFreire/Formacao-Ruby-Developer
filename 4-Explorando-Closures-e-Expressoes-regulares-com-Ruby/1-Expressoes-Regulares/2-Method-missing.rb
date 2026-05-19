# Metaprogramação: method_missing em Ruby
#
# O 'method_missing' é um método especial que o Ruby chama automaticamente 
# quando você tenta executar um método que não existe em um objeto.
# Ele é a base para muitas funcionalidades dinâmicas em frameworks como o Rails.

class Explorador
  # Este método é interceptado quando o Ruby não encontra o método no objeto
  def method_missing(nome_do_metodo, *argumentos, &bloco)
    puts "--- ALERTA DE METAPROGRAMAÇÃO ---"
    puts "Você tentou chamar o método: :#{nome_do_metodo}"
    puts "Com os argumentos: #{argumentos}"
    
    if nome_do_metodo.to_s.start_with?("nadar_em_")
      local = nome_do_metodo.to_s.split("_").last
      puts "Nadando agora em: #{local.capitalize}!"
    else
      # Se não sabemos o que fazer, é importante chamar o 'super'
      # para que o Ruby lance o erro padrão (NoMethodError)
      super
    end
  end

  # Sempre que implementar method_missing, é boa prática implementar respond_to_missing?
  def respond_to_missing?(nome_do_metodo, incluir_privado = false)
    nome_do_metodo.to_s.start_with?("nadar_em_") || super
  end
end

exp = Explorador.new

# Chamando métodos que não existem "fisicamente" na classe
exp.nadar_em_piscina
exp.nadar_em_oceano("Pacifico", "Azul")

# Exemplo de erro padrão quando não tratamos o método
begin
  exp.voar_pelo_ceu
rescue NoMethodError => e
  puts "Erro capturado: #{e.message}"
end

# 1. Por que usar method_missing?
# - Para criar APIs extremamente dinâmicas (ex: Finder methods do ActiveRecord).
# - Para delegar chamadas de métodos de um objeto para outro (Proxy Pattern).
# - Para simular comportamentos baseados em nomes de métodos variáveis.

# 2. Cuidados Importantes
# - Performance: O method_missing é mais lento que um método real, pois o 
#   Ruby precisa percorrer toda a árvore de herança antes de chamá-lo.
# - Debug: Pode tornar o código mais difícil de entender se abusado.
# - Chamar o 'super': Sempre repasse para o super se o método não for o que você espera.

# Resumo:
# - É o "gancho" do Ruby para métodos não encontrados.
# - Permite comportamento dinâmico baseado no nome da chamada.
# - Faz parte do coração da Metaprogramação em Ruby.
